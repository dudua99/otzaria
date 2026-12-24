claim: fix-size-db
time: 2026-12-24T07:29:32Z
worker: 99-U9
instructions: WORKER.md + notes/size.md (section size-db) + notes/round24.md + notes/btn.md
wip: none yet
next: read notes, scout
heartbeat 2026-12-24T07:31:27Z: v44 seforim.db downloaded+unpacked (6 s zstd -d) in /tmp/w; dbstat breakdown done (line_content 1693MB 38%, line 464, link 218, link indexes ~585). next: read lib/migration/database/line_content_codec.dart, candidate measurements (dup idx_toc_text, WITHOUT ROWID, frame overhead, zstd level/--long for download)
heartbeat 2026-12-24T07:39:03Z: measured: line_content is already zstd L19+dict (re-encode equal), frame headers 68.6MB (magic/dictid/FCS removable ~53MB = 3.4%, needs format change in all readers); WITHOUT ROWID for link_anchor/link_range/link_coverage/line_alt_toc saves ~131MB (schema change); redundant indexes proven by EXPLAIN on a copy: idx_toc_text (dup of UNIQUE) 17.7MB, idx_toctext_text_length 18.2MB, idx_toc_text_id (prefix of idx_tocentry_text_level, never chosen) 19.4MB. Running: zstd -19 --long=27 -T4 of full v44 (/tmp/w/l19long27.zst) to measure the download with a long window (app decodes with windowLogMax 31; default decoders accept 27). Scripts in /tmp/w/scripts (to go to prbody). next: SeforimLibrary patch retiring the 3 indexes (RetiredIndexesTest pattern), download numbers, tables, prbody.
