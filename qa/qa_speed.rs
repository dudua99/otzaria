//! QA 7625e: speed of the EXISTING search paths (flat + grouped), same file for base and patched engine.
use search_engine::api::search_engine::{ResultGrouping, ResultsOrder, SearchEngine};
use std::time::Instant;

fn main() {
    let index = std::env::args().nth(1).expect("index dir");
    let queries = ["אמר", "אמר רבי", "שבת", "ירושלים", "משה רבנו", "קל וחומר"];
    let groupings: [(&str, Option<ResultGrouping>); 3] = [
        ("flat", None),
        ("identical", Some(ResultGrouping::IdenticalText)),
        ("section", Some(ResultGrouping::SameSection)),
    ];
    let orders = [
        ("cat", ResultsOrder::Catalogue),
        ("rel", ResultsOrder::Relevance),
    ];
    for rep in 0..5 {
        for (gname, g) in groupings {
            for (oname, order) in orders.clone() {
                // a fresh engine per round so no page/group cache is hit
                let engine = SearchEngine::new(&index);
                for q in queries {
                    engine
                        .count_exact(q.into(), vec![], false, false, None, None, None)
                        .unwrap();
                }
                let t = Instant::now();
                let mut n = 0usize;
                for q in queries {
                    let r = engine
                        .search_and_count_exact(
                            q.into(),
                            vec![],
                            50,
                            0,
                            order.clone(),
                            false,
                            false,
                            g,
                            None,
                            None,
                            None,
                        )
                        .unwrap();
                    n += r.results.len();
                    let r2 = engine
                        .search_exact(
                            q.into(),
                            vec![],
                            50,
                            5000,
                            order.clone(),
                            false,
                            false,
                            g,
                            None,
                            None,
                            None,
                        )
                        .unwrap();
                    n += r2.len();
                }
                println!(
                    "SPEED rep={rep} {gname} {oname} total_ms={:.1} n={n}",
                    t.elapsed().as_secs_f64() * 1000.0
                );
            }
        }
    }
}
