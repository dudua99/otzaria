//! qa-btn-search3 (local, not for a PR): builds an index of the first N books of a real
//! seforim.db the way the app does (writer threads, commits every 40 books, merges on),
//! and compares two such indexes: documents, terms of every indexed field, searches.
use search_engine::api::library_indexing::{
    IndexingCancellationToken, LibraryBookInput, LibraryBookSource,
};
use search_engine::api::search_engine::{
    configure_line_source, ResultsOrder, SearchEngine, TextStorage,
};
use std::collections::{BTreeMap, BTreeSet};
use std::hash::{DefaultHasher, Hash, Hasher};
use std::time::Instant;
use tantivy::schema::document::Document as _;

fn real_library(path: &str, limit: usize) -> Vec<LibraryBookInput> {
    let connection =
        rusqlite::Connection::open_with_flags(path, rusqlite::OpenFlags::SQLITE_OPEN_READ_ONLY)
            .unwrap();
    let mut statement = connection
        .prepare("SELECT id, title, categoryId FROM book ORDER BY id LIMIT ?1")
        .unwrap();
    let rows = statement
        .query_map([limit as i64], |row| {
            Ok((row.get::<_, i64>(0)?, row.get::<_, String>(1)?, row.get::<_, i64>(2)?))
        })
        .unwrap();
    rows.map(|row| {
        let (id, title, category) = row.unwrap();
        LibraryBookInput {
            source: LibraryBookSource::Library,
            attached_slug: None,
            book_id: id,
            db_title: None,
            title,
            topics: format!("/ספרייה/{category}"),
            file_path: format!("id:{id}"),
            extra_facets: None,
            text_storage: TextStorage::LibraryDb,
            source_hash: Some(71),
        }
    })
    .collect()
}

#[test]
#[ignore = "qa: build"]
fn qa_build() {
    let db = std::env::var("QA_DB").unwrap();
    let dir = std::env::var("QA_DIR").unwrap();
    let books: usize = std::env::var("QA_BOOKS").ok().and_then(|v| v.parse().ok()).unwrap_or(300);
    let economy = std::env::var_os("QA_ECONOMY").is_some();
    std::fs::create_dir_all(&dir).unwrap();
    configure_line_source(db.clone()).unwrap();
    let mut engine = SearchEngine::new(&dir);
    engine.set_economy_indexing(economy).unwrap();
    engine.open_index_writer().unwrap();
    let started = Instant::now();
    let mut inputs = real_library(&db, books).into_iter().peekable();
    while inputs.peek().is_some() {
        let chunk: Vec<_> = inputs.by_ref().take(40).collect();
        engine.add_library_books(chunk, &IndexingCancellationToken::new()).unwrap();
        engine.commit().unwrap();
    }
    let ms = started.elapsed().as_millis();
    println!("QA_BUILD books={books} economy={economy} docs={} ms={ms}", engine.get_document_count());
}

fn h<T: Hash>(t: &T) -> u64 {
    let mut s = DefaultHasher::new();
    t.hash(&mut s);
    s.finish()
}

struct Summary {
    docs: u64,
    doc_hash: u64,
    fields: BTreeMap<String, (usize, u64)>,
    text_terms: Vec<(u64, String)>,
}

fn summarize(dir: &str) -> Summary {
    let index = tantivy::Index::open_in_dir(dir).unwrap();
    let schema = index.schema();
    let reader = index.reader().unwrap();
    let searcher = reader.searcher();
    let mut docs: Vec<u64> = Vec::new();
    let mut terms: BTreeMap<String, BTreeMap<Vec<u8>, u64>> = BTreeMap::new();
    for segment in searcher.segment_readers() {
        let store = segment.get_store_reader(0).unwrap();
        for doc_id in segment.doc_ids_alive() {
            let doc: tantivy::TantivyDocument = store.get(doc_id).unwrap();
            docs.push(h(&doc.to_json(&schema)));
        }
        for (field, entry) in schema.fields() {
            if !entry.is_indexed() {
                continue;
            }
            let inverted = segment.inverted_index(field).unwrap();
            let mut stream = inverted.terms().stream().unwrap();
            let map = terms.entry(entry.name().to_string()).or_default();
            while stream.advance() {
                *map.entry(stream.key().to_vec()).or_default() += stream.value().doc_freq as u64;
            }
        }
    }
    docs.sort_unstable();
    let fields = terms
        .iter()
        .map(|(name, map)| (name.clone(), (map.len(), h(map))))
        .collect();
    let mut text_terms: Vec<(u64, String)> = terms
        .get("text")
        .map(|m| {
            m.iter()
                .filter_map(|(k, v)| String::from_utf8(k.clone()).ok().map(|s| (*v, s)))
                .filter(|(_, s)| s.chars().count() >= 3)
                .collect()
        })
        .unwrap_or_default();
    text_terms.sort_by(|a, b| b.0.cmp(&a.0).then(a.1.cmp(&b.1)));
    Summary { docs: searcher.num_docs(), doc_hash: h(&docs), fields, text_terms }
}

