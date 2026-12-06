#!/usr/bin/env python3
"""Verify one Actions ZIP64 artifact, then stage bounded Drive upload batches."""
from __future__ import annotations

import argparse
import binascii
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import stat
import struct
import sys
import tempfile
import urllib.error
import urllib.parse
import urllib.request
import zipfile


PART_SIZE = 96_000_000
BLOCK_SIZE = 1024 * 1024
RESERVE_BYTES = 4 * PART_SIZE


def require(condition, message):
    if not condition:
        raise ValueError(message)


def utc_now():
    return datetime.now(timezone.utc).isoformat()


def leaf(value):
    require(isinstance(value, str) and value not in ('', '.', '..'), 'Invalid leaf filename')
    require(not re.search(r'[<>:"/\\|?*\x00-\x1f]', value) and not value.endswith(('.', ' ')), 'Unsafe leaf filename')
    require(not re.match(r'^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\.|$)', value, re.I), 'Reserved filename')
    return value


def sha256(value):
    require(isinstance(value, str), 'Missing SHA256')
    value = value.removeprefix('sha256:').lower()
    require(re.fullmatch('[0-9a-f]{64}', value), 'Invalid SHA256')
    return value


def positive_size(value):
    require(isinstance(value, int) and not isinstance(value, bool) and value > 0, 'Invalid size')
    return value


def read_json(path):
    require(path.is_file() and not path.is_symlink(), 'Expected a regular JSON file')
    return json.loads(path.read_text(encoding='utf-8-sig'))


def atomic_json(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    require(not path.is_symlink(), 'JSON destination cannot be a symbolic link')
    fd, temporary = tempfile.mkstemp(prefix='.' + path.name + '-', dir=path.parent)
    try:
        with os.fdopen(fd, 'w', encoding='utf-8') as stream:
            json.dump(value, stream, ensure_ascii=False, indent=2)
            stream.write('\n')
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temporary, path)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)


def read_plan():
    terminal_state = None
    if sys.stdin.isatty():
        require(os.name == 'posix', 'Redirect JSON into standard input on this platform')
        import termios
        terminal_state = termios.tcgetattr(sys.stdin.fileno())
        hidden = list(terminal_state)
        hidden[3] &= ~(termios.ECHO | termios.ICANON)
        hidden[6] = list(terminal_state[6])
        hidden[6][termios.VMIN] = 1
        hidden[6][termios.VTIME] = 0
        termios.tcsetattr(sys.stdin.fileno(), termios.TCSANOW, hidden)
    try:
        plan = json.loads(sys.stdin.readline())
    finally:
        if terminal_state is not None:
            termios.tcsetattr(sys.stdin.fileno(), termios.TCSANOW, terminal_state)
    require(isinstance(plan, dict) and plan.get('schemaVersion') == 1, 'Unsupported input schema')
    return plan


def file_signature(path):
    require(path.is_file() and not path.is_symlink(), 'Expected a regular non-symlink file')
    info = path.stat()
    return {'device': info.st_dev, 'inode': info.st_ino, 'size': info.st_size, 'mtimeNs': info.st_mtime_ns}


def file_hashes(path):
    file_signature(path)
    hashes = {'sha256': hashlib.sha256(), 'md5': hashlib.md5(usedforsecurity=False)}
    size = 0
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(BLOCK_SIZE), b''):
            size += len(block)
            for digest in hashes.values():
                digest.update(block)
    return {'size': size, **{key: digest.hexdigest() for key, digest in hashes.items()}}


def verified_file(path, expected):
    require(file_signature(path)['size'] == expected['size'], 'Local file size mismatch')
    actual = file_hashes(path)
    require(actual['sha256'] == expected['sha256'], 'Local file SHA256 mismatch')
    if expected.get('md5') is not None:
        require(actual['md5'] == expected['md5'], 'Local file MD5 mismatch')
    return actual


