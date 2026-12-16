package io.github.kdroidfilter.seforimlibrary.sefariasqlite

import java.io.File
import java.sql.DriverManager
import kotlin.test.Test

class V43Probe7317Test {
    @Test
    fun probe() {
        val db = System.getenv("V43_DB") ?: return
        val out = File(System.getenv("V43_OUT")!!)
        DriverManager.getConnection("jdbc:sqlite:file:$db?mode=ro").use { conn ->
            val snaps = readLinkedSeifimCandidateSnapshots(conn)
            out.printWriter().use { w ->
                for (s in snaps) {
                    w.println("BOOK\t${s.bookId}\t${s.title}\theadings=${s.headings.size}\tmarkers=${s.markers.size}")
                    for (m in s.markers) w.println("M\t${s.bookId}\t${m.lineIndex}\t${m.label}")
                    for (h in s.headings) w.println("H\t${s.bookId}\t${h.lineIndex}\t${h.text}")
                }
            }
        }
    }
}
