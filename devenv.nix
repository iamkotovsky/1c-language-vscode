{ pkgs, ... }:

{
  packages = [
    pkgs.vscode # editor + extension host for testing
    pkgs.vsce   # package/publish the extension (.vsix)
  ];

  languages.javascript = {
    enable = true;
    npm = {
      enable = true;
      install.enable = true; # keep node_modules in sync on shell entry
    };
  };

  scripts = {
    # Launch VS Code with this extension loaded from the working tree
    # (equivalent to F5 "Run Extension"), using an isolated profile.
    ext-dev.exec = ''
      code \
        --user-data-dir "$DEVENV_STATE/vscode/user-data" \
        --extensions-dir "$DEVENV_STATE/vscode/extensions" \
        --extensionDevelopmentPath "$DEVENV_ROOT" \
        "''${@:-$DEVENV_ROOT/examples/sample.bsl}"
    '';

    # Build a .vsix package
    ext-package.exec = ''
      cd "$DEVENV_ROOT" && vsce package "$@"
    '';
  };

  enterShell = ''
    echo "1C VS Code extension dev shell"
    echo "  ext-dev [files...]  - run VS Code with the extension loaded (default: examples/sample.bsl)"
    echo "  npm test            - run grammar snapshot tests (test/*.bsl)"
    echo "  ext-package         - build .vsix"
  '';

  enterTest = ''
    npm test
  '';
}