def provider_url(value):
    require(isinstance(value, str), 'Missing provider download URL')
    parsed = urllib.parse.urlsplit(value)
    host = (parsed.hostname or '').lower()
    allowed = re.fullmatch(r'sdmntpr[a-z0-9-]*\.oaiusercontent\.com', host) or re.fullmatch(
        r'oaisd(?:mnt|sor)pr[a-z0-9-]*\.blob\.core\.windows\.net', host
    ) or re.fullmatch(r'oaisdmntpr[a-z0-9-]*aws\.s3\.[a-z0-9-]+\.amazonaws\.com', host)
    require(parsed.scheme == 'https' and allowed and parsed.port in (None, 443)
            and not parsed.username and not parsed.password and not parsed.fragment,
            'Use only the authenticated HTTPS blob URL returned by the connector')
    return value


class ProviderRedirects(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, request, fp, code, message, headers, url):
        provider_url(url)
        return super().redirect_request(request, fp, code, message, headers, url)


def download(plan, output, receipt_path, source_commit):
    require(re.fullmatch('[0-9a-f]{40}', source_commit), 'Pin the full source commit')
    record = plan.get('artifact')
    require(isinstance(record, dict), 'Missing artifact metadata')
    require(isinstance(record.get('id'), int) and record['id'] > 0, 'Missing artifact ID')
    require(isinstance(record.get('name'), str) and record['name'], 'Missing artifact name')
    require(isinstance(plan.get('run_id'), int) and plan['run_id'] > 0, 'Missing workflow run ID')
    identity = {'id': record['id'], 'name': record['name'], 'size': positive_size(record['size']), 'sha256': sha256(record['sha256'])}
    base = {'schemaVersion': 1, 'kind': 'github-artifact', 'sourceCommit': source_commit,
            'runId': plan['run_id'], 'artifact': identity, 'path': str(output.resolve())}
    output.parent.mkdir(parents=True, exist_ok=True)
    partial = output.with_name(output.name + '.partial')
    state_path = receipt_path.with_name(receipt_path.name + '.download-state.json')
    require(output.resolve() not in (receipt_path.resolve(), state_path.resolve()) and partial.resolve() not in (receipt_path.resolve(), state_path.resolve()), 'Download paths must be distinct')
    if receipt_path.exists():
        existing = read_json(receipt_path)
        require(all(existing.get(key) == value for key, value in base.items()), 'Download receipt belongs to another artifact')
        if output.exists():
            verified_file(output, identity)
            return {'receipt': str(receipt_path.resolve()), 'archive': str(output.resolve()), 'alreadyDownloaded': True}
    require(not partial.is_symlink() and not output.is_symlink(), 'Download destinations cannot be symbolic links')
    if state_path.exists():
        require(read_json(state_path) == base, 'Partial download belongs to another artifact')
    else:
        require(not output.exists(), 'Archive destination already exists without a matching receipt')
        require(not partial.exists() and not partial.is_symlink(), 'Unidentified partial download exists')
        atomic_json(state_path, base)
    if output.exists():
        verified_file(output, identity)
        final = {**base, 'verifiedAt': utc_now(), 'signature': file_signature(output)}
        atomic_json(receipt_path, final)
        return {'receipt': str(receipt_path.resolve()), 'archive': str(output.resolve()), 'alreadyDownloaded': True, 'recoveredReceipt': True}
    offset = file_signature(partial)['size'] if partial.exists() else 0
    require(offset <= identity['size'], 'Partial download exceeds expected size')
    require(shutil.disk_usage(output.parent).free >= identity['size'] - offset + RESERVE_BYTES, 'Insufficient disk space for the artifact and bounded staging reserve')
    digest = hashlib.sha256()
    if offset:
        with partial.open('rb') as stream:
            for block in iter(lambda: stream.read(BLOCK_SIZE), b''):
                digest.update(block)
    if offset < identity['size']:
        request = urllib.request.Request(provider_url(record.get('download_url')), headers={'Accept-Encoding': 'identity'})
        if offset:
            request.add_header('Range', f'bytes={offset}-')
        try:
            opener = urllib.request.build_opener(ProviderRedirects())
            with opener.open(request, timeout=60) as response:
                status = response.status
                require(status in (200, 206), 'Unexpected artifact download status')
                if status == 206:
                    content_range = response.headers.get('Content-Range', '')
                    match = re.fullmatch(r'bytes ([0-9]+)-([0-9]+)/([0-9]+)', content_range)
                    require(match is not None and tuple(map(int, match.groups())) == (offset, identity['size'] - 1, identity['size']), 'Unexpected resume Content-Range')
                elif offset:
                    offset = 0
                    digest = hashlib.sha256()
                content_length = response.headers.get('Content-Length')
                require(content_length is None or int(content_length) == identity['size'] - offset, 'Download Content-Length differs from artifact metadata')
                with partial.open('ab' if offset else 'wb') as stream:
                    for block in iter(lambda: response.read(BLOCK_SIZE), b''):
                        offset += len(block)
                        require(offset <= identity['size'], 'Artifact download exceeds expected size')
                        stream.write(block)
                        digest.update(block)
                    stream.flush()
                    os.fsync(stream.fileno())
        except urllib.error.HTTPError as error:
            raise ValueError(f'Provider returned HTTP {error.code}; keep the partial file and request a fresh download URL') from None
        except (urllib.error.URLError, TimeoutError):
            raise ValueError('Download interrupted; retry with a fresh provider URL and the same artifact metadata') from None
    require(offset == identity['size'], 'Artifact download is incomplete; retry the same artifact')
    require(digest.hexdigest() == identity['sha256'], 'Artifact SHA256 mismatch; retain the file for inspection before retrying')
    os.replace(partial, output)
    final = {**base, 'verifiedAt': utc_now(), 'signature': file_signature(output)}
    atomic_json(receipt_path, final)
    return {'receipt': str(receipt_path.resolve()), 'archive': str(output.resolve()),
            'size': identity['size'], 'sha256': identity['sha256'], 'alreadyDownloaded': False}


