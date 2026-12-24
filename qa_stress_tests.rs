//! QA-only (not for commit): stress of commit(&self) against searches, writes, reopen;
//! nice values of every thread; a child that indexes forever for kill -9.
use crate::api::library_indexing::{IndexingCancellationToken, LibraryBookInput, LibraryBookSource};
use crate::api::search_engine::*;
use std::collections::{BTreeMap, BTreeSet, HashMap};
use std::path::Path;
use std::sync::atomic::{AtomicBool, AtomicU64, Ordering};
use std::sync::{Arc, Mutex, RwLock};
use std::time::{Duration, Instant};

const BOOKS: i64 = 400;
const LINES: i64 = 30;
const BATCH: i64 = 10;

fn write_db(db: &Path) {
    let conn = rusqlite::Connection::open(db).unwrap();
    conn.execute_batch(
        "CREATE TABLE book (id INTEGER PRIMARY KEY NOT NULL, title TEXT NOT NULL);
         CREATE TABLE line (id INTEGER PRIMARY KEY NOT NULL, bookId INTEGER NOT NULL,
                            lineIndex INTEGER NOT NULL);
         CREATE INDEX idx_line_book_index ON line(bookId, lineIndex);
         CREATE TABLE line_content (id INTEGER PRIMARY KEY NOT NULL, content TEXT);",
    )
    .unwrap();
    conn.execute_batch("BEGIN").unwrap();
    for book in 1..=BOOKS {
        conn.execute("INSERT INTO book (id, title) VALUES (?1, ?2)", rusqlite::params![book, format!("ספר {book}")]).unwrap();
        for line in 0..LINES {
            let id = book * 10_000 + line;
            conn.execute("INSERT INTO line (id, bookId, lineIndex) VALUES (?1, ?2, ?3)", rusqlite::params![id, book, line]).unwrap();
            conn.execute(
                "INSERT INTO line_content (id, content) VALUES (?1, ?2)",
                rusqlite::params![id, format!("שורה {line} של ספר {book} בראשית ברא אלהים את השמים ואת הארץ והארץ היתה תהו ובהו וחשך על פני תהום")],
            )
            .unwrap();
        }
    }
    conn.execute_batch("COMMIT").unwrap();
}

fn input(book_id: i64) -> LibraryBookInput {
    LibraryBookInput {
        source: LibraryBookSource::Library,
        attached_slug: None,
        book_id,
        db_title: Some(format!("ספר {book_id}")),
        title: format!("כותרת {book_id}"),
        topics: format!("/ספרייה/{book_id}"),
        file_path: format!("id:{book_id}"),
        extra_facets: None,
        text_storage: TextStorage::LibraryDb,
        source_hash: Some(book_id as u64 * 7 + 1),
    }
}

fn search(engine: &SearchEngine, offset: u32) -> anyhow::Result<Vec<SearchResult>> {
    engine.search_advanced(
        "בראשית ברא".into(), String::new(), vec![], 30, offset, 0, 0,
        HashMap::new(), HashMap::new(), HashMap::new(), HashMap::new(), HashMap::new(), HashMap::new(),
        ResultsOrder::Catalogue, false, false, SearchScope::WordDistance, SearchScope::WordDistance,
        None, None, None, None, None, None, None,
    )
}

fn batch(k: u64) -> Vec<LibraryBookInput> {
    let start = (k as i64 * BATCH) % BOOKS;
    (start + 1..=start + BATCH).map(input).collect()
}

/// (comm, nice) of every thread of this process.
fn threads() -> Vec<(String, i64)> {
    let mut out = Vec::new();
    for entry in std::fs::read_dir("/proc/self/task").unwrap().flatten() {
        let Ok(stat) = std::fs::read_to_string(entry.path().join("stat")) else { continue };
        let (Some(open), Some(close)) = (stat.find('('), stat.rfind(')')) else { continue };
        let comm = stat[open + 1..close].to_string();
        let rest: Vec<&str> = stat[close + 2..].split(' ').collect();
        // fields after comm: state(3) ... nice is field 19 -> index 16 here
        out.push((comm, rest[16].parse().unwrap()));
    }
    out
}

