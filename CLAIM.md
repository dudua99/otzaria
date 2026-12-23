claim fix-7372w
worker: 99-U7 (same worker as 7976s)
started: 2026-12-23T12:58Z
instructions: notes/linkrep.md stages C+D; site contract = prbody/7976s-fix (patches + CONTRACT §2.6.1)
wip: wip/7372w (app, base origin/feat/link-report-no-target-7976 1cb4b407b) — pushing now
done so far:
- C: contract package: LinkTargetReportData.linkProblem (target/not_a_link/wrong_target/missing_link), proposedTarget nullable, toJson/toDigestMap, missing-link context validation, ReportServerResponse.linkProblemSupported, fixture link_problem_reports_schema2.json copied byte-identical; dart test in package: 102 pass
- C: app: LinkProblem enum -> structured data; panel edit; service fallback to fixed text on 400 proposed_target_required/digest_mismatch
- env: apt libgtk-3-dev etc needed for flutter test (super_native_extensions build)
next: run flutter tests (link_target dialog/service), fix tests expecting fixed text, add service fallback tests; then stage D