#[test]
#[ignore = "qa: compare"]
fn qa_compare() {
    let a = std::env::var("QA_A").unwrap();
    let b = std::env::var("QA_B").unwrap();
    let sa = summarize(&a);
    let sb = summarize(&b);
    println!("QA_DOCS a={} b={} doc_hash_equal={}", sa.docs, sb.docs, sa.doc_hash == sb.doc_hash);
    let names: BTreeSet<_> = sa.fields.keys().chain(sb.fields.keys()).cloned().collect();
    let mut fields_equal = 0;
    for name in &names {
        let (x, y) = (sa.fields.get(name), sb.fields.get(name));
        println!("QA_FIELD {name} a={:?} b={:?} equal={}", x.map(|v| v.0), y.map(|v| v.0), x == y);
        if x == y {
            fields_equal += 1;
        }
    }
    // 200 searches: every k-th of the "text" terms by document frequency (raw index terms; the
    // engine normalises queries the same way, and a word may hit or not: both sides see it).
    let picks: Vec<String> = {
        let t = &sa.text_terms;
        let step = (t.len() / 200).max(1);
        t.iter().step_by(step).take(200).map(|(_, s)| s.clone()).collect()
    };
    let ea = SearchEngine::new(&a);
    let eb = SearchEngine::new(&b);
    let (mut equal, mut nonempty) = (0, 0);
    for q in &picks {
        let run = |e: &SearchEngine| {
            let mut r: Vec<(String, String, String)> = e
                .search_exact(q.clone(), vec![], 500, 0, ResultsOrder::Catalogue, false, false, None, None, None, None)
                .unwrap()
                .into_iter()
                .map(|r| (r.file_path, r.reference, r.text))
                .collect();
            r.sort();
            r
        };
        let (ra, rb) = (run(&ea), run(&eb));
        if !ra.is_empty() {
            nonempty += 1;
        }
        if ra == rb {
            equal += 1;
        } else {
            println!("QA_SEARCH_DIFF {q} a={} b={}", ra.len(), rb.len());
        }
    }
    println!(
        "QA_RESULT docs_equal={} doc_hash_equal={} fields_equal={}/{} searches_equal={}/{} nonempty={}",
        sa.docs == sb.docs,
        sa.doc_hash == sb.doc_hash,
        fields_equal,
        names.len(),
        equal,
        picks.len(),
        nonempty
    );
}

/// Priority inversion: a search that arrives during a commit waits for the writer (RwLock,
/// as FRB's opaque engine). One core (run under `taskset -c 0`), a busy "UI" thread at the
/// app's priority with QA_DUTY percent load. Prints the commit time and the search's wait.
#[test]
#[ignore = "qa: inversion"]
fn qa_inversion() {
    use std::sync::atomic::{AtomicBool, Ordering};
    use std::sync::{Arc, RwLock};
    use std::time::Duration;
    let db = std::env::var("QA_DB").unwrap();
    let dir = std::env::var("QA_DIR").unwrap();
    let books: usize = std::env::var("QA_BOOKS").ok().and_then(|v| v.parse().ok()).unwrap_or(300);
    let duty: u64 = std::env::var("QA_DUTY").ok().and_then(|v| v.parse().ok()).unwrap_or(100);
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).unwrap();
    configure_line_source(db.clone()).unwrap();
    let mut engine = SearchEngine::new(&dir);
    engine.open_index_writer().unwrap();
    // A first committed part, so the search has something to find.
    let mut inputs = real_library(&db, books * 2).into_iter();
    let first: Vec<_> = inputs.by_ref().take(books).collect();
    engine.add_library_books(first, &IndexingCancellationToken::new()).unwrap();
    engine.commit().unwrap();
    let pending: Vec<_> = inputs.collect();
    let started = Instant::now();
    engine.add_library_books(pending, &IndexingCancellationToken::new()).unwrap();
    let add_ms = started.elapsed().as_millis();
    let engine = Arc::new(RwLock::new(engine));
    let stop = Arc::new(AtomicBool::new(false));
    let ui = {
        let stop = stop.clone();
        std::thread::spawn(move || {
            let mut x = 0u64;
            while !stop.load(Ordering::Relaxed) {
                let t = Instant::now();
                while t.elapsed() < Duration::from_millis(duty / 10) {
                    x = x.wrapping_mul(6364136223846793005).wrapping_add(1);
                }
                if duty < 100 {
                    std::thread::sleep(Duration::from_millis((100 - duty) / 10));
                }
            }
            x
        })
    };
    std::thread::sleep(Duration::from_millis(200));
    let writer = {
        let engine = engine.clone();
        std::thread::spawn(move || {
            let t = Instant::now();
            engine.write().unwrap().commit().unwrap();
            t.elapsed().as_millis()
        })
    };
    std::thread::sleep(Duration::from_millis(50));
    let t = Instant::now();
    let hits = engine
        .read()
        .unwrap()
        .search_exact("שבת".into(), vec![], 50, 0, ResultsOrder::Catalogue, false, false, None, None, None, None)
        .unwrap()
        .len();
    let search_ms = t.elapsed().as_millis();
    let commit_ms = writer.join().unwrap();
    stop.store(true, Ordering::Relaxed);
    ui.join().unwrap();
    // The same search with no commit running, for reference.
    let t = Instant::now();
    engine
        .read()
        .unwrap()
        .search_exact("שבת".into(), vec![], 50, 0, ResultsOrder::Catalogue, false, false, None, None, None, None)
        .unwrap();
    println!(
        "QA_INV duty={duty} books={books}+{books} add_ms={add_ms} commit_ms={commit_ms} search_during_commit_ms={search_ms} hits={hits} search_idle_ms={}",
        t.elapsed().as_millis()
    );
}

