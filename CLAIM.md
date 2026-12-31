claim: fix-toc8642
time: 2026-12-31T19:13:00Z
worker: 00-B
instructions: FIX.md + notes/dec31.md sections "Rules for the five issues of 31.12 18:15Z", "Five issues of 31.12 19:20Z", toc8642
plan: #8642 double book title in find-ref (Peri Megadim). Count TOC roots that are the title in another word order over the whole library; fix rule of e455120737 (PR #8431) if safe.
next: setup flutter + library, reproduce

update: 2026-12-31T19:25:05Z
done so far:
- v45 DB (SeforimLibrary v45-20261229144852 seforim-schema8, sha ok) at /tmp/lib45 (container only)
- book 3875 'פרי מגדים משבצות זהב על אורח חיים' in v45: TOC level0 'פרי מגדים על אורח חיים' + 6 level-1 roots (הקדמת המחבר, אגרות, פתיחה כוללת, ..., משבצות זהב). NO root 'פרי מגדים על אורח חיים משבצות זהב' -> bot hypothesis wrong; isTitleName not involved (6 roots).
- line.heRef = 'פרי מגדים על אורח חיים, משבצות זהב,  א, א, א' -> reporter string = book title + heRef words.
- real findRefs probe (worker, v45): no result equals reporter string; TOC results 'title משבצות זהב סימן א', heRef results 'פרי מגדים על אורח חיים, משבצות זהב,  מז, א, א'
next: find surface that prints title + heRef (find-ref? tab/history/bookmark?)

done: prbody/toc8642-fix 9ebc7b4 (2026-12-31T19:27:14Z) NOT READY / NEEDS REPORT
