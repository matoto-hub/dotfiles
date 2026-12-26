return {
  -- 1. Catppuccin プラグインを追加
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      transparent_background = true,
      custom_highlights = function()
        return {
          SnacksNormal = { link = "Normal" },
          SnacksNormalNC = { link = "Normal" },
          SnacksPickerBox = { link = "Normal" },
          SnacksPickerList = { link = "Normal" },
          SnacksPickerInput = { link = "Normal" },
        }
      end,
    },
  },

  -- 2. LazyVimのデフォルトカラースキーマ設定を上書き
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-mocha",
    },
  },
}
