set -e
H="/work/בית"
rm -rf "$H"; mkdir -p "$H/.local/share/otzaria/books" "$H/ספרים אישיים/תיקיית משנה" "$H/קבצים לייבוא"
R="$H/.local/share/otzaria"
cp /work/seforim.db "$R/books/seforim.db"
touch "$R/library_loaded.marker"
mkdir -p "$R/semantic-import"; cp -al /work/sem/meivin-qa491-onnx "$R/semantic-import/"; cp -al /work/sem/vectors "$R/semantic-import/"
P="$H/ספרים אישיים"
printf '<h1>ספר אישי ראשון</h1>\n<h2>פרק א</h2>\nשורה ראשונה של הספר האישי.\nשורה שנייה עם מילים: שלום עולם.\n<h2>פרק ב</h2>\nשורה שלישית.\nשורה רביעית.\n' > "$P/ספר אישי ראשון.txt"
printf '<h1>ספר בתת תיקייה</h1>\nשורה א.\nשורה ב.\nשורה ג.\n' > "$P/תיקיית משנה/ספר בתת תיקייה.txt"
cp /work/fixtures/test.pdf "$P/קובץ פדף בדיקה.pdf"
printf '<h1>ספר מיובא</h1>\nשורה מיובאת אחת.\nשורה מיובאת שתיים.\n' > "$H/קבצים לייבוא/ספר מיובא.txt"
find "$H" -maxdepth 3 | grep -v semantic
