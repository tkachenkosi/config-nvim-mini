-- не коментиовать в новой строке (когда создаем новую строку)
vim.cmd([[autocmd BufEnter * set fo-=c fo-=r fo-=o]])

-- кратковременно подсвечивает скопированную строку или блок
-- -vim.hl.on_yank is deprecated. Run ":checkhealth" vim.deprecated for 
-- :checkhealth nvim-treesitter
-- :checkhealth vim.treesitter- local YankHighlightGrp = vim.api.nvim_create_augroup('YankHighlightGrp', {})

vim.api.nvim_create_autocmd('TextYankPost', {
  pattern = "*",
  desc = 'Highlight when yanking text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op({
      timeout = 50,
    })
  end,
})

-- форматирование файлов go css js на запись
-- pattern = {'*.go', '*.css', '*.js', '*.ts', '*.svelte'},
vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = {'*.go', '*.css', '*.js', '*.ts'},
  callback = function()
    vim.lsp.buf.format({ async = false })
  end
})


-- Добавьте этот автокоманд
-- vim.api.nvim_create_autocmd("FileType", {
--     pattern = "go",
--     callback = function()
--         vim.opt_local.syntax = "OFF"
--         vim.cmd("syntax off")
--         vim.cmd("setlocal syntax=OFF")
--     end
-- })


-- Регистрируем парсер 'bash' для всех файлов с типом 'sh'
vim.treesitter.language.register('bash', 'sh')
vim.treesitter.language.register('bash', 'conf')

-- Автоматически запускаем подсветку для этих файлов при открытии
-- local bashGroup = vim.api.nvim_create_augroup('BashHighlight', { clear = true })
-- vim.api.nvim_create_autocmd('FileType', {
--   pattern = { 'sh', 'bash' },
--   group = bashGroup,
--   callback = function(args)
--     -- На всякий случай проверяем, не активна ли уже подсветка
--     if not vim.treesitter.highlighter.active[args.buf] then
--       pcall(vim.treesitter.start, args.buf)
--     end
--   end,
-- })


-- disable treesitter for large files
-- local MAX_LINES = 5000

-- Start treesitter. 
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    -- проверка размера
    local big = vim.api.nvim_buf_line_count(ev.buf) > 4000
    if not big then
      local name = vim.api.nvim_buf_get_name(ev.buf)
      if name ~= "" then
        big = vim.fn.getfsize(vim.fs.normalize(name)) > 1024 * 1024
      end
    end

    if big then
      vim.treesitter.stop(ev.buf)
      -- включить встроенную regex-подсветку для этого ft
      vim.bo[ev.buf].syntax = vim.bo[ev.buf].filetype
      return
    end

    pcall(vim.treesitter.start, ev.buf)
  end,
})


-- Функция, которая устанавливает заголовок в имя текущей директории
-- local function set_terminal_title()
  -- vim.fn.getcwd() возвращает текущий рабочий каталог (cwd)
  -- :t в fnamemodify берёт только "хвост" (имя самой папки)
  -- local folder_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":t")

	-- local folder_name = "Nvim " .. vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
	-- local folder_name = "Nvim " .. " * " .. vim.uv.os_gethostname() .. " * " .. vim.fn.fnamemodify(vim.uv.cwd(), ":~")

	-- local folder_name = "Nvim " .. " * " .. vim.uv.os_gethostname() .. " * " .. vim.uv.cwd()
  -- vim.opt.titlestring = folder_name
-- end

vim.api.nvim_create_autocmd({ "VimEnter", "DirChanged" }, {
  callback = function()
		vim.opt.titlestring = "Nvim  * " .. vim.uv.os_gethostname() .. " * " .. vim.uv.cwd()
	end,
  desc = "Set terminal title",
})
