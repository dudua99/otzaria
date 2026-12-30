claim: 2026-12-30T08:15:55Z worker 99-U8
task: qa-crash8338 per QA.md (independent QA of prbody/crash8338-fix)
instructions: WORKER.md 2a + QA.md + notes/pal30.md crash8338
heartbeat: 2026-12-30T08:19:39Z
done so far:
- producer gtests reproduced: base (6d5933c) 10 fail/175 pass with the new tests; patched 185/185 (ASan)
- finding (non-blocking): native.2 patch 020 base::UTF16LengthOfUTF8 says 'stops at first NUL, as UTF8ToUTF16 does'; the patch makes Utf8ToUtf16 use full view -> MaxTextOffset < GetText().length() for names with NUL (safe direction); overcount only for bytes Dart never emits
next: old-vs-new equality on valid input, own TextInputModel sequences, Flutter 3.50.1 probe (RTL mid-pair offsets), then prbody/crash8338-qa
done: prbody/crash8338-qa 766663a 2026-12-30T08:24:09Z