fn lowered_name(name: &str) -> bool {
    name.starts_with("thrd-tantivy-in") || name.starts_with("merge_thread_") || name == "segment_updater"
        || name.starts_with("otzaria-prepar") || name.starts_with("docstore-compre")
}

#[test]
#[ignore]
fn qa_stress_commit_search_reopen() {
    let _guard = crate::external_text_tests::guard();
    let secs: u64 = std::env::var("QA_STRESS_SECS").ok().and_then(|s| s.parse().ok()).unwrap_or(60);
    let expect_lowered = std::env::var("QA_EXPECT_LOWERED").is_ok();
    let dir = tempfile::TempDir::new().unwrap();
    let db = dir.path().join("seforim.db");
    write_db(&db);
    configure_line_source(db.display().to_string()).unwrap();
    let index = dir.path().join("index");
    std::fs::create_dir_all(&index).unwrap();
    let open = || {
        let mut e = SearchEngine::new(index.to_str().unwrap());
        e.open_index_writer().unwrap();
        e
    };
    let engine = RwLock::new(open());
    let per_batch = (BATCH * LINES) as u64;
    let stop = AtomicBool::new(false);
    let batches = AtomicU64::new(0);
    let commits = AtomicU64::new(0);
    let searches = AtomicU64::new(0);
    let reopens = AtomicU64::new(0);
    let progress = Mutex::new(Instant::now());
    let seen: Mutex<BTreeMap<String, BTreeSet<i64>>> = Mutex::default();
    let base_nice = threads().iter().find(|t| t.0.starts_with("qa_stress")).map(|t| t.1).unwrap_or(0);
    let deadline = Instant::now() + Duration::from_secs(secs);
    std::thread::scope(|s| {
        let (engine, stop, batches, commits, searches, reopens, progress, seen) =
            (&engine, &stop, &batches, &commits, &searches, &reopens, &progress, &seen);
        std::thread::Builder::new().name("qa-index".into()).spawn_scoped(s, move || {
            let mut k = 0u64;
            while !stop.load(Ordering::Relaxed) {
                let r = engine.read().unwrap().add_library_books(batch(k), &IndexingCancellationToken::new()).unwrap();
                assert_eq!(r.len(), BATCH as usize);
                k += 1;
                batches.store(k, Ordering::Release);
                *progress.lock().unwrap() = Instant::now();
            }
        }).unwrap();
        for c in 0..2 {
            std::thread::Builder::new().name(format!("qa-commit-{c}")).spawn_scoped(s, move || {
                while !stop.load(Ordering::Relaxed) {
                    engine.read().unwrap().commit().unwrap();
                    commits.fetch_add(1, Ordering::AcqRel);
                    std::thread::sleep(Duration::from_millis(50 + 70 * c));
                }
            }).unwrap();
        }
        for n in 0..3 {
            std::thread::Builder::new().name(format!("qa-search-{n}")).spawn_scoped(s, move || {
                let delay: u64 = std::env::var("QA_SEARCH_DELAY").ok().and_then(|s| s.parse().ok()).unwrap_or(0);
                std::thread::sleep(Duration::from_secs(delay));
                let mut last = 0u64;
                while !stop.load(Ordering::Relaxed) {
                    let g = engine.read().unwrap();
                    let count = g.get_document_count();
                    let p1 = search(&g, 0).unwrap();
                    let p2 = search(&g, 30).unwrap();
                    drop(g);
                    assert_eq!(count % per_batch, 0, "a snapshot holds a part of a batch: {count}");
                    assert!(count >= last, "snapshot went back: {last} -> {count}");
                    last = count;
                    // count was read first: later snapshots only grow.
                    assert!(p1.len() <= 30 && (count < 30 || p1.len() == 30), "page 1 {} of {count}", p1.len());
                    assert!(p1.iter().chain(&p2).all(|r| r.text.contains("בראשית")), "wrong text");
                    searches.fetch_add(1, Ordering::AcqRel);
                }
            }).unwrap();
        }
        std::thread::Builder::new().name("qa-reopen".into()).spawn_scoped(s, move || {
            while !stop.load(Ordering::Relaxed) {
                std::thread::sleep(Duration::from_secs(7));
                let mut g = engine.write().unwrap();
                g.commit().unwrap();
                g.close_index_writer();
                *g = open();
                reopens.fetch_add(1, Ordering::AcqRel);
            }
        }).unwrap();
        std::thread::Builder::new().name("qa-watch".into()).spawn_scoped(s, move || {
            while Instant::now() < deadline {
                std::thread::sleep(Duration::from_millis(100));
                for (name, nice) in threads() {
                    seen.lock().unwrap().entry(name).or_default().insert(nice);
                }
                let idle = progress.lock().unwrap().elapsed();
                assert!(idle < Duration::from_secs(120), "no batch for {idle:?}: deadlock?");
            }
            stop.store(true, Ordering::Relaxed);
        }).unwrap();
    });
    let engine = engine.into_inner().unwrap();
    engine.commit().unwrap();
    let total = batches.load(Ordering::Acquire) * per_batch;
    assert_eq!(engine.get_document_count(), total);
    drop(engine);
    let fresh = SearchEngine::new(index.to_str().unwrap());
    assert_eq!(fresh.get_document_count(), total);
    let seen = seen.into_inner().unwrap();
    let mut bad = Vec::new();
    let mut lowered = 0;
    for (name, nices) in &seen {
        if lowered_name(name) {
            if nices.contains(&10) { lowered += 1; }
            if expect_lowered && nices.iter().any(|n| *n != base_nice.max(10)) { bad.push(format!("{name} {nices:?}")); }
        } else if nices.iter().any(|n| *n != base_nice) {
            bad.push(format!("{name} {nices:?}"));
        }
    }
    println!("QA batches={} commits={} searches={} reopens={} docs={} base_nice={base_nice}", batches.load(Ordering::Acquire), commits.load(Ordering::Acquire), searches.load(Ordering::Acquire), reopens.load(Ordering::Acquire), total);
    println!("QA threads seen: {seen:?}");
    assert!(bad.is_empty(), "unexpected nice: {bad:?}");
    assert_eq!(lowered > 0, expect_lowered, "lowered thread names seen: {lowered}");
}

