// ── issue 7671 measurement: all-books search with a large personal library ──
fn issue_7671_page(engine: &SearchEngine, query: &str, affixes: bool) -> SearchPageResult {
    let options = if affixes {
        query
            .split_whitespace()
            .enumerate()
            .map(|(i, word)| {
                (
                    format!("{word}_{i}"),
                    HashMap::from([
                        ("קידומות".to_string(), true),
                        ("סיומות".to_string(), true),
                    ]),
                )
            })
            .collect()
    } else {
        HashMap::new()
    };
    engine
        .search_and_count_advanced(
            query.into(),
            String::new(),
            vec!["/".to_string()],
            10_000,
            0,
            0,
            0,
            HashMap::new(),
            HashMap::new(),
            HashMap::new(),
            HashMap::new(),
            options,
            HashMap::new(),
            ResultsOrder::Relevance,
            false,
            false,
            SearchScope::WordDistance,
            SearchScope::WordDistance,
            None,
            None,
            None,
            None,
            None,
            None,
            None,
        )
        .unwrap()
}

#[test]
fn issue_7671_all_books_search_with_many_personal_books() {
    let (mut engine, _dir) = make_engine();
    let letters: Vec<char> = "אבגדהוזחטיכלמנסעפצקרשת".chars().collect();
    // 17,578 personal books, each with its own vocabulary, author facet, and
    // (for the second half) affixed forms of both query words.
    let mut forms = 0usize;
    for book in 0..17_578u64 {
        let a = letters[(book as usize) % 22];
        let b = letters[(book as usize / 22) % 22];
        let c = letters[(book as usize / 484) % 22];
        let mut text = format!("{a}{b}{c}מילה {c}{b}{a}דבר שורה של ספר אישי");
        if book >= 8_789 {
            text.push_str(&format!(" {a}{b}וסת{c} {a}{b}המורכב{c}"));
            forms += 1;
        }
        engine
            .add_document_at(
                1_000 + book,
                &format!("אישי {book}"),
                "ref",
                &format!("/ספרים אישיים/תיקייה {}", book % 50),
                &text,
                0,
                book % 3 == 0,
                &format!("/personal/{book}.txt"),
                None,
                None,
                Some(vec![format!("/author/מחבר {}", book % 200)]),
            )
            .unwrap();
        if book % 4_000 == 3_999 {
            engine.commit().unwrap();
        }
    }
    add_with_facets(
        &mut engine,
        1,
        "וכן דין וסת המורכב מכמה ימים עד עשרה בטבת",
        "/הלכה/שולחן ערוך",
        "/official/sa.txt",
        &["/author/מחבר רשמי", "/base"],
    );
    engine.commit().unwrap();
    eprintln!("issue #7671: personal books 17,578, affixed forms per word {forms}");
    for (query, affixes) in [
        ("וסת המורכב", false),
        ("וסת המורכב", true),
        ("וסת", false),
        ("וסת", true),
        ("עשרה בטבת", false),
        ("עשרה בטבת", true),
    ] {
        let page = issue_7671_page(&engine, query, affixes);
        let rank = page.results.iter().position(|r| r.id == 1);
        let official = rank.is_some();
        eprintln!("issue #7671: {query:?} affixes={affixes}: official rank={rank:?} of {}", page.results.len());
        eprintln!(
            "issue #7671: {query:?} affixes={affixes}: total={} official_found={official} truncated={}",
            page.total_count, page.truncated
        );
        assert!(official, "{query:?} affixes={affixes} lost the official book");
    }
}
