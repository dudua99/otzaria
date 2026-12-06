"""Local-only batch-six regression fixtures; no provider calls or real receipts."""
import json
from pathlib import Path
import types
import unittest
from unittest.mock import patch

import artifact_transfer as transfer
import test_artifact_transfer as fixtures


class BatchSixTests(unittest.TestCase):
    def setUp(self):
        self.f = fixtures.TransferTests()
        self.f.setUp()
        self.addCleanup(self.f.tearDown)
        self.f.download()
        self.f.audit()

    def stage(self, maximum=6):
        return transfer.stage(self.f.checkpoint, self.f.staging, self.f.journal, fixtures.FOLDER, maximum)

    def record(self, files):
        return transfer.record(self.f.receipts(files), self.f.checkpoint, self.f.staging, self.f.journal, fixtures.FOLDER)

    def test_six_parts_commit_and_idempotent_receipt_replay(self):
        staged = self.stage()
        self.assertEqual(len(staged['files']), 6)
        self.assertEqual(staged['stagedBytes'], 960)
        first = self.record(staged['files'])
        repeated = self.record(staged['files'])
        self.assertEqual(first['uploadedParts'], 6)
        self.assertEqual(repeated['uploadedParts'], 6)
        self.assertEqual(list(self.f.staging.iterdir()), [])

    def test_bad_sixth_receipt_preserves_all_six_and_no_journal(self):
        staged = self.stage()
        plan = self.f.receipts(staged['files'])
        plan['uploads'][-1]['sha256_checksum'] = '0' * 64
        with self.assertRaisesRegex(ValueError, 'Drive SHA256 mismatch'):
            transfer.record(plan, self.f.checkpoint, self.f.staging, self.f.journal, fixtures.FOLDER)
        self.assertEqual(len(list(self.f.staging.iterdir())), 6)
        self.assertFalse(self.f.journal.exists())

    def test_six_part_committed_journal_recovers_interrupted_cleanup(self):
        staged = self.stage()
        original = transfer.atomic_json
        def interrupt(path, value):
            original(path, value)
            raise OSError('fixture interruption after durable commit')
        with patch.object(transfer, 'atomic_json', side_effect=interrupt), self.assertRaises(OSError):
            self.record(staged['files'])
        self.assertEqual(len(list(self.f.staging.iterdir())), 6)
        resumed = self.stage()
        self.assertEqual(set(resumed['recoveredCommittedCleanup']), {x['name'] for x in staged['files']})
        self.assertEqual(resumed['uploadedParts'], 6)
        self.assertTrue({x['name'] for x in resumed['files']}.isdisjoint(resumed['recoveredCommittedCleanup']))

    def test_complete_batch_disk_preflight_and_exact_boundary(self):
        available = 6 * 160 + transfer.BLOCK_SIZE
        with patch.object(transfer.shutil, 'disk_usage', return_value=types.SimpleNamespace(free=available - 1)):
            with self.assertRaisesRegex(ValueError, 'complete staging batch'):
                self.stage()
        self.assertEqual(list(self.f.staging.iterdir()), [])
        with patch.object(transfer.shutil, 'disk_usage', return_value=types.SimpleNamespace(free=available)):
            self.assertEqual(len(self.stage()['files']), 6)

    def test_remaining_staging_space_excludes_existing_verified_files(self):
        self.stage(3)
        available = 3 * 160 + transfer.BLOCK_SIZE
        with patch.object(transfer.shutil, 'disk_usage', return_value=types.SimpleNamespace(free=available)):
            self.assertEqual(len(self.stage()['files']), 6)

    def test_seven_rejected_and_decimal_per_file_cap_unchanged(self):
        self.assertEqual(transfer.PART_SIZE, 96_000_000)
        with self.assertRaisesRegex(ValueError, 'one and six'):
            self.stage(7)
        staged = self.stage()
        with self.assertRaisesRegex(ValueError, 'one to six'):
            self.record(staged['files'] + [staged['files'][0]])
        cp = json.loads(self.f.checkpoint.read_text())
        cp['parts'][0]['size'] = 96_000_001
        self.f.checkpoint.write_text(json.dumps(cp))
        with self.assertRaisesRegex(ValueError, 'Checkpoint part exceeds'):
            self.stage()


if __name__ == '__main__':
    unittest.main()
