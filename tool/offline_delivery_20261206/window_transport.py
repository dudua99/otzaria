#!/usr/bin/env python3
"""Reconstruct an unchanged large Actions ZIP through verified temporary windows.

The public Full artifact remains one file. ACK data is emitted only after a
window is fsynced, read back, and recorded atomically. No remote calls occur here.
"""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import re
import sys
import zipfile

import artifact_transfer as transfer


WINDOW_BYTES = 480_000_000
require = transfer.require


def settings(path):
    cfg = transfer.read_json(path)
    require(cfg.get('schemaVersion') == 1, 'Unsupported receiver config')
    require(re.fullmatch('[0-9a-f]{40}', cfg.get('sourceCommit', '')), 'Invalid source commit')
    for key in ('sourceRunId', 'sourceArtifactId', 'transferRunId', 'sourceSize'):
        transfer.positive_size(cfg.get(key))
    require(cfg['transferRunId'] != cfg['sourceRunId'], 'The relay needs its own workflow run ID')
    transfer.sha256(cfg.get('sourceArtifactSha256'))
    transfer.leaf(cfg.get('sourceArtifactName'))
    transfer.leaf(cfg.get('windowMemberPrefix'))
    require(cfg.get('windowBytes') == WINDOW_BYTES, 'Unexpected window size')
    for key in ('output', 'journal', 'receipt'):
        require(isinstance(cfg.get(key), str) and cfg[key], 'Missing receiver path')
    paths = [Path(cfg[key]).resolve() for key in ('output', 'journal', 'receipt')]
    require(len(set(paths)) == 3, 'Receiver paths must be distinct')
    return cfg


def identity(cfg):
    value = {key: cfg[key] for key in ('schemaVersion', 'sourceCommit', 'sourceRunId',
            'sourceArtifactId', 'sourceArtifactName', 'sourceArtifactSha256',
            'sourceSize', 'transferRunId', 'windowBytes')}
    if 'allowedPriorTransferRunIds' in cfg:
        value['allowedPriorTransferRunIds'] = cfg['allowedPriorTransferRunIds']
    return value


def load_state(cfg, create=False):
    journal = Path(cfg['journal'])
    output = Path(cfg['output'])
    partial = output.with_name(output.name + '.partial')
    if journal.exists():
        state = transfer.read_json(journal)
        require(all(state.get(k) == v for k, v in identity(cfg).items()), 'Journal belongs to another transfer')
    else:
        require(create, 'No durable window journal')
        require(not output.exists() and not partial.exists() and not partial.is_symlink(), 'Unidentified reconstruction already exists')
        state = {**identity(cfg), 'windows': [], 'nextOffset': 0, 'updatedAt': transfer.utc_now()}
        transfer.atomic_json(journal, state)
    require(isinstance(state.get('windows'), list), 'Invalid window journal')
    offset = 0
    seen = set()
    allowed_runs = {cfg['transferRunId'], *cfg.get('allowedPriorTransferRunIds', [])}
    for sequence, item in enumerate(state['windows']):
        expected_size = min(WINDOW_BYTES, cfg['sourceSize'] - offset)
        require(item['sequence'] == sequence and item['offset'] == offset and item['size'] == expected_size > 0, 'Non-contiguous window journal')
        transfer.sha256(item['windowSha256'])
        require(item.get('fsyncCompleted') is True and item.get('readbackSha256Verified') is True, 'Window lacks durable verification evidence')
        require(item.get('transferRunId', state['transferRunId']) in allowed_runs, 'Window belongs to an unapproved relay run')
        require(item['windowArtifactId'] not in seen, 'Duplicate temporary artifact ID')
        seen.add(item['windowArtifactId'])
        offset += expected_size
    require(state.get('nextOffset') == offset <= cfg['sourceSize'], 'Invalid reconstruction offset')
    return state, output, partial


def hash_range(path, offset, size):
    transfer.file_signature(path)
    digest = hashlib.sha256()
    with path.open('rb') as stream:
        stream.seek(offset)
        remaining = size
        while remaining:
            chunk = stream.read(min(transfer.BLOCK_SIZE, remaining))
            require(bool(chunk), 'Reconstructed window is truncated')
            digest.update(chunk)
            remaining -= len(chunk)
    return digest.hexdigest()


