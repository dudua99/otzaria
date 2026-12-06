"""Focused receiver regressions. No network, credentials or remote mutations."""
import hashlib
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
import zipfile

import artifact_transfer as transfer
import window_transport as receiver


class WindowReceiverTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.root = Path(self.temp.name)
        self.window_bytes = 32
        self.patch = patch.object(receiver, 'WINDOW_BYTES', self.window_bytes)
        self.patch.start()
        self.original = bytes(range(113))
        self.cfg = {'schemaVersion': 1, 'sourceCommit': 'a' * 40, 'sourceRunId': 4,
                    'sourceArtifactId': 7, 'sourceArtifactName': 'original-actions-artifact',
                    'sourceArtifactSha256': hashlib.sha256(self.original).hexdigest(),
                    'sourceSize': len(self.original), 'transferRunId': 9,
                    'windowBytes': self.window_bytes, 'windowMemberPrefix': 'fixture.outer.zip',
                    'output': str(self.root / 'original.zip'), 'journal': str(self.root / 'journal.json'),
                    'receipt': str(self.root / 'original-receipt.json')}
        self.config_path = self.root / 'config.json'
        transfer.atomic_json(self.config_path, self.cfg)

    def tearDown(self):
        self.patch.stop()
        self.temp.cleanup()

    def make_window(self, sequence, wrong_hash=False, wrong_run=False, extra_member=False):
        offset = sequence * self.window_bytes
        payload = self.original[offset:offset + self.window_bytes]
        sha = hashlib.sha256(payload).hexdigest() if not wrong_hash else 'f' * 64
        name = f'otzaria-drive-window-{sequence:03d}-{offset}-{len(payload)}-{sha}'
        archive = self.root / f'window-{sequence:03d}.zip'
        with zipfile.ZipFile(archive, 'w', zipfile.ZIP_STORED) as zipped:
            zipped.writestr(f'fixture.outer.zip.window-{sequence:03d}.bin', payload)
            if extra_member:
                zipped.writestr('unexpected.txt', b'extra')
        receipt = self.root / f'window-{sequence:03d}-receipt.json'
        transfer.atomic_json(receipt, {'schemaVersion': 1, 'kind': 'github-artifact',
            'sourceCommit': self.cfg['sourceCommit'], 'runId': self.cfg['transferRunId'] + 1 if wrong_run else self.cfg['transferRunId'],
            'path': str(archive), 'artifact': {'id': 100 + sequence, 'name': name,
            'size': archive.stat().st_size, 'sha256': hashlib.sha256(archive.read_bytes()).hexdigest()}})
        return archive, receipt

    def test_complete_reconstruction_and_honest_receipt(self):
        self.assertEqual(receiver.settings(self.config_path), self.cfg)
        for index in range(4):
            result = receiver.receive(self.cfg, *self.make_window(index), delete_archive=True)
            self.assertEqual(result['ack']['sequence'], index)
            self.assertEqual(result['ack']['windowArtifactId'], 100 + index)
            self.assertEqual(result['ack']['sourceArtifactSize'], len(self.original))
            self.assertTrue(result['deletedTemporaryArchive'])
        final = receiver.finalize(self.cfg)
        self.assertTrue(final['complete'])
        self.assertEqual(Path(self.cfg['output']).read_bytes(), self.original)
        receipt = transfer.read_json(Path(self.cfg['receipt']))
        self.assertEqual(receipt['transferMethod'], 'verified-ci-window-copy')
        self.assertEqual(receipt['artifact']['id'], 7)
        self.assertEqual(receipt['runId'], 4)
        self.assertEqual(receipt['transport']['transferRunId'], 9)
        self.assertEqual(receipt['transport']['windowCount'], 4)
        self.assertTrue(receiver.finalize(self.cfg)['complete'])

    def test_missing_sequence_cannot_be_acknowledged(self):
        with self.assertRaisesRegex(ValueError, 'exact sequence'):
            receiver.receive(self.cfg, *self.make_window(1))
        with self.assertRaisesRegex(ValueError, 'not durably recorded'):
            receiver.acknowledgment(self.cfg, 0)

    def test_lost_ack_replays_without_duplicate_append(self):
        args = self.make_window(0)
        first = receiver.receive(self.cfg, *args)
        again = receiver.receive(self.cfg, *args, delete_archive=True)
        self.assertEqual(first['ack'], again['ack'])
        self.assertTrue(again['alreadyStored'])
        self.assertEqual(receiver.acknowledgment(self.cfg, 0), first['ack'])
        self.assertEqual(Path(self.cfg['output'] + '.partial').stat().st_size, 32)

    def test_uncommitted_tail_is_replaced_without_changing_prefix(self):
        receiver.receive(self.cfg, *self.make_window(0))
        partial = Path(self.cfg['output'] + '.partial')
        with partial.open('ab') as stream:
            stream.write(b'interrupted window')
        receiver.receive(self.cfg, *self.make_window(1))
        self.assertEqual(partial.read_bytes(), self.original[:64])

    def test_bad_window_hash_leaves_no_committed_tail(self):
        with self.assertRaisesRegex(ValueError, 'Window SHA256'):
            receiver.receive(self.cfg, *self.make_window(0, wrong_hash=True))
        self.assertEqual(Path(self.cfg['output'] + '.partial').stat().st_size, 0)
        self.assertEqual(transfer.read_json(Path(self.cfg['journal']))['windows'], [])

    def test_wrong_run_and_extra_member_are_rejected(self):
        with self.assertRaisesRegex(ValueError, 'another run'):
            receiver.receive(self.cfg, *self.make_window(0, wrong_run=True))
        with self.assertRaisesRegex(ValueError, 'exactly one payload'):
            receiver.receive(self.cfg, *self.make_window(0, extra_member=True))

    def test_changed_durable_bytes_cannot_produce_ack(self):
        receiver.receive(self.cfg, *self.make_window(0))
        partial = Path(self.cfg['output'] + '.partial')
        data = bytearray(partial.read_bytes())
        data[0] ^= 1
        partial.write_bytes(data)
        with self.assertRaisesRegex(ValueError, 'no longer matches'):
            receiver.acknowledgment(self.cfg, 0)

    def test_original_digest_mismatch_prevents_final_receipt(self):
        self.cfg['sourceArtifactSha256'] = 'f' * 64
        for index in range(4):
            receiver.receive(self.cfg, *self.make_window(index))
        with self.assertRaisesRegex(ValueError, 'SHA256 mismatch'):
            receiver.finalize(self.cfg)
        self.assertFalse(Path(self.cfg['receipt']).exists())
        self.assertFalse(Path(self.cfg['output']).exists())

    def continuation_config(self):
        return {**self.cfg, 'transferRunId': 12, 'allowedPriorTransferRunIds': [9],
                'journal': str(self.root / 'continued-journal.json'),
                'resumeSequence': 2, 'resumePrefixBytes': 64,
                'resumePrefixSha256': hashlib.sha256(self.original[:64]).hexdigest()}

    def test_continuation_preserves_old_run_and_reuses_prefix(self):
        for index in range(2):
            receiver.receive(self.cfg, *self.make_window(index))
        # Existing production receipts were written before per-window run IDs.
        legacy = transfer.read_json(Path(self.cfg['journal']))
        for item in legacy['windows']:
            item.pop('transferRunId')
        transfer.atomic_json(Path(self.cfg['journal']), legacy)
        old_journal = Path(self.cfg['journal']).read_bytes()
        new_cfg = self.continuation_config()
        result = receiver.resume(new_cfg, self.config_path)
        self.assertEqual(result['storedWindows'], 2)
        self.assertEqual(receiver.acknowledgment(new_cfg, 1)['transferRunId'], 9)
        self.cfg = new_cfg
        for index in range(2, 4):
            result = receiver.receive(self.cfg, *self.make_window(index))
            self.assertEqual(result['ack']['transferRunId'], 12)
        receiver.finalize(self.cfg)
        self.assertEqual((self.root / 'journal.json').read_bytes(), old_journal)
        proof = transfer.read_json(Path(self.cfg['receipt']))['transport']
        self.assertEqual([item['transferRunId'] for item in proof['windows']], [9, 9, 12, 12])
        self.assertEqual(proof['continuations'][0]['prefixBytes'], 64)
        self.assertEqual(Path(self.cfg['output']).read_bytes(), self.original)

    def test_continuation_rejects_bad_prefix_or_unapproved_run(self):
        for index in range(2):
            receiver.receive(self.cfg, *self.make_window(index))
        bad = {**self.continuation_config(), 'resumePrefixSha256': 'f' * 64}
        with self.assertRaisesRegex(ValueError, 'prefix digest'):
            receiver.resume(bad, self.config_path)
        self.assertFalse(Path(bad['journal']).exists())
        bad = {**self.continuation_config(), 'allowedPriorTransferRunIds': [9, 11]}
        with self.assertRaisesRegex(ValueError, 'explicitly allow only'):
            receiver.resume(bad, self.config_path)
        bad = {**self.continuation_config(), 'sourceArtifactSha256': 'f' * 64}
        with self.assertRaisesRegex(ValueError, 'original artifact'):
            receiver.resume(bad, self.config_path)


if __name__ == '__main__':
    unittest.main()
