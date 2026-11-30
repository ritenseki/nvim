return {
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        -- 分工：<CR> 专职补全，换行走 <C-j>
        -- 二者是不同字节（<CR> = 13 / CR，<C-j> = 10 / LF，见 :h i_CTRL-J），
        -- blink 只映射 <CR>，所以 <C-j> 永远是干净的换行后门。
        preset = "enter",
        ["<C-y>"] = { "select_and_accept" },
      },
    },
  },
}
