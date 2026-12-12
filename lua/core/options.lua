vim.wo.number = true
-- vim.wo.relativenumber = true
vim.opt.mouse = "a"
vim.opt.mousefocus = true
vim.opt.clipboard = "unnamedplus"

vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.smartindent = true  -- что то для отступов в новой строке
vim.opt.autoindent = true		-- копирует отступы с текущей строки при добавлении новой
vim.opt.breakindent = true	-- позволяет сохранять отступы виртуальных строк

vim.opt.encoding="utf-8"
vim.opt.fileformat="unix"

vim.opt.scrolloff = 3
vim.opt.wrap = false
vim.opt.termguicolors = true
vim.opt.background = "dark" -- or "light" for light mode

vim.opt.updatetime = 20000
vim.opt.timeoutlen = 1600
vim.opt.undolevels = 200
vim.opt.history = 300
vim.opt.swapfile = false
vim.opt.undofile = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.wo.foldmethod = 'marker'

-- настройки для встоенного Exploer
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_browse_split = 4

-- Не понятные настройки
-- opt.cursorline = true
vim.wo.signcolumn = 'yes'
-- vim.opt.hlsearch = true
-- vim.opt.hidden = true

vim.opt.cursorline = true -- Включаем подсветку текущей строки

vim.opt.laststatus = 2
vim.opt.showmode = false
vim.opt.shortmess:append("sIc")
vim.opt.synmaxcol = 500

vim.opt.grepprg = 'rg --vimgrep --no-messages --smart-case'
-- заголовок терминала по умолчанию
-- alacritty -T "Nvim My" -e /opt/nvim/bin/nvim
vim.opt.title = true
-- vim.opt.titlestring = "Nvim My"

-- подсветка для config-mini
vim.opt.syntax = "ON"
vim.opt_global.syntax = "ON"
-- настройки для treesister
-- vim.opt.syntax = "OFF"  -- ВСЕ ЗАГЛАВНЫЕ (иногда важно)
-- vim.opt_global.syntax = "OFF"
-- vim.cmd("syntax off")   -- Дублируем командой на всякий случай

-- set_terminal_title()
