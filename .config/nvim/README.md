# Neovim / LazyVim 設定

起動コマンドは `nvim` です。設定本体は `~/dotfiles/.config/nvim` にあり、
`~/.config/nvim` からリンクしています。

- 基本設定: `lua/config/options.lua`
- キー設定と自動処理: `lua/config/keymaps.lua`、`lua/config/autocmds.lua`
- プラグインとテーマ: `lua/plugins/`
- LazyVim Extras: `lazyvim.json`
- プラグインの固定バージョン: `lazy-lock.json`

再セットアップには `~/dotfiles/bootstrap.sh` を使います。
この WSL 環境では、既存のプラグインや状態を引き継ぐため、標準のデータ・
状態・キャッシュのパスから `nvim-v1` へのリンクを維持しています。
以前の設定のバックアップは `~/.local/share/nvim-config-backups/` にあります。
