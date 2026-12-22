# sug22a / sug22b — review the SUGGESTIONS one by one (owner, 22.12)
sug22a: 2786 2835 2877 4453 5589 5595 6033 6367 6433 6695 6974 7033 7096 7152 7209 7390.
sug22b: 7403 7673 7689 7687 7868 7870 7874 7875 7892 7934 7935 7942 7950 7979 7984 7988 7989 7929 7891 7494.
For each read notes/in/<N>.md fully and check upstream/dev. Report: what is asked (1 line) | what already exists on dev (file/sha) | maintainers' latest words, quoted with name+date | category:
 A APPROVED (a maintainer clearly said yes and nobody works on it → smallest implementation: files, size, risk) · B REJECTED (a maintainer clearly said no, quote → may be closed) · C EXISTS (already there: where) ·
 D OPEN (no decision: the single question + recommended answer + size S/M/L) · E NOT-0.9.99 (large roadmap/feature: recommend moving to a later milestone, why) · F LIBRARY (belongs to a library repo: which, patch state).
"אני חושב שלא", "לא נראה לי", "לא בטוח" = lean-no: category D with that quote, not B.
7942: Y-PLONI (22.12) asks dudua99 what a click on the location path in the book details offers today → answer precisely from the code (widget, what is clickable, menu entries), + the smallest change to make the path open the location. 
Result prbody/sug22a-fix (or sug22b-fix): VERDICT.md first line READY + the table; BODY.md = ready Hebrew closing comments ("(בוט) ...") for B and C, and one Hebrew question per D (max 3 lines, options א/ב, recommendation). No code, no PR, no comments.
