"""Focused ZIP64, resume, bounded staging, and verified cleanup regressions."""
import copy
import hashlib
import io
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
import urllib.error
import zipfile

import artifact_transfer as transfer


SOURCE = 'a' * 40
FOLDER = 'fixture_folder'
URL = 'https://sdmntprfixture.oaiusercontent.com/archive?sig=private-test-value'


def digest(data):
    return hashlib.sha256(data).hexdigest()


class Response(io.BytesIO):
    def __init__(self, data, status=200, headers=None):
        super().__init__(data)
        self.status = status
        self.headers = headers or {'Content-Length': str(len(data))}


class InterruptedResponse(Response):
    def __init__(self, data):
        super().__init__(data)
        self.called = False

    def read(self, count=-1):
        if self.called:
            raise urllib.error.URLError('fixture interruption')
        self.called = True
        return super().read(100)


class NonSeekable(io.BytesIO):
    def seek(self, *args):
        raise OSError('Streaming fixture')


class TransferTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.root = Path(self.temporary.name)
        self.archive = self.root / 'actions.zip'
        self.receipt = self.root / 'artifact-receipt.json'
        self.checkpoint = self.root / 'checkpoint.json'
        self.manifest = self.root / 'manifest.json'
        self.staging = self.root / 'staged'
        self.journal = self.root / 'uploads.json'
        self.payload_name = 'Otzaria-Full-test.zip'
        inner = io.BytesIO()
        with zipfile.ZipFile(inner, 'w', compression=zipfile.ZIP_STORED) as archive:
            for name in ('app/regular.exe', 'library/library.exe', 'index/index.exe', 'smart/smart.exe'):
                archive.writestr(name, b'MZ' + name.encode() * 19)
        self.payload = inner.getvalue()
        self.outer = self.make_outer()
        self.plan = {'schemaVersion': 1, 'run_id': 7, 'artifact': {
            'id': 11, 'name': 'full-payload', 'size': len(self.outer), 'sha256': digest(self.outer), 'download_url': URL,
        }}

    def tearDown(self):
        self.temporary.cleanup()

    def make_outer(self, compressed=False, streaming=False, name=None):
        output = NonSeekable() if streaming else io.BytesIO()
        with zipfile.ZipFile(output, 'w', allowZip64=True) as archive:
            info = zipfile.ZipInfo(name or self.payload_name)
            info.compress_type = zipfile.ZIP_DEFLATED if compressed else zipfile.ZIP_STORED
            with archive.open(info, 'w', force_zip64=True) as member:
                member.write(self.payload)
        return output.getvalue()

    def downloader(self, response):
        opener = unittest.mock.Mock()
        opener.open.return_value = response
        return patch('artifact_transfer.urllib.request.build_opener', return_value=opener), opener

    def download(self, data=None):
        data = self.outer if data is None else data
        self.plan['artifact']['size'] = len(data)
        self.plan['artifact']['sha256'] = digest(data)
        mocked, unused = self.downloader(Response(data))
        with mocked:
            return transfer.download(self.plan, self.archive, self.receipt, SOURCE)

    def audit(self, ci_manifest=None):
        return transfer.audit(self.archive, self.receipt, self.payload_name, len(self.payload), digest(self.payload),
                              self.checkpoint, self.manifest, part_size=160, ci_manifest_path=ci_manifest)

    def stage(self):
        return transfer.stage(self.checkpoint, self.staging, self.journal, FOLDER)

    def receipts(self, files):
        return {'schemaVersion': 1, 'uploads': [{
            'name': file['name'], 'file_id': 'drive_' + file['name'].replace('.', '_'), 'title': file['name'],
            'parent_ids': [FOLDER], 'size': str(file['size']), 'sha256_checksum': file['sha256'],
            'md5_checksum': file['md5'], 'shared': False,
        } for file in files]}

    def test_zip64_streaming_descriptor_and_all_batches(self):
        outer = self.make_outer(streaming=True)
        self.download(outer)
        self.audit()
        cp = json.loads(self.checkpoint.read_text())
        self.assertEqual(outer[cp['payload']['dataOffset']:cp['payload']['dataOffset'] + len(self.payload)], self.payload)
        reconstructed = bytearray()
        while True:
            staged = self.stage()
            self.assertLessEqual(len(staged['files']), 3)
            self.assertLessEqual(staged['stagedBytes'], 480)
            if staged['complete']:
                break
            for file in staged['files']:
                reconstructed.extend(Path(file['path']).read_bytes())
            transfer.record(self.receipts(staged['files']), self.checkpoint, self.staging, self.journal, FOLDER)
        self.assertEqual(bytes(reconstructed), self.payload)
        self.assertEqual(list(self.staging.iterdir()), [])
        self.assertFalse((self.root / self.payload_name).exists())
        self.assertNotIn(URL, self.receipt.read_text())
        self.assertNotIn(URL, self.checkpoint.read_text())
        self.assertNotIn(URL, self.journal.read_text())

    def test_interrupted_download_resumes_from_verified_range(self):
        mocked, unused = self.downloader(InterruptedResponse(self.outer))
        with mocked, self.assertRaisesRegex(ValueError, 'interrupted'):
            transfer.download(self.plan, self.archive, self.receipt, SOURCE)
        self.assertEqual(self.archive.with_name('actions.zip.partial').stat().st_size, 100)
        headers = {'Content-Length': str(len(self.outer) - 100), 'Content-Range': f'bytes 100-{len(self.outer)-1}/{len(self.outer)}'}
        mocked, opener = self.downloader(Response(self.outer[100:], 206, headers))
        with mocked:
            transfer.download(self.plan, self.archive, self.receipt, SOURCE)
        self.assertEqual(opener.open.call_args.args[0].get_header('Range'), 'bytes=100-')
        self.assertEqual(self.archive.read_bytes(), self.outer)

    def test_server_ignoring_range_restarts_instead_of_appending(self):
        mocked, unused = self.downloader(InterruptedResponse(self.outer))
        with mocked, self.assertRaises(ValueError):
            transfer.download(self.plan, self.archive, self.receipt, SOURCE)
        self.download()
        self.assertEqual(self.archive.read_bytes(), self.outer)

    def test_download_rejects_wrong_outer_digest(self):
        self.plan['artifact']['sha256'] = '0' * 64
        mocked, unused = self.downloader(Response(self.outer))
        with mocked, self.assertRaisesRegex(ValueError, 'Artifact SHA256 mismatch'):
            transfer.download(self.plan, self.archive, self.receipt, SOURCE)
        self.assertFalse(self.archive.exists())
        self.assertFalse(self.receipt.exists())

    def test_rename_before_receipt_can_recover(self):
        original = transfer.atomic_json

        def fail_final(path, value):
            if path == self.receipt:
                raise OSError('simulated interrupted receipt commit')
            original(path, value)

        mocked, unused = self.downloader(Response(self.outer))
        with mocked, patch('artifact_transfer.atomic_json', side_effect=fail_final), self.assertRaises(OSError):
            transfer.download(self.plan, self.archive, self.receipt, SOURCE)
        self.assertTrue(self.archive.exists())
        with patch('artifact_transfer.urllib.request.build_opener', side_effect=AssertionError('No redownload required')):
            result = transfer.download(self.plan, self.archive, self.receipt, SOURCE)
        self.assertTrue(result['recoveredReceipt'])

    def test_unsafe_name_and_compression_are_rejected(self):
        for compressed, name in ((True, self.payload_name), (False, '../unexpected.zip')):
            outer = self.make_outer(compressed=compressed, name=name)
            archive = self.root / ('compressed.zip' if compressed else 'unsafe.zip')
            receipt = self.root / ('compressed.json' if compressed else 'unsafe.json')
            plan = copy.deepcopy(self.plan)
            plan['artifact']['size'], plan['artifact']['sha256'] = len(outer), digest(outer)
            mocked, unused = self.downloader(Response(outer))
            with mocked:
                transfer.download(plan, archive, receipt, SOURCE)
            with self.assertRaises(ValueError):
                transfer.audit(archive, receipt, self.payload_name, len(self.payload), digest(self.payload), self.checkpoint, self.manifest, 160)
        self.assertFalse(self.checkpoint.exists())

    def test_inner_crc_is_checked_before_checkpoint(self):
        outer = bytearray(self.outer)
        central = outer.index(b'PK\x01\x02')
        outer[central + 16] ^= 1
        self.download(bytes(outer))
        with self.assertRaises(zipfile.BadZipFile):
            self.audit()
        self.assertFalse(self.checkpoint.exists())

    def test_ci_parts_must_match_and_ci_input_is_not_changed(self):
        self.download()
        ci_path = self.root / 'CI-manifest.json'
        full = {'variant': 'full', 'name': self.payload_name, 'size': len(self.payload), 'sha256': digest(self.payload),
                'parts': [{'name': f'{self.payload_name}.part-{n:03d}', 'size': len(self.payload[offset:offset+160]),
                           'sha256': digest(self.payload[offset:offset+160])} for n, offset in enumerate(range(0, len(self.payload), 160))]}
        ci = {'schemaVersion': 1, 'sourceCommit': SOURCE, 'partSize': 160, 'artifacts': [full, {'variant': 'regular', 'fixture': True}]}
        ci_path.write_text(json.dumps(ci))
        original = ci_path.read_bytes()
        self.audit(ci_path)
        self.assertEqual(ci_path.read_bytes(), original)
        self.assertEqual(json.loads(self.manifest.read_text())['artifacts'][1]['variant'], 'regular')
        ci['artifacts'][0]['parts'][0]['sha256'] = '0' * 64
        ci_path.write_text(json.dumps(ci))
        with self.assertRaisesRegex(ValueError, 'CI Full parts differs'):
            self.audit(ci_path)

    def test_failed_upload_receipt_preserves_staging(self):
        self.download(); self.audit()
        staged = self.stage()
        for field, value in (('sha256_checksum', '0' * 64), ('shared', True), ('parent_ids', ['wrong']), ('title', 'wrong')):
            plan = self.receipts(staged['files'])
            plan['uploads'][0][field] = value
            with self.assertRaises(ValueError):
                transfer.record(plan, self.checkpoint, self.staging, self.journal, FOLDER)
            self.assertEqual(len(list(self.staging.iterdir())), 3)
            self.assertFalse(self.journal.exists())

    def test_committed_journal_cleanup_recovers_without_reupload(self):
        self.download(); self.audit()
        first = self.stage()
        original = transfer.atomic_json

        def commit_then_interrupt(path, value):
            original(path, value)
            raise OSError('simulated crash before local cleanup')

        with patch('artifact_transfer.atomic_json', side_effect=commit_then_interrupt), self.assertRaises(OSError):
            transfer.record(self.receipts(first['files']), self.checkpoint, self.staging, self.journal, FOLDER)
        self.assertTrue(self.journal.exists())
        self.assertEqual(len(list(self.staging.iterdir())), 3)
        second = self.stage()
        self.assertEqual(set(second['recoveredCommittedCleanup']), {file['name'] for file in first['files']})
        self.assertTrue({file['name'] for file in second['files']}.isdisjoint(second['recoveredCommittedCleanup']))
        self.assertLessEqual(len(list(self.staging.iterdir())), 3)

    def test_archive_change_after_audit_blocks_staging(self):
        self.download(); self.audit()
        with self.archive.open('ab') as stream:
            stream.write(b'changed')
        with self.assertRaisesRegex(ValueError, 'archive changed'):
            self.stage()

    def test_nonprovider_url_is_rejected(self):
        for value in ('https://example.com/file', 'file:///tmp/source', 'http://sdmntprfixture.oaiusercontent.com/file'):
            with self.assertRaises(ValueError):
                transfer.provider_url(value)


if __name__ == '__main__':
    unittest.main()
