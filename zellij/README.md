# zellij

`config.kdl` and `layouts/` belong in `~/.config/zellij/`.

## Keys

Ctrl belongs to the programs inside the panes (nvim/LazyVim, Claude Code, the
shell), so every default Ctrl mode switch is unbound. `Ctrl q` is the single
exception and acts as the prefix: in nvim it is only an alias for `Ctrl v`.

| Key | Mode / action |
|---|---|
| `Ctrl q` | Session mode (prefix) |
| `Ctrl q` `w` | session-manager |
| `Ctrl q` `q` | Quit (was `Ctrl q` by default) |
| `Ctrl q` `Ctrl q` | send a literal `Ctrl q` to the pane |
| `Alt w` | Pane mode (`Alt p` is taken by TogglePaneInGroup) |
| `Alt t` | Tab mode |
| `Alt r` | Resize mode |
| `Alt m` | Move mode |
| `Alt s` | Scroll mode |
| `Alt s` `e` | scrollback を nvim で開く（ANSI 保持） |
| `Alt g` | Locked mode |

The other Alt defaults (`Alt h/j/k/l`, `Alt n`, `Alt f`, `Alt i`/`Alt o`,
`Alt +`/`Alt -`, `Alt [`/`Alt ]`) are untouched.

## Scrollback

デフォルトの `e` は `EditScrollback { ansi: false }` で ANSI を剥がすため、
`scrollback_editor` には色の無いテキストしか渡らない。`ansi=true` に再バインドし、
nvim 側は `nvim/lua/config/autocmds.lua` の `*.dump` autocmd がターミナルバッファ
として描画する（プラグインなし、read-only 前提）。

zellij 0.45.1 時点の既知の崩れ。どちらも `--ansi` で踏むが閲覧用途では実害は小さい。

- [#5256](https://github.com/zellij-org/zellij/issues/5256) ビューポートが埋まって
  いないと先頭に空行が1行入る
- [#5259](https://github.com/zellij-org/zellij/issues/5259) 折り返した行でスペースが
  落ちる（非 ANSI でも発生）

## Plugins

The `.wasm` binaries are not tracked here. Install them by hand and verify the
checksum -- a release asset can be replaced upstream after the fact, so the
point of a local copy is that it stays frozen once verified.

### zellij-attention

Appends ⏳ / ✅ to the tab name when Claude Code needs input or finishes, and
clears it when the pane is focused. Because the icon lives in the tab name, the
session-manager (`Ctrl q` `w`) shows the state of tabs in other sessions too.
It holds its state in memory, draws no pane, and is fed by the Stop /
Notification hooks in `~/.claude/settings.json`.

```sh
mkdir -p ~/.config/zellij/plugins
curl -L https://github.com/KiryuuLight/zellij-attention/releases/download/v0.3.1/zellij-attention.wasm \
  -o ~/.config/zellij/plugins/zellij-attention.wasm
shasum -a 256 ~/.config/zellij/plugins/zellij-attention.wasm
```

Expected (v0.3.1):

```
4209337ab61a731448ec733362f3ef699a905bbb5c0112a93a6d616360fd722f
```
