package io.github.kdroidfilter.seforimlibrary.common.anchors
import co.touchlab.kermit.Logger
import java.sql.DriverManager
fun main(args: Array<String>) {
    DriverManager.getConnection("jdbc:sqlite:" + args[0]).use { conn ->
        val r = buildDibburMatchedAnchors(conn, Logger.withTag("gra"))
        println("REPORT $r written=${r.written}")
    }
}
