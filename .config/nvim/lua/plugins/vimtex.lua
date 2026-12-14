return {
  "lervag/vimtex",

  lazy = false,

  init = function()
    -- PDFビューアの設定
    vim.g.vimtex_view_method = "zathura"
    -- コンパイルツールの設定
    vim.g.vimtex_compiler_method = "latexmk"

    -- コンパイラの選択
    vim.g.vimtex_compiler_latexmk_engines = {
      ["_"] = "-pdf",
      ["pdflatex"] = "-pdf",
      ["lualatex"] = "-lualatex",
      ["xelatex"] = "-xelatex",
      ["platex"] = "-pdfdvi -latex=platex",
      ["uplatex"] = "-pdfdvi -latex=uplatex",
    }

    -- latexmkの詳細設定
    vim.g.vimtex_compiler_latexmk = {

      -- 保存時の自動コンパイル
      continuous = 1,

      -- コンパイル結果の通知
      callback = 1,

      -- latexmkに渡すオプション
      options = {
        "-verbose",
        "-file-line-error",
        "-synctex=1",
        "-interaction=nonstopmode",
      },
    }

    -- エラー発生時のQuickfix自動表示を無効化
    vim.g.vimtex_quickfix_mode = 0
  end,
}
