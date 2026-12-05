#!/usr/bin/env python3
"""ocs-ify — консервативная стилизация прозы под древнерусский / церковнославянский вид.

Правила (намеренно простые и прозрачные; НЕ академический OCS-перевод):
  е,э -> ѣ        и -> і        ф -> ѳ
  + ъ в конце слова, если слово кончается согласным (нет ъ/ь/й/ъ/y-ascii)
НЕ трогаем:
  - ASCII (код, команды, пакетные имена, английские технические термины, пути, цифры);
  - строчки внутри `в кавычках-тройных` кодовых блоков ```...```;
  - `инлайновый код в одинарных обратных кавычках`;
  - уже-старославянские буквы.

Вход: stdin или файл. Выход: stdout или файл.
"""
import re
import sys

CONSONANTS = "бвгджзклмнпрстфхцчшщ"
END_OK = ("ъ", "ь", "й")

# только кириллица -> только кириллица
SIMPLE = {
    "е": "ѣ", "Е": "Ѣ",
    "э": "ѣ", "Э": "Ѣ",
    "и": "і", "И": "І",
    "ф": "ѳ", "Ф": "Ѳ",
}

# кириллическое слово, за которым НЕ следует ASCII-буква/цифра (чтобы не трогать «СвятOS», «GPL» и т.п.)
WORD_RE = re.compile(r"[А-Яа-яѢѣѲѳІіЁёЪъЬь]+(?![A-Za-z0-9])")

def convert_word(m: re.Match) -> str:
    w = m.group(0)
    out = "".join(SIMPLE.get(ch, ch) for ch in w)
    lower_last = out[-1].lower()
    if (
        lower_last in CONSONANTS
        and lower_last not in END_OK
        and not out.endswith(("ъ", "ь", "й"))
    ):
        out += "ъ"
    return out

def convert_text(text: str) -> str:
    return WORD_RE.sub(convert_word, text)

def convert_markdown(md: str) -> str:
    """Не трогаем код: fenced ```...``` и `inline`. Проза — конвертируем."""
    parts = re.split(r"(```.*?```|`[^`]*`)", md, flags=re.DOTALL)
    out = []
    for i, part in enumerate(parts):
        if i % 2 == 1:  # код-спан, сохраняем как есть
            out.append(part)
        else:
            out.append(convert_text(part))
    return "".join(out)

def main() -> int:
    src = sys.argv[1] if len(sys.argv) > 1 else None
    dst = sys.argv[2] if len(sys.argv) > 2 else None
    data = open(src, encoding="utf-8").read() if src else sys.stdin.read()
    result = convert_markdown(data)
    if dst:
        with open(dst, "w", encoding="utf-8") as f:
            f.write(result)
    else:
        sys.stdout.write(result)
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
