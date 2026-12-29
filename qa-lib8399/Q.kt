package io.github.kdroidfilter.seforimlibrary.common.anchors
import io.github.kdroidfilter.seforimlibrary.common.dh.DhExtractor
import java.sql.DriverManager
// Biur Halacha and all perSeif dibburim: does withoutSeifLabel change any? args: db, commentary-title-like
fun qmain(args: Array<String>) {}
object Q { @JvmStatic fun main(args: Array<String>) {
    DriverManager.getConnection("jdbc:sqlite:" + args[0]).use { conn ->
        var total = 0; var changed = 0
        conn.prepareStatement("SELECT l.heRef, l.content FROM line l JOIN book b ON b.id = l.bookId WHERE b.id = ?").use { ps ->
            ps.setLong(1, args[1].toLong())
            ps.executeQuery().use { rs -> while (rs.next()) {
                val ref = rs.getString(1) ?: continue
                val label = commentLabel(ref, true) as? CommentLabel.Letter ?: continue
                val dh = DhExtractor.extract(rs.getString(2) ?: "", DhExtractor.Format.BOLD) ?: continue
                total++
                val out = withoutSeifLabel(dh.display, label.chapter)
                if (out != dh.display) { changed++; if (args.size > 2) println("CHG ${label.chapter} | ${dh.display} -> $out") }
            } }
        }
        println("Q total=$total changed=$changed")
    }
} }
