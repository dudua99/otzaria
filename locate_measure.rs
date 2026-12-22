//! מדידת locate_facet_exact על אינדקס אמיתי (issue #7625). לא לקומיט ל-PR.
//! cargo run --release --example locate_measure -- <index_dir>
use search_engine::api::search_engine::{ResultGrouping, ResultsOrder, SearchEngine};
use std::time::Instant;

fn peak_reset() {
    let _ = std::fs::write("/proc/self/clear_refs", "5");
}
fn peak_kb() -> u64 {
    std::fs::read_to_string("/proc/self/status")
        .ok()
        .and_then(|s| {
            s.lines()
                .find(|l| l.starts_with("VmHWM:"))
                .and_then(|l| l.split_whitespace().nth(1)?.parse().ok())
        })
        .unwrap_or(0)
}
fn rss_kb() -> u64 {
    std::fs::read_to_string("/proc/self/status")
        .ok()
        .and_then(|s| {
            s.lines()
                .find(|l| l.starts_with("VmRSS:"))
                .and_then(|l| l.split_whitespace().nth(1)?.parse().ok())
        })
        .unwrap_or(0)
}

fn main() {
    let index = std::env::args().nth(1).expect("index dir");
    let engine = SearchEngine::new(&index);
    let queries = ["אמר", "אמר רבי"];
    let targets = [
        ("near", "/תנ״ך/תורה"),
        ("mid", "/הלכה"),
        ("far", "/שו״ת"),
        ("farthest", "/ספרות עזר"),
    ];
    let orders = [
        ("catalogue", ResultsOrder::Catalogue),
        ("generation", ResultsOrder::Generation),
        ("relevance", ResultsOrder::Relevance),
    ];
    let groupings: [(&str, Option<ResultGrouping>); 2] = [
        ("flat", None),
        ("unified", Some(ResultGrouping::IdenticalText)),
    ];
    // חימום: קובצי האינדקס בזיכרון.
    for q in queries {
        let t = Instant::now();
        let n = engine
            .count_exact(q.into(), vec![], false, false, None, None, None)
            .unwrap();
        println!("warmup count '{q}' = {n} in {} ms", t.elapsed().as_millis());
    }
    for (name, facet) in targets {
        let n = engine
            .count_exact(
                "אמר".into(),
                vec![facet.into()],
                false,
                false,
                None,
                None,
                None,
            )
            .unwrap();
        println!("facet {name} {facet}: hits for 'אמר' = {n}");
    }
    println!("| query | target | grouping | order | locate ms | located | filter-query ms | page@offset ms | locate peak MB (+rss) |");
    println!("|---|---|---|---|---|---|---|---|---|");
    for q in queries {
        for (tname, facet) in targets {
            for (gname, grouping) in groupings {
                for (oname, order) in orders.clone() {
                    let base = rss_kb();
                    peak_reset();
                    let t = Instant::now();
                    let located = engine
                        .locate_facet_exact(
                            q.into(),
                            vec![],
                            vec![facet.into()],
                            order.clone(),
                            false,
                            false,
                            grouping,
                            None,
                            None,
                            None,
                        )
                        .unwrap();
                    let locate_ms = t.elapsed().as_secs_f64() * 1000.0;
                    let peak = peak_kb().saturating_sub(base);
                    let t = Instant::now();
                    let filtered = engine
                        .search_and_count_exact(
                            q.into(),
                            vec![facet.into()],
                            50,
                            0,
                            order.clone(),
                            false,
                            false,
                            grouping,
                            None,
                            None,
                            None,
                        )
                        .unwrap();
                    let filter_ms = t.elapsed().as_secs_f64() * 1000.0;
                    let mut page_ms = f64::NAN;
                    let mut check = String::new();
                    if let Some(at) = located {
                        let t = Instant::now();
                        let page = engine
                            .search_exact(
                                q.into(),
                                vec![],
                                50,
                                at,
                                order.clone(),
                                false,
                                false,
                                grouping,
                                None,
                                None,
                                None,
                            )
                            .unwrap();
                        page_ms = t.elapsed().as_secs_f64() * 1000.0;
                        let want = filtered.results.first().map(|r| r.id);
                        let got = page.first().map(|r| {
                            (
                                r.id,
                                r.merged.iter().map(|m| m.id).collect::<Vec<_>>(),
                                r.merged_count,
                            )
                        });
                        let ok = if grouping.is_some() {
                            "grouped"
                        } else {
                            match (want, &got) {
                                (Some(w), Some((id, merged, _))) => {
                                    if *id == w || merged.contains(&w) {
                                        "yes"
                                    } else {
                                        "NO"
                                    }
                                }
                                _ => "n/a",
                            }
                        };
                        check = format!(
                            " first-of-filter-at-offset={ok} filtered_total={}",
                            filtered.total_count
                        );
                    }
                    println!(
                        "| {q} | {tname} | {gname} | {oname} | {locate_ms:.1} | {located:?} | {filter_ms:.1} | {page_ms:.1} | {:.1} |{check}",
                        peak as f64 / 1024.0
                    );
                }
            }
        }
    }
}
