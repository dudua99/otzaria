package io.github.kdroidfilter.seforimlibrary.common.anchors
import co.touchlab.kermit.Logger
import io.github.kdroidfilter.seforimlibrary.common.countVisibleChars
import java.nio.file.Files
import java.nio.file.Paths
import java.nio.file.StandardCopyOption
import java.sql.DriverManager
fun chk(e: Any?, a: Any?) { if (e != a) error("expected $e got $a") else println("ok: $a") }
fun main() {
    chk("וחוץ מניגוב כו'", withoutSeifLabel("ס\"ג וחוץ מניגוב כו'", "קעג, ג"))
    chk("מצא ארנקי", withoutSeifLabel("סי\"ג מצא ארנקי", "רסו, יג"))
    chk("יתגבר כו' לעבודת כו'", withoutSeifLabel("סעי' א יתגבר כו' לעבודת כו'", "א, א"))
    chk("טוב כו'", withoutSeifLabel("ה טוב כו'", "א, ה"))
    chk("ס\"ח ינענע כו'", withoutSeifLabel("ס\"ח ינענע כו'", "תרנא, יא"))
    chk("סדר כו'", withoutSeifLabel("סדר כו'", "תרכא, ה"))
    chk("כארי לעמוד", withoutSeifLabel("כארי לעמוד", "א, א"))
    val p = Paths.get("/tmp/w/t2.db"); Files.copy(Paths.get("/tmp/w/tpl.db"), p, StandardCopyOption.REPLACE_EXISTING)
    val seif = "(א) יתגבר כארי לעמוד בבוקר לעבודת בוראו שיהא הוא מעורר השחר"
    val gra = "ביאור הגר\"א על שולחן ערוך אורח חיים"
    val comments = listOf("$gra, א, א, א" to "<b>סעי' א יתגבר כו' לעבודת כו'. </b>כמ\"ש בפרק ה' דאבות",
        "$gra, א, א, ב" to "<b>כארי לעמוד. </b>מ\"ר פ' בלק", "$gra, א, א, ג" to "<b>שיהא כו'. </b>ירושלמי פ\"ק דברכות")
    DriverManager.getConnection("jdbc:sqlite:/tmp/w/t2.db").use { conn ->
        conn.createStatement().use { st ->
            st.execute("INSERT INTO source(id, name) VALUES (1, 'Sefaria')")
            st.execute("INSERT INTO category(id, title, level) VALUES (1, 'cat', 0)")
            st.execute("INSERT INTO book(id, categoryId, sourceId, title) VALUES (1, 1, 1, 'שולחן ערוך, אורח חיים')")
            st.execute("INSERT INTO book(id, categoryId, sourceId, title) VALUES (2, 1, 1, '${gra.replace("'", "''")}')")
            st.execute("INSERT INTO connection_type(id, name) VALUES (1, 'COMMENTARY')")
            st.execute("INSERT INTO line(id, bookId, lineIndex, content) VALUES (10, 1, 0, '$seif')")
        }
        conn.prepareStatement("INSERT INTO line(id, bookId, lineIndex, heRef, content) VALUES (?, 2, ?, ?, ?)").use { ps ->
            comments.forEachIndexed { i, (r, c) -> ps.setLong(1, 100L + i); ps.setInt(2, i); ps.setString(3, r); ps.setString(4, c); ps.executeUpdate() }
        }
        for (i in 0..2) conn.createStatement().use { it.execute("INSERT INTO link(id, sourceBookId, targetBookId, sourceLineId, targetLineId, targetLineIndex, targetBookOrderIndex, connectionTypeId) VALUES (${i + 1}, 1, 2, 10, ${100 + i}, $i, 0, 1)") }
        val r = buildDibburMatchedAnchors(conn, Logger.withTag("t")); chk(3, r.written)
        val rows = conn.createStatement().use { st -> st.executeQuery("SELECT linkId, charStart, charEnd, label FROM link_anchor ORDER BY linkId").use { rs -> buildList { while (rs.next()) add(listOf(rs.getInt(1), rs.getInt(2), rs.getObject(3), rs.getString(4))) } } }
        fun after(w: String) = countVisibleChars(seif, seif.indexOf(w) + w.length)
        chk(listOf(listOf(1, after("יתגבר"), null, "א"), listOf(2, after("לעמוד"), null, "ב"), listOf(3, after("שיהא"), null, "ג")), rows)
        chk(0, buildDibburMatchedAnchors(conn, Logger.withTag("t")).written)
    }
}
