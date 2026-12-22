/// QA 6351e + 7625e: חלופה רב-מילית גם באיתור הקטגוריה (אותה בניית שאילתה).
#[test]
fn qa_locate_with_multi_word_alternative_matches_the_stream() {
    let (engine, _dir) = ranking_fixture();
    let alts = HashMap::from([(0u32, vec!["רבי עקיבא".to_string()])]);
    let mut nonempty = 0;
    for order in RANKING_ORDERS {
        for grouping in RANKING_GROUPINGS {
            let results = engine
                .search_advanced(
                    "רע\"ק".into(),
                    String::new(),
                    vec![],
                    10_000,
                    0,
                    0,
                    0,
                    HashMap::new(),
                    HashMap::new(),
                    alts.clone(),
                    HashMap::new(),
                    HashMap::new(),
                    HashMap::new(),
                    order,
                    false,
                    false,
                    SearchScope::WordDistance,
                    SearchScope::WordDistance,
                    grouping,
                    None,
                    None,
                    None,
                    None,
                    None,
                    None,
                )
                .unwrap();
            if !results.is_empty() {
                nonempty += 1;
            }
            for target in RANKING_TARGETS {
                assert_eq!(
                    engine
                        .locate_facet_advanced(
                            "רע\"ק".into(),
                            String::new(),
                            vec![],
                            vec![target.into()],
                            0,
                            0,
                            HashMap::new(),
                            HashMap::new(),
                            alts.clone(),
                            HashMap::new(),
                            HashMap::new(),
                            HashMap::new(),
                            order,
                            false,
                            false,
                            SearchScope::WordDistance,
                            SearchScope::WordDistance,
                            grouping,
                            None,
                            None,
                            None,
                            None,
                            None,
                            None,
                        )
                        .unwrap(),
                    expected_position(&results, target),
                    "{target} {order:?} {grouping:?}"
                );
            }
        }
    }
    assert_eq!(nonempty, 9);
}
