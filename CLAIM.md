claim: fix-speed67
time: 2027-01-01T09:16:11Z
worker: 00-A
what: perf (notes/jan01.md speed67): 16 builders without buildWhen (last lines of prbody/speed62-fix TABLE.tsv), base perf/settings2-0101
instructions: FIX.md + notes/jan01.md speed67 + notes/dec31.md + notes/round29.md perf29 rules
wip: wip/fix-speed67 (none yet)
done so far:
- claimed
next: read TABLE.tsv of speed62, rules; branch perf/settings3-0101 from perf/settings2-0101
heartbeat: 2027-01-01T09:17:39Z
done so far:
- branch perf/settings3-0101 from origin/perf/settings2-0101 da076c0f1 (local)
- builders without buildWhen (16 of speed62 list): links_list_view 1066 1090 1186 1221 1394; combined_book_screen 3998 4450; simple_text_viewer 3745 3888 4204; page_shape_screen 3377; talmud_daf_strategy 911; tabbed_commentary_panel 232; commentators_tab_screen 897 928; pdf_commentary_panel 2052; pdf_search_screen 1559 1707; text_book_search_screen 1097 1110
- none of the 22 skipped fields is read in these files (grep)
next: counting test + change per file, starting links_list_view (harness: test/widgets/commentary/commentary_read_recovery_test.dart)
