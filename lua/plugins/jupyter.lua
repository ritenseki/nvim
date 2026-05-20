return {
  -- 将 .ipynb 自动转为 percent 格式（# %% 标记 cell），molten 可自动识别
  {
    "GCBallesteros/jupytext.nvim",
    opts = {
      style = "percent",
      output_extension = "py",
      force_ft = "python",
    },
  },

  -- 在 Neovim 中执行代码 cell 并内联显示结果
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    build = ":UpdateRemotePlugins",
    init = function()
      vim.g.molten_image_provider = "none"
      -- 输出直接显示在 cell 下方，不弹浮动窗口
      vim.g.molten_virt_text_output = true
      vim.g.molten_output_virt_lines = true
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_auto_open_output = false
      -- cell 边界：识别 # %% 标记
      vim.g.molten_cell_highlight_mode = "lines"
    end,
    keys = {
      { "<leader>mi", ":MoltenInit<CR>",                   desc = "Molten: Init kernel" },
      { "<leader>ml", ":MoltenEvaluateLine<CR>",           desc = "Molten: Eval line" },
      { "<leader>mr", ":MoltenReevaluateCell<CR>",         desc = "Molten: Re-eval cell" },
      { "<leader>md", ":MoltenDelete<CR>",                 desc = "Molten: Delete cell" },
      { "<leader>mo", ":MoltenShowOutput<CR>",             desc = "Molten: Show output" },
      { "<leader>mv", ":<C-u>MoltenEvaluateVisual<CR>",    desc = "Molten: Eval visual", mode = "v" },
      -- 跳转到上/下一个 cell
      { "[c",         ":MoltenPrev<CR>",                   desc = "Molten: Prev cell" },
      { "]c",         ":MoltenNext<CR>",                   desc = "Molten: Next cell" },
    },
  },
}