def stored_member(archive, member_name, payload_size):
    leaf(member_name)
    members = archive.infolist()
    require(len(members) == 1, 'Actions artifact must contain exactly one payload file')
    member = members[0]
    require(member.filename == member_name and not member.is_dir(), 'Unexpected artifact payload name')
    require(not stat.S_ISLNK(member.external_attr >> 16), 'Artifact payload is a symbolic link')
    require(not (member.flag_bits & 1), 'Encrypted payloads are unsupported')
    require(member.compress_type == zipfile.ZIP_STORED, 'Outer artifact must use ZIP_STORED; upload with compression-level: 0')
    require(member.file_size == payload_size and member.compress_size == payload_size, 'Payload size differs from CI metadata')
    archive.fp.seek(member.header_offset)
    header = archive.fp.read(30)
    require(len(header) == 30, 'Truncated ZIP local header')
    fields = struct.unpack('<4s5H3L2H', header)
    require(fields[0] == b'PK\x03\x04' and fields[2] == member.flag_bits and fields[3] == zipfile.ZIP_STORED, 'Invalid ZIP local header')
    name_length, extra_length = fields[-2:]
    local_name = archive.fp.read(name_length)
    encoding = 'utf-8' if member.flag_bits & 0x800 else 'cp437'
    require(local_name.decode(encoding) == member_name, 'ZIP local and central filenames disagree')
    data_offset = member.header_offset + 30 + name_length + extra_length
    require(data_offset + payload_size <= archive.start_dir, 'Payload extends beyond ZIP data region')
    return member, data_offset


