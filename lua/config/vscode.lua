-- 基础体验增强配置（VS Code / Antigravity IDE 专用）

-- 1. 模式提示：Normal 模式留空保持干净，Insert/Visual 模式提示
vim.opt.showmode = true

-- 2. 剪贴板：与系统剪贴板双向同步
vim.opt.clipboard = "unnamedplus"

-- 3. 搜索体验：智能大小写与 Esc 自动清除高亮
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR><Esc>")

-- 4. 光标移动对齐
vim.opt.startofline = true
