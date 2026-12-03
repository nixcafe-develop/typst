# Typst template

Nix flake template for Typst documents, built on [purr](https://flakehub.com/f/nixcafe/purr) and [git-hooks.nix](https://flakehub.com/f/cachix/git-hooks.nix). Part of [develop-templates](https://github.com/nixcafe/develop-templates).

## Setup

Initialize in the current directory:

```bash
nix flake init -t "github:nixcafe/develop-templates#typst" --refresh
```

Or register the template flake once under `beans`:

```bash
nix registry add beans "github:nixcafe/develop-templates"
nix flake init -t beans#typst
```

If you use [cattery-modules](https://github.com/nixcafe/cattery-modules), `beans` is already registered.

To create a new GitHub repository directly:

```bash
gh repo create my-typst-project --template nixcafe-develop/typst --clone
```

Enter the shell:

```bash
direnv allow
# or
nix develop
```

No `flake.lock` is shipped. The first Nix command generates one.

## Build

```bash
typst compile main.typ
```

Watch and rebuild on file changes:

```bash
typst watch main.typ
```

Both write `main.pdf`, which is ignored in `.gitignore`.

## Tools

| Tool | Role |
|------|------|
| `typst` | Typst compiler |
| `tinymist` | Typst LSP server and preview |
| `typstyle` | Typst formatter |
| `nixfmt` | Formats Nix files (`nix fmt`) |
| `deadnix` | Finds unused Nix bindings |
| `statix` | Lints Nix files |

Pre-commit hooks for `nixfmt`, `deadnix`, `statix`, and `typstyle` live in `develop/checks/git-hooks/default.nix` and install when you enter the shell.

## Layout

```text
.
├── .envrc
├── .gitignore
├── flake.nix
├── main.typ
├── statix.toml
└── develop/
    ├── checks/
    │   └── git-hooks/
    │       └── default.nix
    └── shells/
        └── default/
            └── default.nix
```

## Customization

### Shell packages

Edit `develop/shells/default/default.nix`:

```nix
packages = with pkgs; [
  typst
  tinymist
  typstyle
  nixfmt
  deadnix
  statix
];
```

Reload with `direnv allow` or `nix develop`.

### Pre-commit hooks

Edit `develop/checks/git-hooks/default.nix`:

```nix
{ inputs, system, ... }:
inputs.git-hooks.lib.${system}.run {
  src = ../../..;

  hooks = {
    nixfmt.enable = true;
    deadnix.enable = true;
    statix.enable = true;
    typstyle.enable = true;
  };
}
```

## Commands

```bash
nix develop             # open dev shell
typst compile main.typ  # build main.pdf
typst watch main.typ    # rebuild on save
typstyle -i main.typ    # format Typst files
nix fmt                 # format Nix files
nix flake check         # run git-hooks check
```
