

```python
import unicodedata
import re

def slugify_de(text: str) -> str:
    text = text.lower()
    text = text.replace('ä', 'ae').replace('ö', 'oe').replace('ü', 'ue').replace('ß', 'ss')
    text = unicodedata.normalize('NFKD', text)
    text = ''.join(c for c in text if not unicodedata.combining(c))
    text = re.sub(r'[^a-z0-9]+', '-', text)
    text = text.strip('-')
    if len(text) > 60:
        text = text[:60]
        if text.endswith('-'):
            last_hyphen = text.rfind('-')
            if last_hyphen != -1:
                text = text[:last_hyphen]
            else:
                text = text[:-1]
    return text
```