/// Searches while the app-like indexing loop runs (add_library_books under the read lock,
/// a commit every 40 books under the write lock, as FRB's opaque engine), with a busy "UI"
/// thread of QA_DUTY percent. Run under `taskset -c 0`. Prints every search's latency.
#[test]
#[ignore = "qa: search load"]
fn qa_search_load() {
    use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
    use std::sync::{Arc, RwLock};
    use std::time::Duration;
    let db = std::env::var("QA_DB").unwrap();
    let dir = std::env::var("QA_DIR").unwrap();
    let duty: u64 = std::env::var("QA_DUTY").ok().and_then(|v| v.parse().ok()).unwrap_or(50);
    let searches: usize = std::env::var("QA_SEARCHES").ok().and_then(|v| v.parse().ok()).unwrap_or(40);
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).unwrap();
    configure_line_source(db.clone()).unwrap();
    let mut engine = SearchEngine::new(&dir);
    engine.open_index_writer().unwrap();
    let mut inputs = real_library(&db, 3000).into_iter();
    let first: Vec<_> = inputs.by_ref().take(300).collect();
    engine.add_library_books(first, &IndexingCancellationToken::new()).unwrap();
    engine.commit().unwrap();
    let rest: Vec<_> = inputs.collect();
    let engine = Arc::new(RwLock::new(engine));
    let stop = Arc::new(AtomicBool::new(false));
    let indexed = Arc::new(AtomicUsize::new(0));
    let commits = Arc::new(std::sync::Mutex::new(Vec::<u128>::new()));
    let ui = {
        let stop = stop.clone();
        std::thread::spawn(move || {
            let mut x = 0u64;
            while !stop.load(Ordering::Relaxed) {
                let t = Instant::now();
                while t.elapsed() < Duration::from_millis(duty / 10) {
                    x = x.wrapping_mul(6364136223846793005).wrapping_add(1);
                }
                if duty < 100 {
                    std::thread::sleep(Duration::from_millis((100 - duty) / 10));
                }
            }
            x
        })
    };
    let indexer = {
        let (engine, stop, indexed, commits) = (engine.clone(), stop.clone(), indexed.clone(), commits.clone());
        std::thread::spawn(move || {
            let mut rest = rest.into_iter().peekable();
            while rest.peek().is_some() && !stop.load(Ordering::Relaxed) {
                let chunk: Vec<_> = rest.by_ref().take(40).collect();
                let n = chunk.len();
                engine.read().unwrap().add_library_books(chunk, &IndexingCancellationToken::new()).unwrap();
                let t = Instant::now();
                engine.write().unwrap().commit().unwrap();
                commits.lock().unwrap().push(t.elapsed().as_millis());
                indexed.fetch_add(n, Ordering::Relaxed);
            }
        })
    };
    let words = ["שבת", "תפילה", "ברכה", "משה", "אמר", "הלכה", "תורה", "ירושלים"];
    let mut lat = Vec::new();
    let started = Instant::now();
    for i in 0..searches {
        std::thread::sleep(Duration::from_millis(500));
        let t = Instant::now();
        engine
            .read()
            .unwrap()
            .search_exact(words[i % words.len()].into(), vec![], 50, 0, ResultsOrder::Relevance, false, false, None, None, None, None)
            .unwrap();
        lat.push(t.elapsed().as_millis());
    }
    let secs = started.elapsed().as_secs_f64();
    stop.store(true, Ordering::Relaxed);
    ui.join().unwrap();
    indexer.join().unwrap();
    let mut sorted = lat.clone();
    sorted.sort();
    let c = commits.lock().unwrap().clone();
    println!(
        "QA_LOAD duty={duty} searches={} median_ms={} p90_ms={} max_ms={} books_indexed={} in {secs:.0}s commits={} commit_ms={:?} all={:?}",
        sorted.len(),
        sorted[sorted.len() / 2],
        sorted[sorted.len() * 9 / 10],
        sorted[sorted.len() - 1],
        indexed.load(Ordering::Relaxed),
        c.len(),
        c,
        lat
    );
}
