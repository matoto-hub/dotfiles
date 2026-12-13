return {
  {
    "folke/snacks.nvim",
    opts = {
      -- 下部ターミナルの高さ
      terminal = {
        win = {
          position = "bottom",
          height = 11,
        },
      },

      -- 左のファイルツリーの幅
      picker = {
        sources = {
          explorer = {
            layout = {
              layout = {
                width = 27,
              },
            },
          },
        },
      },
    },
  },
}
