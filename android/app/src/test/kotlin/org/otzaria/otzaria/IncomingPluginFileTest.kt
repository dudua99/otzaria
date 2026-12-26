package org.otzaria.otzaria

import java.io.ByteArrayInputStream
import java.io.File
import java.net.URLDecoder
import java.nio.file.Files
import org.junit.Assert.*
import org.junit.Test

class IncomingPluginFileTest {
    private val day = 24L * 60 * 60 * 1000

    @Test
    fun acceptsOnlyPluginFileNames() {
        assertEquals("תוסף שלי.otzplugin", IncomingPluginFile.fileName("תוסף שלי.otzplugin"))
        assertEquals("a.OTZPLUGIN", IncomingPluginFile.fileName(" a.OTZPLUGIN "))
        assertEquals("x.otzplugin", IncomingPluginFile.fileName("../../x.otzplugin"))
        assertEquals("x.otzplugin", IncomingPluginFile.fileName("..\\x.otzplugin"))
        assertNull(IncomingPluginFile.fileName(null))
        assertNull(IncomingPluginFile.fileName("photo.jpg"))
        assertNull(IncomingPluginFile.fileName(".otzplugin"))
        assertNull(IncomingPluginFile.fileName("a\n.otzplugin"))
        assertNull(IncomingPluginFile.fileName("dir/"))
    }

    @Test
    fun copiesEachOpenToItsOwnFolderAndDropsOldOnes() {
        val cache = Files.createTempDirectory("cache").toFile()
        val now = 10 * day
        val old = File(cache, "opened_plugins/old").apply { mkdirs() }
        old.setLastModified(now - 2 * day)

        val first = IncomingPluginFile.copy(ByteArrayInputStream(byteArrayOf(1, 2)), cache, "a.otzplugin", now)
        val second = IncomingPluginFile.copy(ByteArrayInputStream(byteArrayOf(3)), cache, "a.otzplugin", now)

        assertNotEquals(first.parentFile, second.parentFile)
        assertArrayEquals(byteArrayOf(1, 2), first.readBytes())
        assertArrayEquals(byteArrayOf(3), second.readBytes())
        assertEquals("a.otzplugin", second.name)
        assertFalse(old.exists())
        cache.deleteRecursively()
    }

    @Test
    fun buildsInstallLocalUriWithTheExactPath() {
        val path = "/data/user/0/org.otzaria/cache/opened_plugins/1/תוסף שלי (2)&x=1.otzplugin"
        val uri = IncomingPluginFile.installUri(path)
        val prefix = "otzaria://plugin/install-local?path="
        assertTrue(uri.startsWith(prefix))
        assertFalse(uri.substring(prefix.length).contains('&'))
        assertEquals(path, URLDecoder.decode(uri.substring(prefix.length), "UTF-8"))
    }
}
