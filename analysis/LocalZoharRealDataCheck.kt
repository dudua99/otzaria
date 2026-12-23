package io.github.kdroidfilter.seforimlibrary.sefariasqlite

import app.cash.sqldelight.driver.jdbc.sqlite.JdbcSqliteDriver
import co.touchlab.kermit.Logger
import io.github.kdroidfilter.seforimlibrary.common.ids.IdAllocatorBindings
import io.github.kdroidfilter.seforimlibrary.common.ids.InMemoryIdAllocator
import io.github.kdroidfilter.seforimlibrary.core.models.Book
import io.github.kdroidfilter.seforimlibrary.core.models.Category
import io.github.kdroidfilter.seforimlibrary.core.models.Line
import io.github.kdroidfilter.seforimlibrary.dao.repository.SeforimRepository
import io.github.kdroidfilter.seforimlibrary.db.SeforimDb
import kotlinx.coroutines.runBlocking
import kotlinx.serialization.json.Json
import java.nio.file.Files
import java.nio.file.Paths
import java.util.concurrent.ConcurrentHashMap
import kotlin.test.Test

class LocalZoharRealDataCheck {
    @Test
    fun dump() = runBlocking {
        val root = Paths.get(System.getenv("ZOHAR_DIR") ?: return@runBlocking)
        val logger = Logger.withTag("zohar")
        val reader = SefariaBookPayloadReader(Json { ignoreUnknownKeys = true; coerceInputValues = true }, logger)
        val payload = reader.readBooksInParallel(root.resolve("json"), root.resolve("schemas"), reader.buildSchemaLookup(root.resolve("schemas")))
            .single { it.enTitle == "Zohar" }
        val driver = JdbcSqliteDriver(url = "jdbc:sqlite::memory:")
        SeforimDb.Schema.create(driver)
        val repo = SeforimRepository(":memory:", driver)
        val sourceId = repo.insertSource("Sefaria")
        val catId = repo.insertCategory(Category(0, null, "זהר", level = 0, order = 1))
        repo.insertBook(Book(id = 1, categoryId = catId, sourceId = sourceId, title = payload.heTitle, heRef = payload.heTitle,
            authors = emptyList(), pubPlaces = emptyList(), pubDates = emptyList(), heShortDesc = null, notesContent = null,
            order = 1f, topics = emptyList(), isBaseBook = true, totalLines = payload.lines.size, hasAltStructures = false,
            hasTeamim = false, hasNekudot = false))
        val lineKeyToId = ConcurrentHashMap<Pair<String, Int>, Long>()
        repo.insertLinesBatch(payload.lines.mapIndexed { idx, content ->
            lineKeyToId[payload.enTitle!! to idx] = idx + 1L
            Line(id = idx + 1L, bookId = 1, lineIndex = idx, content = content, heRef = payload.refEntries.getOrNull(idx)?.heRef)
        })
        val bindings = IdAllocatorBindings(InMemoryIdAllocator.load(path = null), repo)
        SefariaAltTocBuilder(repo, bindings).buildAltTocStructuresForBook(payload = payload, bookId = 1,
            bookPath = payload.enTitle!!, lineKeyToId = lineKeyToId, totalLines = payload.lines.size)
        val out = StringBuilder()
        for (s in repo.getAltTocStructuresForBook(1)) {
            if (s.key != "Daf") continue
            val entries = repo.getAltTocEntriesForStructure(s.id)
            val byId = entries.associateBy { it.id }
            for (e in entries) {
                val path = generateSequence(e) { it.parentId?.let(byId::get) }.map { it.text }.toList().reversed().joinToString("/")
                out.append(path).append('\t').append(e.lineId).append('\n')
            }
        }
        Files.writeString(Paths.get(System.getenv("ZOHAR_OUT")!!), out.toString())
    }
}
