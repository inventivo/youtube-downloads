def slugify_de(text: str) -> str:
    import re
    import unicodedata

    text = unicodedata.normalize("NFC", text).lower()
    text = text.translate(str.maketrans({
        "ä": "ae", "ö": "oe", "ü": "ue", "ß": "ss",
    }))
    text = "".join(
        char for char in unicodedata.normalize("NFKD", text)
        if not unicodedata.combining(char)
    )
    slug = re.sub(r"[^a-z0-9]+", "-", text).strip("-")

    if len(slug) > 60:
        boundary = slug.rfind("-", 0, 61)
        slug = slug[:boundary] if boundary >= 0 else ""

    return slug