/// Child for kill -9: QA_CHILD_DIR=<dir>. Indexes and commits forever, logging commits.
#[test]
#[ignore]
fn qa_child_index_forever() {
    let Ok(dir) = std::env::var("QA_CHILD_DIR") else { return };
    let dir = Path::new(&dir);
    let db = dir.join("seforim.db");
    if !db.exists() { write_db(&db); }
    configure_line_source(db.display().to_string()).unwrap();
    let index = dir.join("index");
    std::fs::create_dir_all(&index).unwrap();
    let engine = Arc::new(RwLock::new(SearchEngine::new(index.to_str().unwrap())));
    engine.write().unwrap().open_index_writer().unwrap();
    let e2 = engine.clone();
    std::thread::spawn(move || loop { let g = e2.read().unwrap(); let _ = search(&g, 0).unwrap(); });
    let log = dir.join("commits.log");
    for k in 0.. {
        engine.read().unwrap().add_library_books(batch(k), &IndexingCancellationToken::new()).unwrap();
        if k % 3 == 2 {
            std::fs::write(&log, format!("BEGIN {}\n", k + 1)).unwrap();
            engine.read().unwrap().commit().unwrap();
            std::fs::write(&log, format!("END {}\n", k + 1)).unwrap();
        }
    }
}

/// QA_CHILD_DIR=<dir>: after the kill, the index opens, holds whole commits, searches.
#[test]
#[ignore]
fn qa_child_verify() {
    let Ok(dir) = std::env::var("QA_CHILD_DIR") else { return };
    let dir = Path::new(&dir);
    configure_line_source(dir.join("seforim.db").display().to_string()).unwrap();
    let engine = SearchEngine::new(dir.join("index").to_str().unwrap());
    let count = engine.get_document_count();
    let log = std::fs::read_to_string(dir.join("commits.log")).unwrap_or_default();
    let per_commit = (3 * BATCH * LINES) as u64;
    println!("QA verify docs={count} log={log:?}");
    assert_eq!(count % per_commit, 0);
    let batches = count / (BATCH * LINES) as u64;
    let mut parts = log.split_whitespace();
    let (state, n): (&str, u64) = (parts.next().unwrap_or("END"), parts.next().map_or(0, |n| n.parse().unwrap()));
    if state == "END" { assert_eq!(batches, n, "an ended commit is missing"); }
    else { assert!(batches == n || batches + 3 == n, "batches {batches} vs {state} {n}"); }
    let hits = search(&engine, 0).unwrap();
    assert_eq!(hits.len(), (count as usize).min(30));
}