def audit(archive_path, download_receipt, payload_name, payload_size, payload_sha, checkpoint_path, manifest_path=None, part_size=PART_SIZE, ci_manifest_path=None):
    payload_name = leaf(payload_name)
    payload_size = positive_size(payload_size)
    payload_sha = sha256(payload_sha)
    require(1 <= part_size <= PART_SIZE, 'Part size must not exceed 96 MiB')
    receipt = read_json(download_receipt)
    require(receipt.get('schemaVersion') == 1 and receipt.get('kind') == 'github-artifact', 'Invalid verified artifact receipt')
    require(Path(receipt['path']).resolve() == archive_path.resolve(), 'Archive path differs from the download receipt')
    input_paths = {archive_path.resolve(), download_receipt.resolve()}
    if ci_manifest_path is not None:
        input_paths.add(ci_manifest_path.resolve())
    require(checkpoint_path.resolve() not in input_paths, 'Checkpoint must not overwrite an input file')
    if manifest_path is not None:
        require(manifest_path.resolve() not in input_paths and manifest_path.resolve() != checkpoint_path.resolve(), 'Generated manifest must not overwrite an input or checkpoint')
    before = file_signature(archive_path)
    verified_file(archive_path, receipt['artifact'])
    parts = []
    whole = hashlib.sha256()
    crc = 0
    total = 0
    with zipfile.ZipFile(archive_path, 'r', allowZip64=True) as archive:
        member, data_offset = stored_member(archive, payload_name, payload_size)
        with archive.open(member, 'r') as stream:
            while total < payload_size:
                count = min(part_size, payload_size - total)
                part_sha, part_md5 = hashlib.sha256(), hashlib.md5(usedforsecurity=False)
                remaining = count
                while remaining:
                    block = stream.read(min(BLOCK_SIZE, remaining))
                    require(bool(block), 'Truncated inner payload')
                    remaining -= len(block)
                    whole.update(block)
                    part_sha.update(block)
                    part_md5.update(block)
                    crc = binascii.crc32(block, crc)
                parts.append({'name': f'{payload_name}.part-{len(parts):03d}', 'offset': total,
                              'size': count, 'sha256': part_sha.hexdigest(), 'md5': part_md5.hexdigest()})
                total += count
            require(stream.read(1) == b'', 'Unexpected trailing payload bytes')
        require(crc & 0xffffffff == member.CRC, 'Inner payload ZIP CRC mismatch')
    require(whole.hexdigest() == payload_sha, 'Inner payload SHA256 differs from CI metadata')
    require(file_signature(archive_path) == before, 'Archive changed during validation')
    checkpoint = {'schemaVersion': 1, 'sourceCommit': receipt['sourceCommit'], 'runId': receipt['runId'],
                  'archive': {**receipt['artifact'], 'path': str(archive_path.resolve()), 'signature': before},
                  'payload': {'name': payload_name, 'size': payload_size, 'sha256': payload_sha,
                              'dataOffset': data_offset, 'crc32': f'{crc & 0xffffffff:08x}', 'compression': 'stored'},
                  'partSize': part_size, 'parts': parts, 'validatedAt': utc_now()}
    manifest = {'schemaVersion': 1, 'sourceCommit': receipt['sourceCommit'], 'partSize': part_size,
                'artifacts': [{'variant': 'full', 'name': payload_name, 'size': payload_size, 'sha256': payload_sha,
                               'parts': [{key: part[key] for key in ('name', 'size', 'sha256')} for part in parts]}]}
    if ci_manifest_path is not None:
        ci_manifest = read_json(ci_manifest_path)
        require(ci_manifest.get('schemaVersion') == 1 and ci_manifest.get('sourceCommit') == receipt['sourceCommit'], 'CI manifest belongs to another source build')
        require(ci_manifest.get('partSize') == part_size, 'CI manifest uses another part size')
        full_entries = [item for item in ci_manifest.get('artifacts', []) if item.get('variant') == 'full']
        require(len(full_entries) == 1, 'CI manifest must contain exactly one Full payload')
        for field in ('name', 'size', 'sha256', 'parts'):
            require(full_entries[0].get(field) == manifest['artifacts'][0][field], f'CI Full {field} differs from the audited payload')
        manifest = ci_manifest
        checkpoint['ciManifestSha256'] = file_hashes(ci_manifest_path)['sha256']
    atomic_json(checkpoint_path, checkpoint)
    if manifest_path is not None:
        atomic_json(manifest_path, manifest)
    manifest_result = manifest_path or ci_manifest_path
    return {'checkpoint': str(checkpoint_path.resolve()), 'manifest': str(manifest_result.resolve()) if manifest_result is not None else None,
            'payload': checkpoint['payload'], 'partCount': len(parts), 'archiveVerified': True, 'payloadSha256AndCrcVerified': True}


