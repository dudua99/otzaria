//! QA 7625e: locate_facet_exact == brute-force position in the full paged ranking (real index).
use search_engine::api::search_engine::{ResultGrouping, ResultsOrder, SearchEngine};
use std::collections::HashSet;
use std::time::Instant;

fn main() {
    let index = std::env::args().nth(1).expect("index dir");
    let engine = SearchEngine::new(&index);
    let queries = ["אמר רבי", "קל וחומר"];
    let targets = ["/הלכה", "/שו״ת", "/ספרות עזר", "/תלמוד בבלי", "/תנ״ך/תורה"];
    let orders = [
        ("cat", ResultsOrder::Catalogue),
        ("gen", ResultsOrder::Generation),
        ("rel", ResultsOrder::Relevance),
    ];
    let groupings: [(&str, Option<ResultGrouping>); 3] = [
        ("flat", None),
        ("identical", Some(ResultGrouping::IdenticalText)),
        ("section", Some(ResultGrouping::SameSection)),
    ];
    let mut bad = 0;
    for q in queries {
        let total = engine
            .count_exact(q.into(), vec![], false, false, None, None, None)
            .unwrap();
        println!("query '{q}' total={total}");
        for target in targets {
            // every id in the target category
            let ids: HashSet<u64> = engine
                .search_exact(
                    q.into(),
                    vec![target.into()],
                    100_000,
                    0,
                    ResultsOrder::Catalogue,
                    false,
                    false,
                    None,
                    None,
                    None,
                    None,
                )
                .unwrap()
                .iter()
                .map(|r| r.id)
                .collect();
            for (gname, g) in groupings {
                for (oname, order) in orders.clone() {
                    let t = Instant::now();
                    let located = engine
                        .locate_facet_exact(
                            q.into(),
                            vec![],
                            vec![target.into()],
                            order.clone(),
                            false,
                            false,
                            g,
                            None,
                            None,
                            None,
                        )
                        .unwrap();
                    let ms = t.elapsed().as_secs_f64() * 1000.0;
                    // brute force over all pages
                    let mut idx = 0u32;
                    let mut found: Option<u32> = None;
                    let mut hidden_before = 0u32;
                    let mut groups = 0u32;
                    'outer: loop {
                        let page = engine
                            .search_exact(
                                q.into(),
                                vec![],
                                1000,
                                idx,
                                order.clone(),
                                false,
                                false,
                                g,
                                None,
                                None,
                                None,
                            )
                            .unwrap();
                        if page.is_empty() {
                            break;
                        }
                        for r in &page {
                            let visible =
                                std::iter::once(r.id).chain(r.merged.iter().map(|m| m.id));
                            if visible.clone().any(|id| ids.contains(&id)) {
                                found = Some(idx);
                                break 'outer;
                            }
                            if r.merged_count as usize > r.merged.len() + 1 {
                                hidden_before += 1;
                            }
                            idx += 1;
                            groups += 1;
                        }
                    }
                    let verdict = if located == found {
                        "OK".to_string()
                    } else if let (Some(l), Some(f)) = (located, found) {
                        if l < f && hidden_before > 0 {
                            format!("EARLIER (hidden members before: {hidden_before})")
                        } else {
                            bad += 1;
                            "MISMATCH".into()
                        }
                    } else if located.is_some() && found.is_none() && hidden_before > 0 {
                        "LOCATED-HIDDEN-MEMBER".into()
                    } else {
                        bad += 1;
                        "MISMATCH".into()
                    };
                    println!("LOC q='{q}' target={target} n_target={} {gname} {oname} locate={located:?} brute={found:?} scanned={groups} locate_ms={ms:.1} => {verdict}", ids.len());
                }
            }
        }
    }
    println!("BAD={bad}");
}
