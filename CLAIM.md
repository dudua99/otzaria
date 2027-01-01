claim: qa-speed78
time: 2027-01-01T14:15:10Z
worker: 00-B
what: independent QA of prbody/speed78-fix (perf/panelopen-0101 @ 38052f9c1) per QA.md
instructions: QA.md + notes/jan01.md speed77/78 + 11:10Z + round29 perf29

progress 2027-01-01T14:24:19Z:
- found: author chip (authorFilter, rendered by LibraryResultFilters, not in buildWhen) stayed during the whole search after 38052f9c1; test 801ef4d7a fails on branch, passes on base
- fix c1269bf19 (authorFilter in buildWhen) pushed to perf/panelopen-0101
next: related tests branch vs base (test/library + importers of library_panel.dart), analyze, format, ui_lint, merge-tree, prbody/speed78-qa

done: prbody/speed78-qa 199ea7300 (2027-01-01T14:33:21Z); branch perf/panelopen-0101 @ c1269bf19
