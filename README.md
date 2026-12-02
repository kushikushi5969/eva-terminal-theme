# eva-terminal-theme

エヴァシリーズをイメージしたターミナル周りのカラーテーマ集。

機体ごとに、以下のツールのテーマをまとめている。

| ツール | ファイル |
| --- | --- |
| [lazygit](https://github.com/jesseduffield/lazygit) | `<機体>/lazygit/config.yml` |
| [Ghostty](https://ghostty.org/) | `<機体>/ghostty/<機体>` |
| [cmux](https://cmux.com/) | `<機体>/cmux/<機体>.jsonc` |
| iTerm2 | `<機体>/iterm2/<機体>.itermcolors` |
| ターミナル（macOS） | `<機体>/terminal_mac/<機体>.terminal` |

## エヴァシリーズのテーマ

- EVANGELION PROTO TYPE-00
- EVANGELION TEST TYPE-01
- [EVANGELION PRODUCTION MODEL-02](./eva-02)
- EVANGELION PRODUCTION MODEL-03
- EVANGELION PROVISIONAL UNIT-05
- EVANGELION Mark.06
- EVANGELION PRODUCTION MODEL CUSTOM TYPE-08α / β

## インストール手順

macOSを前提としている。

```sh
git clone https://github.com/kushikushi5969/eva-terminal-theme.git
cd eva-terminal-theme
./install.sh eva-02
```

`install.sh` は次の処理を行う。既存のファイルは `<ファイル名>.bak.<日時>` に退避してからリンクを張る。

- lazygit：`~/Library/Application Support/lazygit/config.yml` にリンク
- Ghostty：`~/.config/ghostty/themes/eva-02` にリンク

続けて、以下を手動で設定する。

- Ghostty：設定ファイルに `theme = eva-02` を追加し、`Cmd + Shift + ,` で再読み込み
- cmux：ターミナルの配色はGhosttyの設定を読み込む。サイドバーなどの配色は `cmux/eva-02.jsonc` の内容を `~/.config/cmux/cmux.json` に追記し、`cmux reload-config` で反映
- iTerm2：`.itermcolors` ファイルを開いてインポートし、Settings > Profiles > Colors > Color Presets から選択
- ターミナル（macOS）：`.terminal` ファイルを開いてプロファイルをインポート

> [!NOTE]
> リポジトリのフォルダを移動・名前変更した場合は、リンクが切れるため `./install.sh` を再実行する。

## 補足

- フォントは [MesloLGS NF](https://github.com/romkatv/powerlevel10k#meslo-nerd-font-patched-for-powerlevel10k) を想定している。
- Ghostty・iTerm2の配色はDisplay P3を前提としている。Ghosttyで同じ色味にする場合は `window-colorspace = display-p3` を設定する。
