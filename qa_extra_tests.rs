// QA 7783e: extra tests appended locally to rust/src/api/search_engine_tests.rs (not part of the PR).
// The failpoint test needs, locally only: tantivy feature "failpoints" (rust/Cargo.toml line 98) and
// dev-dependency fail = { version = "0.5.0", features = ["failpoints"] }. All 5 pass on 6805377.
// ── QA 7783e (temporary) ──────────────────────────────────────────────
fn qa_fragmented() -> (SearchEngine, TempDir) {
    let (mut engine, dir) = make_engine();
    disable_auto_merge(&mut engine);
    for id in 1..=12 {
        add(&mut engine, id, &format!("שלום {id}"), &format!("/books/{id}.txt"));
        engine.commit().unwrap();
    }
    (engine, dir)
}

#[test]
fn qa_compaction_error_inside_step_restores_writer() {
    let (mut engine, dir) = qa_fragmented();
    assert!(engine.begin_compaction().unwrap());
    let seg = engine.index.searchable_segment_ids().unwrap()[0].uuid_string();
    let mut removed = 0;
    for e in std::fs::read_dir(dir.path()).unwrap() {
        let p = e.unwrap().path();
        if p.file_name().unwrap().to_str().unwrap().starts_with(&seg) {
            std::fs::remove_file(&p).unwrap();
            removed += 1;
        }
    }
    assert!(removed > 0);
    let step = engine.compaction_step();
    eprintln!("QA step result after removing {removed} files: {:?}", step.as_ref().map_err(|e| format!("{e:#}")));
    let end = engine.end_compaction();
    eprintln!("QA end result: {:?}", end.as_ref().map_err(|e| format!("{e:#}")));
    eprintln!("QA holds writer after end: {}", engine.holds_writer_for_tests());
    add(&mut engine, 99, "חדש", "/books/99.txt");
    let commit = engine.commit();
    eprintln!("QA commit after: {:?}", commit.as_ref().map_err(|e| format!("{e:#}")));
    assert!(commit.is_ok());
    assert!(engine.holds_writer_for_tests());
    let again = engine.begin_compaction();
    eprintln!("QA begin again: {:?}", again.as_ref().map_err(|e| format!("{e:#}")));
    assert!(!format!("{:?}", again).contains("already in progress"));
}

#[test]
fn qa_compaction_applies_deletes_made_before_begin() {
    let (mut engine, _dir) = qa_fragmented();
    engine.delete_document_by_id(3).unwrap();
    assert!(engine.begin_compaction().unwrap());
    while engine.compaction_step().unwrap() {}
    engine.end_compaction().unwrap();
    assert_eq!(engine.get_document_count(), 11);
    let ids = search_ids(&mut engine, "שלום");
    assert_eq!(ids.len(), 11);
    assert!(!ids.contains(&3));
}

#[test]
fn qa_compaction_with_bulk_indexing_and_background_merges() {
    let (mut engine, _dir) = make_engine();
    engine.set_bulk_indexing(true).unwrap();
    for id in 1..=40 {
        add(&mut engine, id, &format!("שלום {id}"), &format!("/books/{id}.txt"));
        engine.commit().unwrap();
    }
    if engine.begin_compaction().unwrap() {
        while engine.compaction_step().unwrap() {}
        engine.end_compaction().unwrap();
    }
    assert_eq!(engine.get_document_count(), 40);
    assert_eq!(search_ids(&mut engine, "שלום").len(), 40);
    add(&mut engine, 41, "חדש", "/books/41.txt");
    engine.commit().unwrap();
    assert_eq!(engine.get_document_count(), 41);
}

#[test]
fn qa_two_engines_on_one_dir_during_compaction() {
    let (mut engine, dir) = qa_fragmented();
    assert!(engine.begin_compaction().unwrap());
    let mut second = SearchEngine::new(dir.path().to_str().unwrap());
    eprintln!("QA second holds writer: {}", second.holds_writer_for_tests());
    assert_eq!(second.get_document_count(), 12);
    let w = second.open_index_writer();
    eprintln!("QA second open writer: {:?}", w.as_ref().map_err(|e| format!("{e:#}")));
    while engine.compaction_step().unwrap() {}
    engine.end_compaction().unwrap();
    assert_eq!(engine.get_document_count(), 12);
    drop(second);
    let mut third = SearchEngine::new(dir.path().to_str().unwrap());
    assert_eq!(search_ids(&mut third, "שלום").len(), 12);
}

#[test]
fn qa_failpoint_error_inside_step_restores_writer() {
    let scenario = fail::FailScenario::setup();
    let (mut engine, _dir) = qa_fragmented();
    assert!(engine.begin_compaction().unwrap());
    fail::cfg("FieldSerializer::close_term", "return(qa-injected)").unwrap();
    let step = engine.compaction_step();
    fail::remove("FieldSerializer::close_term");
    eprintln!("QA-FP step: {:?}", step.as_ref().map_err(|e| format!("{e:#}")));
    assert!(step.is_err(), "the injected error must reach compaction_step");
    assert!(!engine.holds_writer_for_tests());
    let end = engine.end_compaction();
    eprintln!("QA-FP end: {:?}", end.as_ref().map_err(|e| format!("{e:#}")));
    eprintln!("QA-FP holds writer after end: {}", engine.holds_writer_for_tests());
    assert_eq!(engine.get_document_count(), 12);
    assert_eq!(search_ids(&mut engine, "שלום").len(), 12);
    add(&mut engine, 99, "חדש", "/books/99.txt");
    engine.commit().unwrap();
    assert!(engine.holds_writer_for_tests());
    assert_eq!(search_ids(&mut engine, "חדש"), vec![99]);
    // A new compaction works and finishes.
    assert!(engine.begin_compaction().unwrap());
    while engine.compaction_step().unwrap() {}
    engine.end_compaction().unwrap();
    assert_eq!(engine.get_document_count(), 13);
    scenario.teardown();
}
