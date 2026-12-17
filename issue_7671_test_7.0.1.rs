#[cfg(test)]
mod issue_7671_measure {
    use super::*;

    fn page(engine: &SearchEngine, query: &str, affixes: bool) -> SearchPageResult {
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
                query.into(), String::new(), vec!["/".to_string()], 10_000, 0, 0, 0,
                HashMap::new(), HashMap::new(), HashMap::new(), HashMap::new(),
                options, HashMap::new(), ResultsOrder::Relevance, false, false,
                SearchScope::WordDistance, SearchScope::WordDistance,
                None, None, None, None, None,
            )
            .unwrap()
    }

    #[test]
    fn issue_7671_all_books_search_with_many_personal_books() {
        let dir = tempfile::TempDir::new().unwrap();
        let mut engine = SearchEngine::new(dir.path().to_str().unwrap());
        let letters: Vec<char> = "אבגדהוזחטיכלמנסעפצקרשת".chars().collect();
        let mut forms = 0usize;
        for book in 0..17_578u32 {
            let i = book as usize;
            let (a, b, c) = (letters[i % 22], letters[(i / 22) % 22], letters[(i / 484) % 22]);
            let mut text = format!("{a}{b}{c}מילה {c}{b}{a}דבר שורה של ספר אישי");
            if book >= 8_789 {
                text.push_str(&format!(" {a}{b}וסת{c} {a}{b}המורכב{c}"));
                forms += 1;
            }
            engine
                .add_document(
                    book, &format!("אישי {book}"), "ref",
                    &format!("/ספרים אישיים/תיקייה {}", book % 50), &text, 0,
                    book % 3 == 0, &format!("/personal/{book}.txt"), None,
                    Some(vec![format!("/author/מחבר {}", book % 200)]),
                )
                .unwrap();
            if book % 4_000 == 3_999 {
                engine.commit().unwrap();
            }
        }
        engine
            .add_document(
                0, "רשמי", "ref", "/הלכה/שולחן ערוך",
                "וכן דין וסת המורכב מכמה ימים עד עשרה בטבת", 0, false,
                "/official/sa.txt", None,
                Some(vec!["/author/מחבר רשמי".to_string(), "/base".to_string()]),
            )
            .unwrap();
        engine.commit().unwrap();
        eprintln!("issue #7671 (7.0.1): personal books 17,578, affixed forms per word {forms}");
        for (query, affixes) in [
            ("וסת המורכב", false), ("וסת המורכב", true), ("וסת", false),
            ("וסת", true), ("עשרה בטבת", false), ("עשרה בטבת", true),
        ] {
            let p = page(&engine, query, affixes);
            let rank = p.results.iter().position(|r| r.title == "רשמי");
            let official = rank.is_some();
            eprintln!("issue #7671 (7.0.1): {query:?} affixes={affixes}: official rank={rank:?} of {}", p.results.len());
            eprintln!(
                "issue #7671 (7.0.1): {query:?} affixes={affixes}: total={} official_found={official} truncated={}",
                p.total_count, p.truncated
            );
            assert!(official, "{query:?} affixes={affixes} lost the official book");
        }
    }
}