def load_checkpoint(path):
    cp = read_json(path)
    require(cp.get('schemaVersion') == 1 and re.fullmatch('[0-9a-f]{40}', cp.get('sourceCommit', '')), 'Invalid checkpoint')
    leaf(cp['payload']['name'])
    positive_size(cp['payload']['size'])
    sha256(cp['payload']['sha256'])
    require(cp['payload']['compression'] == 'stored' and isinstance(cp['payload']['dataOffset'], int) and cp['payload']['dataOffset'] >= 30, 'Invalid stored payload offset')
    parts, offset = {}, 0
    for part in cp['parts']:
        name = leaf(part['name'])
        require(name not in parts and part['offset'] == offset, 'Checkpoint part sequence is invalid')
        require(positive_size(part['size']) <= PART_SIZE, 'Checkpoint part exceeds 96 MiB')
        sha256(part['sha256'])
        require(re.fullmatch('[0-9a-f]{32}', part['md5']), 'Invalid checkpoint MD5')
        offset += part['size']
        parts[name] = part
    require(parts and offset == cp['payload']['size'], 'Checkpoint parts do not match payload size')
    require(cp['payload']['dataOffset'] + offset <= cp['archive']['size'], 'Checkpoint slices exceed the archive')
    return cp, parts


def load_journal(path, cp, folder_id):
    require(re.fullmatch('[A-Za-z0-9_-]+', folder_id), 'Invalid Drive folder ID')
    identity = {'schemaVersion': 1, 'sourceCommit': cp['sourceCommit'], 'payloadSha256': cp['payload']['sha256'],
                'archiveSha256': cp['archive']['sha256'], 'folderId': folder_id}
    if not path.exists():
        return {**identity, 'uploads': {}}
    journal = read_json(path)
    require(all(journal.get(key) == value for key, value in identity.items()) and isinstance(journal.get('uploads'), dict), 'Transfer journal belongs to another payload or folder')
    return journal


