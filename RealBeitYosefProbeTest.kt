package io.github.kdroidfilter.seforimlibrary.sefariasqlite

import app.cash.sqldelight.driver.jdbc.sqlite.JdbcSqliteDriver
import co.touchlab.kermit.Logger
import io.github.kdroidfilter.seforimlibrary.common.ids.InMemoryIdAllocator
import io.github.kdroidfilter.seforimlibrary.core.models.Book
import io.github.kdroidfilter.seforimlibrary.core.models.Category
import io.github.kdroidfilter.seforimlibrary.core.models.Line
import io.github.kdroidfilter.seforimlibrary.dao.repository.SeforimRepository
import io.github.kdroidfilter.seforimlibrary.db.SeforimDb
import kotlinx.coroutines.runBlocking
import kotlinx.serialization.json.Json
import java.io.File
import java.nio.file.Paths
import kotlin.test.Test

// Local-only probe (never committed): real Sefaria export files of Beit Yosef.
class RealBeitYosefProbeTest {
    @Test
    fun probe() = runBlocking {
        val root = Paths.get(System.getenv("BY_ROOT") ?: return@runBlocking)
        val out = File(System.getenv("BY_OUT")!!)
        val json = Json { ignoreUnknownKeys = true; coerceInputValues = true }
        val logger = Logger.withTag("probe")
        val reader = SefariaBookPayloadReader(json, logger)
        val payload = reader.readBooksInParallel(root.resolve("json"), root.resolve("schemas"), reader.buildSchemaLookup(root.resolve("schemas"))).single()
        val stray = Regex("""(?<=[\[(])%(?=[א-ת])""")
        val sb = StringBuilder()
        sb.appendLine("book=${payload.enTitle} lines=${payload.lines.size} versionsMeta=${payload.versionsMeta.map { it.title }}")
        sb.appendLine("base lines with stray %: ${payload.lines.count { stray.containsMatchIn(it) }} total %: ${payload.lines.sumOf { stray.findAll(it).count() }}")
        val driver = JdbcSqliteDriver(url = "jdbc:sqlite::memory:")
        SeforimDb.Schema.create(driver)
        val repo = SeforimRepository(":memory:", driver)
        val sourceId = repo.insertSource("Sefaria")
        val catId = repo.insertCategory(Category(0, null, "הלכה", level = 0, order = 1))
        val bookPath = buildBookPath(payload.categoriesHe, payload.heTitle)
        repo.insertBook(Book(id = 1L, categoryId = catId, sourceId = sourceId, title = payload.heTitle, heRef = payload.heTitle,
            authors = emptyList(), pubPlaces = emptyList(), pubDates = emptyList(), heShortDesc = null, notesContent = null,
            order = 1f, topics = emptyList(), isBaseBook = false, totalLines = payload.lines.size,
            hasAltStructures = false, hasTeamim = false, hasNekudot = false))
        val keys = mutableMapOf<Pair<String, Int>, Long>()
        repo.insertLinesBatch(payload.lines.mapIndexed { i, c -> keys[bookPath to i] = 1_000_000L + i
            Line(id = 1_000_000L + i, bookId = 1L, lineIndex = i, content = c, heRef = null) })
        SefariaVersionsImporter(repo, InMemoryIdAllocator.load(path = null), json, reader, logger)
            .import(listOf(SefariaVersionsImporter.BookInput(payload, bookId = 1L, bookPath = bookPath)), keys)
        data class R(val v: String, val id: Long, val c: String?)
        val rows = mutableListOf<R>()
        driver.getConnection().createStatement().use { st ->
            st.executeQuery("SELECT bv.versionTitle, vl.lineId, vl.content FROM version_line vl JOIN book_version bv ON bv.id = vl.versionId").use { rs ->
                while (rs.next()) rows += R(rs.getString(1), rs.getLong(2), rs.getString(3))
            }
        }
        repo.close()
        for ((v, rs) in rows.groupBy { it.v }.toSortedMap()) {
            val differ = rs.filter { it.c != payload.lines[(it.id - 1_000_000L).toInt()] }
            val pct = rs.filter { it.c != null && stray.containsMatchIn(it.c) }
            val pctDiffer = differ.filter { it.c != null && stray.containsMatchIn(it.c) }
            sb.appendLine("version '$v': rows=${rs.size} differFromBase=${differ.size} withStray%=${pct.size} (%=${pct.sumOf { stray.findAll(it.c!!).count() }}) differAndStray%=${pctDiffer.size}")
        }
        out.writeText(sb.toString())
    }
}