/// Indexing speed with nothing else running: all books, batches of 10, commit every 3.
#[test]
#[ignore]
fn qa_index_speed() {
    let _guard = crate::external_text_tests::guard();
    let dir = tempfile::TempDir::new().unwrap();
    let db = dir.path().join("seforim.db");
    write_db(&db);
    configure_line_source(db.display().to_string()).unwrap();
    let index = dir.path().join("index");
    std::fs::create_dir_all(&index).unwrap();
    let mut engine = SearchEngine::new(index.to_str().unwrap());
    engine.open_index_writer().unwrap();
    let started = Instant::now();
    let rounds = 2 * BOOKS as u64 / BATCH as u64;
    for k in 0..rounds {
        engine.add_library_books(batch(k), &IndexingCancellationToken::new()).unwrap();
        if k % 3 == 2 { engine.commit().unwrap(); }
    }
    engine.commit().unwrap();
    println!("QA speed {} batches in {} ms", rounds, started.elapsed().as_millis());
}

/// One core (run under taskset -c 0), a busy "UI" thread at the normal priority: how long a
/// search issued during `optimize` (which holds the engine exclusively) waits.
#[test]
#[ignore]
fn qa_optimize_inversion() {
    let _guard = crate::external_text_tests::guard();
    let dir = tempfile::TempDir::new().unwrap();
    let db = dir.path().join("seforim.db");
    write_db(&db);
    configure_line_source(db.display().to_string()).unwrap();
    let index = dir.path().join("index");
    std::fs::create_dir_all(&index).unwrap();
    let mut engine = SearchEngine::new(index.to_str().unwrap());
    engine.open_index_writer().unwrap();
    if std::env::var("QA_BULK").is_ok() { engine.set_bulk_indexing(true).unwrap(); }
    let rounds: u64 = std::env::var("QA_ROUNDS").ok().and_then(|s| s.parse().ok()).unwrap_or(160);
    for k in 0..rounds {
        engine.add_library_books(batch(k), &IndexingCancellationToken::new()).unwrap();
        if k % 4 == 3 { engine.commit().unwrap(); }
    }
    engine.commit().unwrap();
    if std::env::var("QA_DELETES").is_ok() {
        // as "replacing": the old documents of every book deleted, the books added again
        engine.delete_documents_by_file_paths((1..=BOOKS).map(|b| format!("id:{b}")).collect()).unwrap();
        for k in 0..(BOOKS as u64 / BATCH as u64) {
            engine.add_library_books(batch(k), &IndexingCancellationToken::new()).unwrap();
        }
        engine.commit().unwrap();
    }
    let segments = engine.get_segment_count().unwrap();
    let load = std::env::var("QA_UI").is_ok();
    let engine = RwLock::new(engine);
    let stop = AtomicBool::new(false);
    std::thread::scope(|s| {
        if load {
            std::thread::Builder::new().name("qa-ui".into()).spawn_scoped(s, || {
                let mut x = 0u64;
                while !stop.load(Ordering::Relaxed) { x = x.wrapping_mul(31).wrapping_add(7); std::hint::black_box(x); }
            }).unwrap();
        }
        let (tx, rx) = std::sync::mpsc::channel();
        let engine_ref = &engine;
        let opt = std::thread::Builder::new().name("qa-optimize".into()).spawn_scoped(s, move || {
            let engine = engine_ref;
            let mut g = engine.write().unwrap();
            tx.send(()).unwrap();
            let t = Instant::now();
            g.optimize().unwrap();
            t.elapsed()
        }).unwrap();
        rx.recv().unwrap();
        std::thread::sleep(Duration::from_millis(50));
        let t = Instant::now();
        let hits = search(&engine.read().unwrap(), 0).unwrap().len();
        let wait = t.elapsed();
        let took = opt.join().unwrap();
        stop.store(true, Ordering::Relaxed);
        println!("QA optimize ui={load} segments={segments} optimize={} ms search_wait={} ms hits={hits}", took.as_millis(), wait.as_millis());
    });
}
