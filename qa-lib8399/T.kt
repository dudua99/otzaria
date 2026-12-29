package io.github.kdroidfilter.seforimlibrary.common.anchors
object T { @JvmStatic fun main(a: Array<String>) {
    val cases = listOf(
        Triple("ס\"ג וחוץ מניגוב כו'", "קעג, ג", "וחוץ מניגוב כו'"),
        Triple("סי\"ג מצא ארנקי", "רסו, יג", "מצא ארנקי"),
        Triple("סעי' א יתגבר כו' לעבודת כו'", "א, א", "יתגבר כו' לעבודת כו'"),
        Triple("ה טוב כו'", "א, ה", "טוב כו'"),
        Triple("ס\"ח ינענע כו'", "תרנא, יא", "ס\"ח ינענע כו'"),
        Triple("סדר כו'", "תרכא, ה", "סדר כו'"),
        Triple("כארי לעמוד", "א, א", "כארי לעמוד"),
        // own
        Triple("סט\"ז ארבעים כו'", "קנט, טז", "ארבעים כו'"),
        Triple("סי\"ה לשאול", "שז, טו", "לשאול"),
        Triple("ס\"ת כו'", "רפב, ת", "ס\"ת כו'"),
        Triple("סמ\"ג כו'", "קכח, מג", "סמ\"ג כו'"),
        Triple("סי' תו ס\"א כיון", "תה, י", "סי' תו ס\"א כיון"),
        Triple("סעיף יב ואם", "רנג, יב", "ואם"),
    )
    for ((dh, ch, exp) in cases) { val got = withoutSeifLabel(dh, ch); println((if (got == exp) "ok  " else "DIFF") + " [$dh] @$ch -> [$got]") }
} }
