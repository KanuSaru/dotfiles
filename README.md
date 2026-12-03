# dotfiles — Kanu

My Steam Deck (KDE Plasma) setup: terminal, prompt, editor and desktop colors, all in one palette.

| | |
|---|---|
| **Terminal** | Konsole, *Kanu* color scheme, 65% opacity + blur |
| **Prompt** | Starship — bone path, blue git branch and container tag, `›` prompt |
| **Banner** | fastfetch with a retro ASCII moon (`.config/fastfetch/moons/` has 4 other versions) |
| **Editor** | Neovim + lazy.nvim — LSP, completion, Treesitter, format on save, Kanu colorscheme |
| **Desktop** | *Kanu* KDE color scheme, *Kanu-Round* window frames, matching GTK 3/4 + libadwaita colors |
| **Font** | NotoMono Nerd Font Mono (terminal), VT323 included |

## Palette

| name | hex | used for |
|---|---|---|
| ground | `#0d0d0c` | deepest background |
| panel | `#131312` | main background |
| raise | `#1c1b19` | popups, buttons |
| rule | `#2b2a26` | borders |
| ash | `#918c81` | secondary text, comments |
| bone | `#e7e2d6` | main text |
| blue | `#7390ff` | accent |
| red / yellow / green | `#d9776b` / `#d6b878` / `#a3b58a` | errors / warnings / success |
| violet / cyan | `#b394d6` / `#7fb5b0` | numbers / properties |

## Install

```sh
git clone https://github.com/KanuSaru/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

Anything replaced is backed up to `~/.dotfiles-backup/<timestamp>/`.
Needs `starship`, `fastfetch`, `neovim` ≥ 0.11, `git`, `make`, `gcc`, `node`, `python3`, `rsync`.
Open `nvim` once and it installs its plugins, language servers and parsers.

## Update the repo after changing something

```sh
~/dotfiles/sync.sh && cd ~/dotfiles && git add -A && git commit -m "…" && git push
```

`files.txt` lists everything that's tracked — add a path there to track more.

## Secrets

API keys and tokens go in `~/.secrets` (loaded by `.bashrc`, **never tracked**).
`check-secrets.sh` runs at the end of `sync.sh` and as a pre-commit hook, and blocks anything that looks like a key.

## Neovim keys (leader = Space)

| keys | does |
|---|---|
| `<leader>pf` / `<C-p>` / `<leader>pg` | find files / git files / live grep |
| `gd` / `K` / `grr` | definition / docs / references |
| `<leader>ca` / `<leader>cr` | code action / rename |
| `<leader>a`, `<C-e>`, `<leader>1-4` | harpoon add / menu / jump |
| `]h` / `<leader>hp` / `<leader>hb` | next hunk / preview / blame |
| `<leader>f` / `<leader>u` / `<leader>e` | format / undo tree / line diagnostics |

## Credits

*Kanu-Round* is a recolor of *Utterly-Round-Dark* by Himprakash Deka (license in the theme folder).
VT323 by Peter Hull (SIL Open Font License).
