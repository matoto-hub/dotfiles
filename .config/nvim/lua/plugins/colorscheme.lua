return {
  -- 1. Catppuccin プラグインを追加
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- カラースキーマはUI描画の前に読み込む必要があるため優先度を高くする
  },

  -- 2. LazyVimのデフォルトカラースキーマ設定を上書き
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
