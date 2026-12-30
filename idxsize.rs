// Measurement for Otzaria #8533: index the PDF-page corpus with the app's path (add_pdf_book_bytes).
use search_engine::api::search_engine::SearchEngine;
use std::io::BufRead;
fn main() -> anyhow::Result<()> {
    let a: Vec<String> = std::env::args().collect();
    let (corpus, dir, every): (&str, &str, usize) = (&a[1], &a[2], a[3].parse()?);
    let mut e = SearchEngine::new(dir);
    let mut n = 0;
    for line in std::io::BufReader::new(std::fs::File::open(corpus)?).lines() {
        let v: serde_json::Value = serde_json::from_str(&line?)?;
        let title = v["title"].as_str().unwrap().to_string();
        let mut bytes = Vec::new(); let mut ends = Vec::new(); let mut idx = Vec::new();
        for (i, p) in v["pages"].as_array().unwrap().iter().enumerate() {
            bytes.extend_from_slice(format!("{title}, עמוד {}", i + 1).as_bytes()); ends.push(bytes.len() as u32);
            bytes.extend_from_slice(p.as_str().unwrap().as_bytes()); ends.push(bytes.len() as u32);
            idx.push(i as u32);
        }
        e.add_pdf_book_bytes(title, "/ספרים אישיים".into(), v["path"].as_str().unwrap().into(), bytes, ends, idx, None)?;
        n += 1;
        if n % every == 0 { e.commit()?; println!("commit after {n} books"); }
    }
    e.commit()?;
    println!("STAGE committed");
    if std::env::var("NO_OPT").is_err() { e.optimize()?; println!("STAGE optimized"); }
    Ok(())
}
