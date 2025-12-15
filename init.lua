local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

vim.opt.compatible = false
vim.opt.number = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.autoindent = true
vim.opt.mouse = 'a'                -- Enable mouse support
vim.opt.clipboard = 'unnamedplus'
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.autochdir = true
vim.opt.autowrite = true
vim.opt.showmatch = true
vim.opt.termguicolors = true
vim.cmd('set wildmenu')
vim.cmd('set path+=**')
vim.cmd('syntax enable')
vim.cmd('filetype plugin on')
vim.g.netrw_winsize = 30
vim.g.netrw_keepdir = 0
vim.g.netrw_banner = 0
vim.g.netrw_localcopydircmd = 'cp -r'

require("lazy").setup({
	spec = {
		{"rebelot/kanagawa.nvim"},
		{"neovim/nvim-lspconfig"},
		{"bakpakin/janet.vim"},
	},
})

vim.lsp.enable('pyright') 
vim.cmd("colorscheme kanagawa-dragon")
