use search_engine::api::search_engine::{ResultGrouping, ResultsOrder, SearchEngine};
use std::alloc::{GlobalAlloc, Layout, System};
use std::sync::atomic::{AtomicUsize, Ordering::Relaxed};
use std::time::Instant;
struct Counting;
static CUR: AtomicUsize = AtomicUsize::new(0);
static PEAK: AtomicUsize = AtomicUsize::new(0);
unsafe impl GlobalAlloc for Counting {
    unsafe fn alloc(&self, l: Layout) -> *mut u8 {
        let p = System.alloc(l);
        if !p.is_null() {
            let c = CUR.fetch_add(l.size(), Relaxed) + l.size();
            PEAK.fetch_max(c, Relaxed);
        }
        p
    }
    unsafe fn dealloc(&self, p: *mut u8, l: Layout) {
        System.dealloc(p, l);
        CUR.fetch_sub(l.size(), Relaxed);
    }
    unsafe fn realloc(&self, p: *mut u8, l: Layout, n: usize) -> *mut u8 {
        let r = System.realloc(p, l, n);
        if !r.is_null() {
            if n > l.size() {
                let c = CUR.fetch_add(n - l.size(), Relaxed) + n - l.size();
                PEAK.fetch_max(c, Relaxed);
            } else {
                CUR.fetch_sub(l.size() - n, Relaxed);
            }
        }
        r
    }
}
#[global_allocator]
static A: Counting = Counting;
fn main() {
    let engine = SearchEngine::new(&std::env::args().nth(1).unwrap());
    for q in ["אמר", "אמר רבי"] {
        engine
            .count_exact(q.into(), vec![], false, false, None, None, None)
            .unwrap();
    }
    let mb = |b: usize| b as f64 / 1048576.0;
    for round in 0..2 {
        for q in ["אמר רבי", "אמר"] {
            for (gname, g) in [
                ("flat", None),
                ("unified", Some(ResultGrouping::IdenticalText)),
            ] {
                for (oname, o) in [
                    ("cat", ResultsOrder::Catalogue),
                    ("rel", ResultsOrder::Relevance),
                ] {
                    let base = CUR.load(Relaxed);
                    PEAK.store(base, Relaxed);
                    let t = Instant::now();
                    let r = engine
                        .locate_facet_exact(
                            q.into(),
                            vec![],
                            vec!["/הלכה".into()],
                            o.clone(),
                            false,
                            false,
                            g,
                            None,
                            None,
                            None,
                        )
                        .unwrap();
                    let lms = t.elapsed().as_secs_f64() * 1000.0;
                    let lpeak = mb(PEAK.load(Relaxed) - base);
                    let base = CUR.load(Relaxed);
                    PEAK.store(base, Relaxed);
                    let t = Instant::now();
                    engine
                        .search_and_count_exact(
                            q.into(),
                            vec![],
                            50,
                            0,
                            o.clone(),
                            false,
                            false,
                            g,
                            None,
                            None,
                            None,
                        )
                        .unwrap();
                    let sms = t.elapsed().as_secs_f64() * 1000.0;
                    let speak = mb(PEAK.load(Relaxed) - base);
                    println!("PEAK round={round} q='{q}' {gname} {oname}: locate {lms:.0} ms heap-peak {lpeak:.1} MB -> {r:?} | search_and_count page0 {sms:.0} ms heap-peak {speak:.1} MB");
                }
            }
        }
    }
}
