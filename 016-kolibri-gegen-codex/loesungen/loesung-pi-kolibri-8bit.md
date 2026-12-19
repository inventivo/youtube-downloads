

```python
import unicodedata
import re

def slugify_de(text: str) -> str:
    text = (text.replace('Ä', 'ae').replace('Ö', 'oe').replace('Ü', 'ue')
                .replace('ä', 'ae').replace('ö', 'oe').replace('ü', 'ue')
                .replace('ß', 'ss'))
    text = unicodedata.normalize('NFKD', text)
    text = ''.join(c for c in text if not unicodedata.combining(c))
    text = text.lower()
    text = re.sub(r'[^a-z0-9]+', '-', text)
    text = text.strip('-')
    if len(text) > 60:
        cut = text[:60].rfind('-')
        if cut > 0:
            text = text[:cut]
        else:
            text = text[:60]
    return text
```
