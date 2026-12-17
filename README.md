# 1C:Enterprise Language (BSL) for VS Code

Syntax highlighting for the 1C:Enterprise built-in language (`.bsl`) and OneScript (`.os`).

## Features

- Russian and English keywords, case-insensitive
- Procedures/functions with parameters, `Знач`/`Val`, `Экспорт`/`Export`, `Асинх`/`Ждать`
- Compilation directives and annotations (`&НаСервере`, `&Перед("...")`, …)
- Preprocessor: `#Область`/`#Region`, `#Если … Тогда`, `#Вставка`/`#Удаление`, `#Использовать`
- Multi-line strings with `|` continuation, `""` escapes, date literals `'20240101'`
- Global context functions and manager objects (`Справочники`, `Метаданные`, …)
- Comment toggling, bracket/quote auto-closing, region folding, auto-indent

## Development

Enter the devenv shell, then:

| Command | What it does |
| --- | --- |
| `ext-dev [files...]` | Opens VS Code (isolated profile) with the extension loaded from this folder |
| `npm test` / `devenv test` | Runs grammar tests in `test/*.bsl` |
| `ext-package` | Builds a `.vsix` |

After editing the grammar, run **Developer: Reload Window** in the dev VS Code
instance to pick up changes. **Developer: Inspect Editor Tokens and Scopes**
shows the scopes under the cursor.

### Grammar tests

Tests use [vscode-tmgrammar-test](https://github.com/PanAeon/vscode-tmgrammar-test):
a `// ^^^ scope` line asserts the scopes of the characters above the carets on
the previous source line (`// <--` anchors at column 0). Use spaces, not tabs,
in test files—each tab counts as one column.

## Layout

- `syntaxes/bsl.tmLanguage.json` — TextMate grammar
- `language-configuration.json` — comments, brackets, folding, indentation
- `test/` — grammar tests
- `examples/` — sample code for manual checking
