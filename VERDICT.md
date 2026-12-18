IN PROGRESS
lib7611 (Otzaria/otzaria#7611, option ב) — dudua99/SeforimLibrary `fix/boaz-sequential-labels-7611` @ 5d19027d on upstream `otzaria` 7d8ebd84.
- 93f76b05 test (fails on 7d8ebd84: boazLeaves 8 != 10, 0 Yachin anchors != 9), 5d19027d fix. TiferetYisrael tests 10/10 pass on 5d19027d.
- Boaz leaf = the note's own number (last heRef component); structure title "אותיות ביכין" -> "אותיות".
- Yachin: point link_anchor (side 0, label = Boaz number) on every Yachin->Boaz COMMENTARY link of the note's chapter, at the END of the linked Yachin line. Reason: Sefaria's Yachin text has no Boaz marker (no itags, no charLevelData on the 1,588 Boaz<->Yachin link rows; its 419 "(X)" are not Boaz markers — only 5 of 1,474 linked notes coincide).
- Export expectation: 1,484 Boaz notes / 58 tractates; 1,482 same-chapter Boaz->Yachin segment links (anchored), 43 to another chapter (not anchored), 74 book-level rows.
- Build: v1 (7d8ebd84, v43 seed) running; v2 + delta pending.
