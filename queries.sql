-- הרצה: sqlite3 seforim.db < queries.sql   (v44-20261218123905, seforim-schema7.db.zst)
select 'category', count(*), sum(instr(title,'״')>0), sum(instr(title,'"')>0) from category;
select 'book', count(*), sum(instr(title,'״')>0), sum(instr(title,'"')>0), sum(instr(title,'''''')>0) from book;
select 'author', count(*), sum(instr(name,'״')>0), sum(instr(name,'"')>0) from author;
select 'topic', count(*), sum(instr(name,'״')>0), sum(instr(name,'"')>0) from topic;
select 'tocText', count(*), sum(instr(text,'״')>0), sum(instr(text,'"')>0) from tocText;
select 'book_acronym', count(*), sum(instr(term,'״')>0), sum(instr(term,'"')>0) from book_acronym;
select 'collectiveTitleHe', count(collectiveTitleHe), sum(instr(collectiveTitleHe,'״')>0), sum(instr(collectiveTitleHe,'"')>0) from book;
-- לפי מקור
select s.name, count(*), sum(instr(b.title,'״')>0), sum(instr(b.title,'"')>0) from book b join source s on s.id=b.sourceId group by s.name order by 2 desc;
-- שתי כותרות שזהות אחרי איחוד ״->" (צפוי 0)
select count(*) from (select replace(replace(title,'״','"'),'׳','''') n from book group by n having count(distinct title)>1);
-- משפחות "X על ..." בשני הכתיבים
with p as (select substr(title,1,instr(title,' על ')-1) pre from book where instr(title,' על ')>1)
select replace(pre,'״','"') n, group_concat(distinct pre), count(*) from p group by n having count(distinct pre)>1 order by 3 desc;
-- ספרים ב-" בתוך קטגוריה ב-״
select count(*) from book b join category c on c.id=b.categoryId where instr(c.title,'״')>0 and instr(b.title,'"')>0;