def stage(checkpoint_path, stage_dir, journal_path, folder_id, maximum_parts=3):
    require(1 <= maximum_parts <= 6, 'Stage between one and six parts')
    cp, parts = load_checkpoint(checkpoint_path)
    archive_path = Path(cp['archive']['path'])
    require(file_signature(archive_path) == cp['archive']['signature'], 'Validated archive changed; run audit again')
    journal = load_journal(journal_path, cp, folder_id)
    stage_dir.mkdir(parents=True, exist_ok=True)
    require(not stage_dir.is_symlink(), 'Staging directory cannot be a symbolic link')
    existing = {}
    recovered = []
    for path in stage_dir.iterdir():
        require(path.name in parts and path.is_file() and not path.is_symlink(), 'Staging contains an unrelated file')
        hashes = verified_file(path, parts[path.name])
        uploaded = journal['uploads'].get(path.name)
        if uploaded is not None:
            require(uploaded.get('remoteChecksumVerified') is True and uploaded.get('remoteSha256') == hashes['sha256']
                    and uploaded.get('size') == hashes['size'] and folder_id in uploaded.get('parentIds', []), 'Invalid prior upload receipt for staged cleanup')
            path.unlink()
            recovered.append(path.name)
        else:
            existing[path.name] = hashes
    require(len(existing) <= maximum_parts, 'Existing staging exceeds the configured batch size')
    for name, item in journal['uploads'].items():
        require(name in parts and item.get('sha256') == parts[name]['sha256'] and item.get('remoteSha256') == parts[name]['sha256']
                and item.get('size') == parts[name]['size'] and item.get('remoteChecksumVerified') is True, 'Journal contains an invalid upload receipt')
    pending_parts = [part for name, part in parts.items() if name not in journal['uploads'] and name not in existing][:maximum_parts - len(existing)]
    if pending_parts:
        required_bytes = sum(part['size'] for part in pending_parts) + BLOCK_SIZE
        require(shutil.disk_usage(stage_dir).free >= required_bytes, 'Insufficient space for the complete staging batch')
    with archive_path.open('rb') as source:
        for name, part in parts.items():
            if name in journal['uploads'] or name in existing:
                continue
            if len(existing) >= maximum_parts:
                break
            require(shutil.disk_usage(stage_dir).free >= part['size'] + BLOCK_SIZE, 'Insufficient space for the next part')
            fd, temporary = tempfile.mkstemp(prefix='.staging-', dir=stage_dir)
            try:
                digest, md5 = hashlib.sha256(), hashlib.md5(usedforsecurity=False)
                source.seek(cp['payload']['dataOffset'] + part['offset'])
                remaining = part['size']
                with os.fdopen(fd, 'wb') as output:
                    while remaining:
                        block = source.read(min(BLOCK_SIZE, remaining))
                        require(bool(block), 'Archive was truncated while staging')
                        remaining -= len(block)
                        output.write(block)
                        digest.update(block)
                        md5.update(block)
                    output.flush()
                    os.fsync(output.fileno())
                require(digest.hexdigest() == part['sha256'] and md5.hexdigest() == part['md5'], 'Staged part checksum mismatch')
                require(not (stage_dir / name).exists() and not (stage_dir / name).is_symlink(), 'Staging destination appeared during extraction')
                os.replace(temporary, stage_dir / name)
                existing[name] = {'size': part['size'], 'sha256': part['sha256'], 'md5': part['md5']}
            finally:
                if os.path.exists(temporary):
                    os.unlink(temporary)
    require(file_signature(archive_path) == cp['archive']['signature'], 'Archive changed while staging')
    return {'files': [{'name': name, 'path': str((stage_dir / name).resolve()), **hashes} for name, hashes in existing.items()],
            'uploadedParts': len(journal['uploads']), 'totalParts': len(parts), 'stagedBytes': sum(x['size'] for x in existing.values()),
            'recoveredCommittedCleanup': recovered, 'complete': len(journal['uploads']) == len(parts)}


