if vim.g.vscode then
  -- VS Code / Antigravity IDE 专用极简配置
  require("config.vscode")
else
  -- 终端 Neovim 保持原有完整 LazyVim 体系
  require("config.lazy")
end
