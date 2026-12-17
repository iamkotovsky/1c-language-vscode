# 1C:Enterprise (BSL) syntax highlighting

A lightweight VS Code extension that highlights the 1C:Enterprise built-in
language (`.bsl`) and OneScript (`.os`). It contains only a grammar and a
language configuration: no language server, no runtime code.

Highlights Russian and English keywords, directives (`&НаСервере`),
preprocessor (`#Область`, `#Если`), multi-line strings, dates, and global
functions. Also provides comment toggling, region folding, and auto-indent.

## Install

```sh
npx @vscode/vsce package   # or `ext-package` in the devenv shell
code --install-extension 1c-language-*.vsix
```

> Don't install it alongside another 1C extension that uses the `bsl`
> language id: they will conflict.

## Development

In the devenv shell:

- `ext-dev` opens VS Code with the extension loaded from this folder
- `npm test` runs the grammar tests in `test/`
- `ext-package` builds the `.vsix`

## License

[MIT](LICENSE)
