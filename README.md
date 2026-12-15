# Справочник по эсперанто

Русскоязычный справочник по грамматике и живой речи эсперанто. Из `reference.md` собираются PDF, EPUB и статический сайт с оглавлением, поиском и версией для чтения на одной странице.

Читайте [справочник онлайн](https://esperanto.f-y.name/) или скачайте PDF и EPUB в [последнем выпуске](https://github.com/Forever-Young/esperanto-reference/releases/latest).

## Как собрать

Нужны Git, Pandoc, Python 3.10+, Node.js с npx и системные библиотеки Pango. На macOS Pandoc, Python, Node.js и Pango можно установить через Homebrew. Для локальной сборки выполните:

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
./build-pdf.sh
./build-epub.sh
python3 scripts/check-epub.py "Esperanto reference.epub"
./build-site.sh
python3 -m http.server --directory site 8000
```

Откройте `http://localhost:8000/`. Для скачивания книг с сайта сначала соберите обе книги. Сайт доступен без поиска, если Pagefind пропущен.

## Структура справочника

1. Произношение и письмо
2. Части речи и формы слов
3. Построение фраз
4. Словообразование
5. Числа, время, даты
6. Живая речь

Все главы хранятся в одном файле [reference.md](reference.md). Идентификаторы глав используются в ссылках сайта и книг.

До первого коммита сборки показывают версию `0.0.0-draft`. После коммита версия имеет вид `x.y.z-shorthash`. Числовую часть задаёт ближайший тег `vX.Y.Z`, а короткий хеш указывает на собираемый коммит. До первого тега числовая часть равна `0.0.0`.

## Схемы родства

Исходники Graphviz и готовые SVG лежат в `assets/`. После правки файлов DOT выполните `./scripts/build-diagrams.sh` и сохраните обе версии схем. Для обычной сборки Graphviz не нужен. Фильтр `inline-svg.lua` встраивает схемы в PDF, EPUB и страницы сайта. Для широкой схемы класс `.diagram-wide` задаёт альбомную страницу в PDF.
