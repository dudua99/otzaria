package io.github.kdroidfilter.seforimlibrary.sefariasqlite

import org.junit.Test
import java.io.File

// QA harness only (never committed): runs the real tanakhTextHome over every gate-demoted row of v44.
class QaTanakhTextHomeHarnessTest {
    private fun unesc(s: String): String {
        val sb = StringBuilder(); var i = 0
        while (i < s.length) {
            val ch = s[i]
            if (ch == '\\' && i + 1 < s.length) {
                when (s[i + 1]) { 't' -> sb.append('\t'); 'n' -> sb.append('\n'); else -> sb.append(s[i + 1]) }
                i += 2
            } else { sb.append(ch); i++ }
        }
        return sb.toString()
    }

    @Test
    fun run() {
        val input = File("/tmp/w/q/cases.tsv")
        if (!input.exists()) return
        val out = File("/tmp/w/q/kotlin-out.tsv").bufferedWriter()
        input.forEachLine { line ->
            val parts = line.split('\t')
            val dep = parts[0]; val base = parts[1]
            val homes = if (parts[2].isEmpty()) emptySet() else parts[2].split('|').toSet()
            val comment = unesc(parts[3])
            val verses = HashMap<Int, String>()
            for (p in parts.drop(4)) {
                val k = p.substringBefore('=').toInt(); verses[k] = unesc(p.substringAfter('='))
            }
            val res = tanakhTextHome(base, homes, comment) { _, v -> verses[v]?.let(::verseTextWords).orEmpty() }
            out.write("$dep\t$base\t${res ?: ""}\n")
        }
        out.close()
    }
}
