claim: fix-8054o at 2026-12-23T12:53:41Z by worker 99-U1
what: #8054/#8048 title of the commentator hover preview opens the commentator's book (notes/new2312b.md section 8054o)
instructions: FIX.md + notes/new2312b.md section 8054o
wip: wip/fix-8054o (none yet)
next: read commentators_menu.dart / commentator_links_preview.dart, failing test
heartbeat 2026-12-23T12:57:09Z
wip: wip/fix-8054o f8a64102c (test commit + fix commit)
done so far: tests fail on dev (compile: no onOpenLink / onOpen(link)); fix passes 57/57 in the 2 files
next: related suites branch vs base; merge-tree; real shots (env ready in /tmp/w/shots worktree if container alive)
heartbeat 2026-12-23T13:41:31Z
wip: wip/fix-8054o-b 0bdf661d5 (fix commit amended with 2 test adaptations: heading_section_context_menu_test, link_preview_scrollbar_edge_test); wip/fix-8054o is the older head
done so far: BEFORE real shots ok (/tmp harness shots_8054_test.dart: xdotool real pointer + binding.shouldPropagateDevicePointerEvents=true; right-click first verse of בראשית, hover 'מפרשים על פסקה זו' > 'רש"י על בראשית', click preview title)
next: AFTER shots, branch suite rel2 (105 files) + flutter analyze, base done 1127 passed; merge-tree; BODY/VERDICT
done: prbody/8054o-fix (branch feat/open-commentator-from-preview-8054 @ 0bdf661d5, shots qa-shots/8054-real ea775760e) 2026-12-23T13:57:29Z