def record(plan, checkpoint_path, stage_dir, journal_path, folder_id):
    cp, parts = load_checkpoint(checkpoint_path)
    journal = load_journal(journal_path, cp, folder_id)
    uploads = plan.get('uploads')
    require(isinstance(uploads, list) and 1 <= len(uploads) <= 6, 'Provide one to six Drive upload receipts')
    require(stage_dir.is_dir() and not stage_dir.is_symlink(), 'Invalid staging directory')
    pending, names = [], set()
    for item in uploads:
        name = leaf(item.get('name'))
        require(name in parts and name not in names, 'Unknown or duplicate upload receipt')
        names.add(name)
        part = parts[name]
        file_id = item.get('file_id')
        require(isinstance(file_id, str) and re.fullmatch('[A-Za-z0-9_-]+', file_id), 'Missing Drive file ID')
        require(item.get('title') == name and folder_id in item.get('parent_ids', []), 'Drive title or parent mismatch')
        remote_size = item.get('size')
        if isinstance(remote_size, str) and remote_size.isdecimal():
            remote_size = int(remote_size)
        require(remote_size == part['size'], 'Drive size mismatch')
        require(sha256(item.get('sha256_checksum')) == part['sha256'], 'Drive SHA256 mismatch')
        require(item.get('shared') is False, 'Drive metadata must confirm that the new file is private')
        if item.get('md5_checksum') is not None:
            require(item['md5_checksum'].lower() == part['md5'], 'Drive MD5 mismatch')
        previous = journal['uploads'].get(name)
        if previous is not None:
            require(previous['fileId'] == file_id, 'Another Drive file ID is already recorded for this part')
        require(all(other == name or prior['fileId'] != file_id for other, prior in journal['uploads'].items()), 'Drive file ID is already recorded for another part')
        path = stage_dir / name
        if path.exists() or path.is_symlink():
            verified_file(path, part)
            signature = file_signature(path)
        else:
            require(previous is not None and previous.get('sha256') == part['sha256'], 'Uploaded part is absent and has no matching prior receipt')
            signature = None
        journal['uploads'][name] = {'name': name, 'fileId': file_id, 'title': name, 'parentIds': item['parent_ids'],
                                    'size': part['size'], 'sha256': part['sha256'], 'md5': part['md5'],
                                    'remoteSha256': part['sha256'], 'remoteMd5': item.get('md5_checksum'),
                                    'shared': False, 'remoteChecksumVerified': True,
                                    'verificationMethod': 'audited-zip-slice-and-drive-sha256', 'verifiedAt': utc_now()}
        pending.append((path, signature))
    journal['updatedAt'] = utc_now()
    atomic_json(journal_path, journal)
    deleted, retained = [], []
    for path, signature in pending:
        if signature is None:
            continue
        if not path.is_file() or path.is_symlink() or file_signature(path) != signature:
            retained.append(path.name)
            continue
        path.unlink()
        deleted.append(path.name)
    return {'recorded': sorted(names), 'deletedStaged': deleted, 'retainedChangedFiles': retained,
            'uploadedParts': len(journal['uploads']), 'totalParts': len(parts), 'complete': len(journal['uploads']) == len(parts)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    dl = commands.add_parser('download')
    dl.add_argument('--output', type=Path, required=True)
    dl.add_argument('--receipt', type=Path, required=True)
    dl.add_argument('--source-commit', required=True)
    au = commands.add_parser('audit')
    au.add_argument('--archive', type=Path, required=True)
    au.add_argument('--download-receipt', type=Path, required=True)
    au.add_argument('--payload-name', required=True)
    au.add_argument('--payload-size', type=int, required=True)
    au.add_argument('--payload-sha256', required=True)
    au.add_argument('--checkpoint', type=Path, required=True)
    au.add_argument('--manifest', type=Path, help='Optional newly generated manifest output')
    au.add_argument('--ci-manifest', type=Path, help='Verify the existing CI manifest without changing it')
    for name in ('stage', 'record'):
        sub = commands.add_parser(name)
        sub.add_argument('--checkpoint', type=Path, required=True)
        sub.add_argument('--stage-dir', type=Path, required=True)
        sub.add_argument('--journal', type=Path, required=True)
        sub.add_argument('--folder-id', required=True)
        if name == 'stage':
            sub.add_argument('--max-parts', type=int, default=3)
    args = parser.parse_args()
    if args.command == 'download':
        return download(read_plan(), args.output, args.receipt, args.source_commit)
    if args.command == 'audit':
        return audit(args.archive, args.download_receipt, args.payload_name, args.payload_size, args.payload_sha256, args.checkpoint, args.manifest, ci_manifest_path=args.ci_manifest)
    if args.command == 'stage':
        return stage(args.checkpoint, args.stage_dir, args.journal, args.folder_id, args.max_parts)
    return record(read_plan(), args.checkpoint, args.stage_dir, args.journal, args.folder_id)


if __name__ == '__main__':
    try:
        print(json.dumps(main(), ensure_ascii=False))
    except Exception as error:
        message = str(error)
        if '://' in message:
            message = 'Transfer failed; provider URL omitted from diagnostic output'
        print(json.dumps({'error': message, 'type': type(error).__name__}, ensure_ascii=False), file=sys.stderr)
        raise SystemExit(1)
