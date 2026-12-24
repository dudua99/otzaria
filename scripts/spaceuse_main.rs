use tantivy::Index;
fn main() {
    let dir = std::env::args().nth(1).expect("index dir");
    let index = Index::open_in_dir(&dir).expect("open");
    let reader = index.reader().expect("reader");
    let searcher = reader.searcher();
    let su = searcher.space_usage().expect("space usage");
    println!("segments {} total {}", su.segments().len(), su.total());
    use std::collections::BTreeMap;
    let mut per: BTreeMap<(String, String), u64> = BTreeMap::new();
    let mut comp: BTreeMap<String, u64> = BTreeMap::new();
    for seg in su.segments() {
        let parts: [(&str, &tantivy::space_usage::PerFieldSpaceUsage); 5] = [
            ("termdict", seg.termdict()), ("postings", seg.postings()), ("positions", seg.positions()),
            ("fast", seg.fast_fields()), ("fieldnorm", seg.fieldnorms()),
        ];
        for (name, pf) in parts {
            *comp.entry(name.to_string()).or_default() += pf.total().get_bytes();
            for fu in pf.fields() {
                let fname = fu.field_name().to_string();
                *per.entry((name.to_string(), fname)).or_default() += fu.total().get_bytes();
            }
        }
        *comp.entry("store".into()).or_default() += seg.store().total().get_bytes();
        *comp.entry("deletes".into()).or_default() += seg.deletes().get_bytes();
    }
    for (k, v) in &comp { println!("COMP\t{}\t{:.1}", k, *v as f64 / 1e6); }
    for ((c, f), v) in &per { if *v > 0 { println!("FIELD\t{}\t{}\t{:.1}", c, f, *v as f64 / 1e6); } }
}
