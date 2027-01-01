claim qa-toldot8662
time: 2027-01-01T01:32:32Z
worker: 00-G
what: independent QA of prbody/toldot8662-fix (Otzaria/toldot-gedolei-yisrael, dudua99 branch data/works-maskil-leeitan-8662 @ 94395912a)
instructions: QA.md + notes/jan01.md section toldot8662
next: clone repo, read rules, verify sources and titles, run checks
progress 2027-01-01T01:34:22Z:
- repo checks on 94395912: unittest 61/61 OK (after pip install mwparserfromhell; without it 1 fail, same on main), validate.py 4151/0 errors, package_release ci-validation + sha256 OK, app bundle has both works with books
- sources verified in data/raw/wikipedia/Q4669081.wikitext (ספריו lines 51-54; Naftali listed under בניו)
next: v45 DB (/home/user/lib45, asset seforim-schema8.db.zst.part-000/001) -> check the 29 titles exist once, official, author 1353; 'יד איתן' and 'מקור חכמה' in library; then BODY/VERDICT -> prbody/toldot8662-qa
done: prbody/toldot8662-qa b27087fd6020f5dafa6f7e84f0df2fbbddf45ba2 (READY, no new commits) 2027-01-01T01:36:43Z
