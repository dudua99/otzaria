claim: qa-exp8639 by worker 00-A at 2026-12-31T18:21:32Z
instructions: QA.md + notes/dec31.md section exp8639 + prbody/exp8639-fix
next: read prbody/exp8639-fix, QA per QA.md
heartbeat: 2026-12-31T18:22:18Z
done so far: test fails on dev (2 of 64 in word_export_service_test), branch diff read; Header/Footer styles already have bidi + sz=szCs + rFonts cs, so rtl runs keep font and size.
running: related tests (test/printing + files importing word_export_service) on /home/user/q39 (branch) and /home/user/base31 (dev), logs /root/logs/q39-*.log
next: counts, analyze/format/ui_lint, merge-tree, docx XML validity + LibreOffice render if available, prbody/exp8639-qa
done: prbody/exp8639-qa 724593087 (READY, no code change; BODY root-cause sentence corrected)
