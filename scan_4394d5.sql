-- v42 (seforim.db): every base line with point anchors (side 0, charEnd NULL) of 2+ different commentators.
-- Output TSV: base title, sourceLineId, commentator titles joined by '|'. Read by scan_4394d5_test.dart (/tmp/colines.tsv).
select base, lid, group_concat(t,'|') from (
  select distinct bs.title base, l.sourceLineId lid, bt.title t
  from link l
  join link_anchor a on a.linkId=l.id and a.side=0 and a.charEnd is null
  join book bs on bs.id=l.sourceBookId
  join book bt on bt.id=l.targetBookId)
group by lid having count(*)>1;