def ack_data(cfg, item):
    return {'schemaVersion': 1, 'status': 'stored-and-verified',
            'transferRunId': item.get('transferRunId', cfg['transferRunId']), 'sourceCommit': cfg['sourceCommit'],
            'sourceRunId': cfg['sourceRunId'], 'sourceArtifactId': cfg['sourceArtifactId'],
            'sourceArtifactSize': cfg['sourceSize'],
            'sourceArtifactSha256': cfg['sourceArtifactSha256'],
            **{key: item[key] for key in ('sequence', 'offset', 'size', 'windowSha256', 'windowArtifactId')}}


def acknowledgment(cfg, sequence):
    state, output, partial = load_state(cfg)
    require(isinstance(sequence, int) and 0 <= sequence < len(state['windows']), 'Window is not durably recorded')
    item = state['windows'][sequence]
    path = output if output.exists() else partial
    require(hash_range(path, item['offset'], item['size']) == item['windowSha256'], 'Recorded window no longer matches disk')
    return ack_data(cfg, item)


def receive(cfg, archive, receipt_path, delete_archive=False):
    download = transfer.read_json(receipt_path)
    require(download.get('schemaVersion') == 1 and download.get('kind') == 'github-artifact', 'Unverified temporary artifact')
    require(download.get('runId') == cfg['transferRunId'] and download.get('sourceCommit') == cfg['sourceCommit'], 'Temporary artifact came from another run or source')
    require(Path(download['path']).resolve() == archive.resolve(), 'Temporary artifact path mismatch')
    temporary = download['artifact']
    transfer.positive_size(temporary.get('id'))
    require(temporary['id'] != cfg['sourceArtifactId'], 'Expected a temporary artifact ID')
    require(temporary['size'] <= 536_870_912, 'Temporary artifact exceeds the connector limit')
    transfer.verified_file(archive, temporary)
    signature = transfer.file_signature(archive)
    match = re.fullmatch(r'otzaria-drive-window-([0-9]{3})-([0-9]+)-([0-9]+)-([0-9a-f]{64})', temporary['name'])
    require(match is not None, 'Unexpected temporary artifact name')
    sequence, offset, size = map(int, match.groups()[:3])
    window_sha = match.group(4)
    require(offset == sequence * WINDOW_BYTES and offset < cfg['sourceSize'] and
            size == min(WINDOW_BYTES, cfg['sourceSize'] - offset), 'Unexpected window position or size')
    member_name = cfg['windowMemberPrefix'] + f'.window-{sequence:03d}.bin'
    state, output, partial = load_state(cfg, create=True)
    if sequence < len(state['windows']):
        previous = state['windows'][sequence]
        require(previous['windowArtifactId'] == temporary['id'] and previous['windowSha256'] == window_sha and
                previous['temporaryArtifactSha256'] == temporary['sha256'], 'Recorded window belongs to another artifact')
        ack = acknowledgment(cfg, sequence)
        if delete_archive:
            require(transfer.file_signature(archive) == signature, 'Refusing to delete a changed temporary artifact')
            archive.unlink()
        return {'alreadyStored': True, 'ack': ack, 'storedWindows': len(state['windows']), 'storedBytes': state['nextOffset'], 'deletedTemporaryArchive': delete_archive}
    require(sequence == len(state['windows']) and offset == state['nextOffset'], 'Receive windows in exact sequence')
    require(not output.exists() and not output.is_symlink() and not partial.is_symlink(), 'Reconstruction destination is unavailable')
    partial.parent.mkdir(parents=True, exist_ok=True)
    if not partial.exists():
        require(offset == 0, 'Durable reconstructed prefix is missing')
        with partial.open('xb') as stream:
            stream.flush()
            transfer.os.fsync(stream.fileno())
    require(transfer.file_signature(partial)['size'] >= offset, 'Durable reconstructed prefix is truncated')
    with zipfile.ZipFile(archive, 'r', allowZip64=True) as zipped:
        member, unused = transfer.stored_member(zipped, member_name, size)
        with partial.open('r+b') as target:
            # Only an uncommitted tail of this identified transfer is discarded.
            target.truncate(offset)
            target.seek(offset)
            digest = hashlib.sha256()
            try:
                with zipped.open(member) as source:
                    remaining = size
                    while remaining:
                        block = source.read(min(transfer.BLOCK_SIZE, remaining))
                        require(bool(block), 'Temporary window is truncated')
                        target.write(block)
                        digest.update(block)
                        remaining -= len(block)
                    require(source.read(1) == b'', 'Unexpected window trailing bytes')
                require(digest.hexdigest() == window_sha, 'Window SHA256 mismatch')
                target.flush()
                transfer.os.fsync(target.fileno())
            except BaseException:
                target.seek(offset)
                target.truncate(offset)
                target.flush()
                transfer.os.fsync(target.fileno())
                raise
    require(transfer.file_signature(partial)['size'] == offset + size, 'Unexpected reconstructed size')
    require(hash_range(partial, offset, size) == window_sha, 'Reconstructed window readback failed')
    require(transfer.file_signature(archive) == signature, 'Temporary artifact changed while reading')
    item = {'sequence': sequence, 'offset': offset, 'size': size, 'windowSha256': window_sha,
            'transferRunId': cfg['transferRunId'],
            'windowArtifactId': temporary['id'], 'temporaryArtifactName': temporary['name'],
            'temporaryArtifactSize': temporary['size'], 'temporaryArtifactSha256': temporary['sha256'],
            'verifiedAt': transfer.utc_now(), 'fsyncCompleted': True, 'readbackSha256Verified': True}
    state['windows'].append(item)
    state['nextOffset'] = offset + size
    state['updatedAt'] = transfer.utc_now()
    transfer.atomic_json(Path(cfg['journal']), state)
    removed = False
    if delete_archive:
        require(transfer.file_signature(archive) == signature, 'Refusing to delete a changed temporary artifact')
        archive.unlink()
        removed = True
    return {'alreadyStored': False, 'ack': ack_data(cfg, item), 'storedWindows': len(state['windows']),
            'storedBytes': state['nextOffset'], 'totalBytes': cfg['sourceSize'], 'deletedTemporaryArchive': removed}


