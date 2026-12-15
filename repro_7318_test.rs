/// issue #7318 repro: a personal book none of whose passages the set holds.
#[test]
fn zz7318_personal_book_sharing_only_headings() {
    const OFFICIAL: &str = "/books/chumash.txt";
    const PERSONAL: &str = "/books/personal.txt";
    let official = "<h1>חומש במדבר</h1>\n<h2>פרשת במדבר</h2>\n<h3>פרק א</h3>\nוידבר יהוה אל משה במדבר סיני באהל מועד באחד לחדש השני\n<h2>פרשת נשא</h2>\n<h3>פרק ד</h3>\nנשא את ראש בני גרשון גם הם לבית אבתם למשפחתם\n<h2>סימן פז</h2>\n<h3>סעיף א</h3>\nבראשית ברא אלהים את השמים ואת הארץ והארץ היתה תהו";
    let personal = "<h1>חומש במדבר</h1>\n<h2>פרשת במדבר</h2>\n<h3>אות א</h3>\nהשפע הבא מן המקור הראשון טוב יותר מן השפע העובר דרך אמצעי\n<h2>פרשת נשא</h2>\n<h3>אות ב</h3>\nענין אחר לגמרי שאין לו שום וקטור בסט הזה כלל ועיקר\n<h2>סימן פז</h2>\n<h3>אות ג</h3>\nעוד קטע ארוך שנכתב בספר האישי בלבד ואין לו העתק בשום מקום";
    let mut books = default_books();
    books.push(("חומש", "/מקרא/חומש", OFFICIAL, 2, official.to_string()));
    let library = build_library_of(&books, false);
    let mut engine = library.engine();
    engine.open_semantic_artifact(library.input()).unwrap();
    add_books(&mut engine, &[("ספר אישי", "/אישי", PERSONAL, 3, personal.to_string())]);
    let token = SemanticCancellationToken::new();
    let covered = engine.semantic_covered_books(dir_string(&library.vectors), &token).unwrap();
    eprintln!("COVERED: {:?}", covered.file_paths);
    for q in ["שפע מקור אמצעי", "השפע הבא מן המקור הראשון טוב יותר מן השפע העובר דרך אמצעי", "פרשת נשא"] {
        let response = search(&engine, q, &["/אישי"], SemanticRetrievalMode::SemanticOnly);
        eprintln!("QUERY {q}: available={} has_more={} fallback={:?}", response.semantic_available, response.has_more, response.fallback_reason);
        for r in &response.results {
            eprintln!("   HIT {} #{} {:?} {}", r.file_path, r.segment, r.source, r.snippet_html);
        }
    }
}
