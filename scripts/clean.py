import re, unicodedata
def clean(text):
    text = unicodedata.normalize("NFKC", re.sub(r"<[^>]+>", " ", text))
    text = "".join(c for c in text if not "\u0591" <= c <= "\u05c7")
    return " ".join(text.split()).replace("״", '"').replace("׳", "'")