def resume(cfg, prior_config_path):
    """Explicitly carry a reverified prefix into a new relay; preserve old files."""
    prior = settings(prior_config_path)
    old, output, partial = load_state(prior)
    for key in ('sourceCommit', 'sourceRunId', 'sourceArtifactId', 'sourceArtifactName',
                'sourceArtifactSha256', 'sourceSize', 'windowBytes', 'windowMemberPrefix'):
        require(cfg[key] == prior[key], 'Continuation changed the original artifact')
    require(cfg['transferRunId'] != prior['transferRunId'] and
            cfg['allowedPriorTransferRunIds'] == sorted(set(prior.get('allowedPriorTransferRunIds', []) + [prior['transferRunId']])),
            'Continuation must explicitly allow only the prior verified relay runs')
    require(cfg['transferRunId'] not in cfg['allowedPriorTransferRunIds'], 'Continuation run is not new')
    require(Path(cfg['output']).resolve() == output.resolve() and Path(cfg['receipt']).resolve() == Path(prior['receipt']).resolve(), 'Continuation changed reconstruction paths')
    require(Path(cfg['journal']).resolve() != Path(prior['journal']).resolve() and not Path(cfg['journal']).exists(), 'Preserve the old journal and use a new journal path')
    require(not output.exists() and 0 < old['nextOffset'] < cfg['sourceSize'], 'Only an unfinished reconstruction can continue')
    require(cfg['resumeSequence'] == len(old['windows']) and cfg['resumePrefixBytes'] == old['nextOffset'], 'Continuation sequence or prefix length differs')
    prefix_sha = transfer.sha256(cfg['resumePrefixSha256'])
    before = transfer.file_signature(partial)
    require(before['size'] == old['nextOffset'], 'Uncommitted or missing bytes in continuation prefix')
    whole = hashlib.sha256()
    with partial.open('rb') as source:
        for item in old['windows']:
            window = hashlib.sha256()
            remaining = item['size']
            while remaining:
                block = source.read(min(transfer.BLOCK_SIZE, remaining))
                require(bool(block), 'Continuation prefix is truncated')
                whole.update(block)
                window.update(block)
                remaining -= len(block)
            require(window.hexdigest() == item['windowSha256'], 'A previously verified window changed')
        require(source.read(1) == b'', 'Unexpected continuation trailing bytes')
    require(whole.hexdigest() == prefix_sha and transfer.file_signature(partial) == before, 'Continuation prefix digest or file identity changed')
    anchor = {'priorTransferRunId': prior['transferRunId'], 'transferRunId': cfg['transferRunId'],
              'priorJournal': str(Path(prior['journal']).resolve()),
              'priorJournalSha256': transfer.file_hashes(Path(prior['journal']))['sha256'],
              'sequence': cfg['resumeSequence'], 'prefixBytes': old['nextOffset'],
              'prefixSha256': prefix_sha, 'verifiedAt': transfer.utc_now()}
    state = {**identity(cfg), 'windows': [{**item, 'transferRunId': item.get('transferRunId', prior['transferRunId'])} for item in old['windows']],
             'nextOffset': old['nextOffset'], 'updatedAt': transfer.utc_now(),
             'continuations': [*old.get('continuations', []), anchor]}
    transfer.atomic_json(Path(cfg['journal']), state)
    return {'continued': True, 'storedWindows': len(state['windows']), 'storedBytes': state['nextOffset'],
            'journal': str(Path(cfg['journal']).resolve()), 'anchor': anchor}


