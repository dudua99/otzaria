package io.github.kdroidfilter.seforimlibrary.common.anchors

import co.touchlab.kermit.Logger
import org.junit.Test
import java.io.File
import java.nio.file.Files
import java.nio.file.StandardCopyOption
import java.sql.DriverManager

/** Local-only harness (never committed): runs the real anchor step on a copy of HARNESS_DB. */
class HarnessDump {
    @Test
    fun dump() {
        val db = System.getenv("HARNESS_DB") ?: return
        val out = File(System.getenv("HARNESS_OUT"))
        val copy = Files.createTempFile("harness", ".db")
        Files.copy(File(db).toPath(), copy, StandardCopyOption.REPLACE_EXISTING)
        DriverManager.getConnection("jdbc:sqlite:$copy").use { conn ->
            val report = buildDibburMatchedAnchors(conn, Logger.withTag("harness"))
            out.parentFile.mkdirs()
            out.printWriter().use { w ->
                w.println("#report\t$report")
                conn.createStatement().use { st ->
                    st.executeQuery(
                        "SELECT a.linkId, l.sourceLineId, a.charStart, a.label FROM link_anchor a JOIN link l ON l.id = a.linkId WHERE a.side = 0 ORDER BY a.linkId",
                    ).use { rs -> while (rs.next()) w.println("${rs.getLong(1)}\t${rs.getLong(2)}\t${rs.getInt(3)}\t${rs.getString(4)}") }
                }
            }
        }
        Files.deleteIfExists(copy)
    }
}
