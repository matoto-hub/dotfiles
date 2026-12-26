return {
  "lervag/vimtex",

  lazy = false,

  init = function()
    -- PDFビューアの設定
    local sumatra_viewer = vim.fn.stdpath("config") .. "/bin/sumatrapdf-wsl"
    if vim.env.WSL_DISTRO_NAME and vim.fn.executable(sumatra_viewer) == 1 then
      vim.g.vimtex_view_method = "general"
      vim.g.vimtex_view_general_viewer = sumatra_viewer
      vim.g.vimtex_view_general_options = "@tex @line @pdf"
    elseif vim.env.WSL_DISTRO_NAME and vim.env.DISPLAY and vim.env.DISPLAY ~= "" then
      -- Use WSLg's X11 display for Zathura only.
      vim.g.vimtex_view_method = "general"
      vim.g.vimtex_view_general_viewer = "env GDK_BACKEND=x11 zathura"
      local inverse_search = vim.fn.shellescape(vim.v.progpath)
        .. [[ --headless -c "VimtexInverseSearch %{line}:%{column} '%{input}'"]]
      vim.g.vimtex_view_general_options =
        "-x " .. vim.fn.shellescape(inverse_search) .. " --synctex-forward @line:@col:@tex @pdf"
    else
      vim.g.vimtex_view_method = "zathura_simple"
    end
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
