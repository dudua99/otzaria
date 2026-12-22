//! 7783b: add N synthetic personal books (InIndex) to an index copy. Deterministic.
use search_engine::api::search_engine::{SearchEngine, TextStorage};

struct Rng(u64);
impl Rng { fn next(&mut self) -> u64 { self.0 ^= self.0 << 13; self.0 ^= self.0 >> 7; self.0 ^= self.0 << 17; self.0 }
  fn f(&mut self) -> f64 { (self.next() >> 11) as f64 / (1u64 << 53) as f64 } }

fn main() {
    let index = std::env::args().nth(1).expect("index dir");
    let books: usize = std::env::args().nth(2).map(|s| s.parse().unwrap()).unwrap_or(3400);
    let lines: usize = std::env::args().nth(3).map(|s| s.parse().unwrap()).unwrap_or(400);
    let letters: Vec<char> = "אבגדהוזחטיכלמנסעפצקרשת".chars().collect();
    let mut r = Rng(0x7783_7783_1234_5678);
    let vocab: Vec<String> = (0..6000).map(|_| { let n = 2 + (r.next() % 5) as usize; (0..n).map(|_| letters[(r.next() % 22) as usize]).collect() }).collect();
    let mut e = SearchEngine::new(&index);
    let t = std::time::Instant::now();
    for b in 0..books {
        let mut text = String::new();
        for l in 0..lines {
            if l % 50 == 0 { text.push_str(&format!("<h2>פרק {}</h2>\n", l / 50 + 1)); continue; }
            let words = 8 + (r.next() % 14) as usize;
            let mut ws: Vec<String> = Vec::new();
            for _ in 0..words {
                let x = r.f();
                if x < 0.010 { ws.push("אמר".into()); if r.f() < 0.3 { ws.push("רבי".into()); } }
                else if x < 0.0105 { ws.push("ירושלים".into()); }
                else if x < 0.0107 { ws.push("קל".into()); ws.push("וחומר".into()); }
                else if x < 0.0108 { ws.push("משה".into()); ws.push("רבנו".into()); }
                else { let z = ((vocab.len() as f64).powf(r.f()) as usize).min(vocab.len() - 1); ws.push(vocab[z].clone()); }
            }
            text.push_str(&ws.join(" ")); text.push('\n');
        }
        e.add_text_book(format!("ספר אישי {b}"), format!("/ספרים אישיים/סינתטי {}/ספר אישי {b}", b % 40), format!("/personal/synthetic/book{b}.txt"), text, None, TextStorage::InIndex, None, None).unwrap();
        if b % 500 == 499 { e.commit().unwrap(); eprintln!("{} books {:.0}s", b + 1, t.elapsed().as_secs_f64()); }
    }
    e.commit().unwrap();
    eprintln!("done {books} books x {lines} lines in {:.0}s", t.elapsed().as_secs_f64());
}
