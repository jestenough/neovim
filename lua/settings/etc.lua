vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.clipboard = 'unnamedplus'
vim.opt.fixeol = false
vim.opt.completeopt = 'menuone,noselect'
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"
vim.opt.fileencodings = { "utf-8", "ucs-bom", "cp1251", "latin1" }

vim.cmd [[autocmd BufEnter * set fo-=c fo-=r fo-=o]]
