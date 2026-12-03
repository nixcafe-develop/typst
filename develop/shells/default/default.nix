{
  inputs,
  pkgs,
  system,
  ...
}:
let
  gitHooks = inputs.self.checks.${system}.git-hooks;
in
pkgs.mkShell {
  packages = with pkgs; [
    typst
    tinymist
    typstyle
    nixfmt
    deadnix
    statix
  ];

  shellHook = ''
    ${gitHooks.shellHook}
    echo "typst version: $(typst --version)"
  '';

  buildInputs = gitHooks.enabledPackages;
}
