READY
rb8079: PR #8079 rebased on upstream/dev e34af2750, branch feat/link-report-no-target-7976 force-pushed with lease 7bef47e73 -> 9f7531b22 (5 commits, same content).

Conflicts (both sides kept):
- lib/core/messages/report_messages.dart: dev's new linkTargetRequired text ("יש לכתוב בשדה את היעד המדויק המוצע (אורך הטקסט: עד 2,000 תווים)...") kept; the branch's linkProblemNotALink / linkProblemWrongTarget constants added after it.
- lib/settings/l10n/settings_en.arb: dev's English line for the new linkTargetRequired kept; the branch's 3 entries ("זה לא קישור", "קישור לא נכון", "הגדרת היעד הנכון") added.
- settings_catalogs.g.dart: `dart run tool/generate_settings_l10n.dart` -> "Catalog up-to-date (2117 entries)", no diff (the CI check in reporting_qa.yml passes).

Checks on the rebased branch (Linux, Flutter 3.50.1):
- the full test list of .github/workflows/reporting_qa.yml (32 paths incl. test/reports, test/settings/l10n, link_target_report_service_test): +1179 ~10, all passed.
- packages/otzaria_report_contract: +110, all passed.
- flutter analyze of the changed lib files: no issues.
- pubspec.lock / pubspec.yaml untouched. No comment posted.
