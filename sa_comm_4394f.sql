-- v42 (seforim.db): commentators with point anchors per Shulchan Aruch / Tur base book, with counts.
-- Output ' | '-separated (sqlite3 -separator ' | '), read by table_4394f_test.dart from /root/sa_comm.txt.
select bs.title, bt.title, count(*) from link l
join link_anchor a on a.linkId=l.id and a.side=0 and a.charEnd is null
join book bs on bs.id=l.sourceBookId join book bt on bt.id=l.targetBookId
where bs.title like 'שולחן ערוך%' or bs.title like 'טור%'
group by 1,2 order by 1, 3 desc;
