//! QA 6351e: מדידת חלופה רב-מילית על אינדקס אמיתי. לא לקומיט.
//! cargo run --release --example alt_measure -- <index_dir>
use search_engine::api::search_engine::{ResultsOrder, SearchEngine, SearchScope};
use std::collections::HashMap;
use std::time::Instant;

type Alts = HashMap<u32, Vec<String>>;

fn count(e: &SearchEngine, q: &str, alts: &Alts) -> u32 {
    e.count_advanced(
        q.into(), String::new(), vec![], 0, 0, HashMap::new(), HashMap::new(),
        alts.clone(), HashMap::new(), HashMap::new(), HashMap::new(), false, false,
        SearchScope::WordDistance, SearchScope::WordDistance, None, None, None, None, None, None,
    )
    .unwrap()
}

fn search(e: &SearchEngine, q: &str, alts: &Alts, order: ResultsOrder) -> usize {
    e.search_advanced(
        q.into(), String::new(), vec![], 100, 0, 0, 0, HashMap::new(), HashMap::new(),
        alts.clone(), HashMap::new(), HashMap::new(), HashMap::new(), order, false, false,
        SearchScope::WordDistance, SearchScope::WordDistance, None, None, None, None, None, None, None,
    )
    .unwrap()
    .len()
}

fn median_ms(mut f: impl FnMut()) -> f64 {
    let mut v = Vec::new();
    for _ in 0..7 {
        let t = Instant::now();
        f();
        v.push(t.elapsed().as_secs_f64() * 1000.0);
    }
    v.sort_by(|a, b| a.partial_cmp(b).unwrap());
    v[3]
}

fn main() {
    let index = std::env::args().nth(1).expect("index dir");
    let e = SearchEngine::new(&index);
    let alt = |p: u32, a: &str| -> Alts { HashMap::from([(p, vec![a.to_string()])]) };
    let none: Alts = HashMap::new();
    let cases: Vec<(&str, &str, Alts)> = vec![
        ("plain", "י\"א", none.clone()),
        ("single-alt", "י\"א", alt(0, "יא")),
        ("multi-alt", "י\"א", alt(0, "אחד עשר")),
        ("phrase-only", "אחד עשר", none.clone()),
        ("plain2", "שנת י\"א", none.clone()),
        ("multi-alt2", "שנת י\"א", alt(1, "אחד עשר")),
        ("phrase-only2", "שנת אחד עשר", none.clone()),
        ("plain3", "אמר ר\"ע", none.clone()),
        ("single-alt3", "אמר ר\"ע", alt(1, "עקיבא")),
        ("multi-alt3", "אמר ר\"ע", alt(1, "רבי עקיבא")),
        ("phrase-only3", "אמר רבי עקיבא", none.clone()),
    ];
    for (name, q, a) in &cases {
        let _ = count(&e, q, a); // חימום
        let n = count(&e, q, a);
        let tc = median_ms(|| {
            count(&e, q, a);
        });
        let tsc = median_ms(|| {
            search(&e, q, a, ResultsOrder::Catalogue);
        });
        let tsr = median_ms(|| {
            search(&e, q, a, ResultsOrder::Relevance);
        });
        println!("{name:13} q={q:14} count={n:8} count_ms={tc:8.1} search100_cat_ms={tsc:8.1} search100_rel_ms={tsr:8.1}");
    }
}