def finalize(cfg):
    state, output, partial = load_state(cfg)
    require(state['nextOffset'] == cfg['sourceSize'], 'The original artifact is not complete')
    require(len(state['windows']) == (cfg['sourceSize'] + WINDOW_BYTES - 1) // WINDOW_BYTES, 'Unexpected window count')
    path = output if output.exists() else partial
    expected = {'size': cfg['sourceSize'], 'sha256': cfg['sourceArtifactSha256']}
    transfer.verified_file(path, expected)
    if path == partial:
        require(not output.exists() and not output.is_symlink(), 'Final artifact destination already exists')
        partial.rename(output)
    require(not partial.exists(), 'Uncommitted partial remains beside the final artifact')
    receipt = {'schemaVersion': 1, 'kind': 'github-artifact', 'sourceCommit': cfg['sourceCommit'],
               'runId': cfg['sourceRunId'], 'artifact': {'id': cfg['sourceArtifactId'],
               'name': cfg['sourceArtifactName'], **expected}, 'path': str(output.resolve()),
               'verifiedAt': transfer.utc_now(), 'signature': transfer.file_signature(output),
               'transferMethod': 'verified-ci-window-copy',
               'transport': {'transferRunId': cfg['transferRunId'], 'windowBytes': WINDOW_BYTES,
                             'windowCount': len(state['windows']), 'windows': state['windows'],
                             'continuations': state.get('continuations', [])}}
    receipt_path = Path(cfg['receipt'])
    if receipt_path.exists():
        prior = transfer.read_json(receipt_path)
        for key in ('schemaVersion', 'kind', 'sourceCommit', 'runId', 'artifact', 'path', 'transferMethod', 'transport'):
            require(prior.get(key) == receipt[key], 'Existing final receipt differs from this transfer')
    transfer.atomic_json(receipt_path, receipt)
    return {'complete': True, 'output': str(output.resolve()), 'receipt': str(receipt_path.resolve()),
            'size': cfg['sourceSize'], 'sha256': cfg['sourceArtifactSha256'], 'windowCount': len(state['windows'])}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--config', type=Path, required=True)
    commands = parser.add_subparsers(dest='action', required=True)
    incoming = commands.add_parser('receive')
    incoming.add_argument('--archive', type=Path, required=True)
    incoming.add_argument('--download-receipt', type=Path, required=True)
    incoming.add_argument('--delete-window-archive', action='store_true')
    ack = commands.add_parser('ack')
    ack.add_argument('--sequence', type=int, required=True)
    commands.add_parser('finalize')
    continuation = commands.add_parser('resume')
    continuation.add_argument('--prior-config', type=Path, required=True)
    args = parser.parse_args()
    cfg = settings(args.config)
    if args.action == 'receive':
        return receive(cfg, args.archive, args.download_receipt, args.delete_window_archive)
    if args.action == 'ack':
        return acknowledgment(cfg, args.sequence)
    if args.action == 'resume':
        return resume(cfg, args.prior_config)
    return finalize(cfg)


if __name__ == '__main__':
    try:
        print(json.dumps(main(), ensure_ascii=False))
    except Exception as error:
        print(json.dumps({'error': str(error), 'type': type(error).__name__}), file=sys.stderr)
        raise SystemExit(1)
