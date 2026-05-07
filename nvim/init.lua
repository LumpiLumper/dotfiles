vim.g.mapleader = " "

require("config.lazy_init")
require("config.set")
require("config.remap")
require("plugins.telescope")
require("plugins.nvimtree")
require("plugins.git")
require("plugins.misc")
require("plugins.cmp")


vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    vim.fn.system("kitty @ --to unix:/tmp/kitty-$KITTY_PID set-spacing padding=0")
  end,
})

vim.api.nvim_create_autocmd("VimLeave", {
  callback = function()
    vim.fn.system("kitty @ --to unix:/tmp/kitty-$KITTY_PID set-spacing padding=8")
  end,
})

