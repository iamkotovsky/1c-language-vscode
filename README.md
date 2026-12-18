# 1C:Enterprise (BSL) Syntax Highlighting

Lightweight syntax highlighting for the 1C:Enterprise built-in language
(`.bsl`) and OneScript (`.os`).

The extension contains only a grammar and a language configuration: no
language server, no Java, no background processes. It loads instantly and
stays out of your way.

## Features

- **Russian and English keywords**, case-insensitive: `Если`/`If`,
  `Процедура`/`Procedure`, `Попытка`/`Try`, …
- **Procedures and functions**: names, parameters, `Знач`, `Экспорт`,
  `Асинх`/`Ждать`
- **Compilation directives and annotations**: `&НаСервере`, `&НаКлиенте`,
  `&Перед("…")`, `&ИзменениеИКонтроль("…")`
- **Preprocessor**: `#Область`, `#Если … Тогда`, `#Вставка`, `#Удаление`,
  `#Использовать`
- **Multi-line strings** with `|` continuation lines, `""` escapes and
  comments between lines
- **Literals**: numbers, dates (`'20240101'`), `Истина`, `Ложь`,
  `Неопределено`, `NULL`
- **Global context**: built-in functions (`СтрШаблон`, `ЗначениеЗаполнено`, …)
  and managers (`Справочники`, `Документы`, `Метаданные`, …)
- **Editing support**: comment toggling, bracket and quote auto-closing,
  `#Область` folding, auto-indent, and `|` continuation on Enter inside
  multi-line strings

## Compatibility

This extension registers the `bsl` language id. Don't enable it together
with another 1C extension that uses the same id: they will conflict.

## License

[MIT](LICENSE)
