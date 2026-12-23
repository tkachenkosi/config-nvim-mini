-- Глобальный флаг: "extended" или "minimal"
_G.ToolsStatusMode = _G.ToolsStatusMode or 0

-- Ветка git. Показывает branch в сообщении командной строки.
local function getNameGit()
	local res, br = vim.fn.systemlist("git branch --show-current"), "None"
	if #res > 0 and #res[1]<20 then
		br = res[1]
	end
	return ", Git: " .. br
end

-- возвращает только имя LSP
local function getNameLsp()
  local clients, msg = vim.lsp.get_clients({ bufnr = 0 }), "Lsp: "
  if #clients == 0 then
    return msg .. "None"
  end

	local names = {}
	for _, client in ipairs(clients) do
		table.insert(names, client.name)
	end
	return msg .. table.concat(names, ",")
end

-- имя remote server
local function getNameSrv()
	-- Выделяем путь ДО имени файла (от начала до последнего слэша)
	local last_slash = vim.v.servername:find("/[^/]*$")
	if last_slash then
		return ", Srv: " .. string.sub(vim.v.servername, last_slash+1)
	end
	return ""
end

-- диагностика LSP показываем только количество ошибок и предупреждений
_G.ToolsStatus = function()
  if _G.ToolsStatusMode < 1 then
    return ""
  end

  local diagnostics = vim.diagnostic.get(0)
  local errors, warnings = 0, 0
  for _, d in ipairs(diagnostics) do
    if d.severity == vim.diagnostic.severity.ERROR then
      errors = errors + 1
    elseif d.severity == vim.diagnostic.severity.WARN then
      warnings = warnings + 1
    end
  end

	if errors == 0 and warnings == 0 then
		return ":"
	end
	return string.format("E:%d W:%d", errors, warnings)
end


-- Переключение режима показа статуса LSP в statusline
vim.keymap.set("n", "<leader>l", function()
  _G.ToolsStatusMode = (_G.ToolsStatusMode + 1) % 2

	local labels = { [0] = "Tools status off", [1] = getNameLsp() .. getNameGit() .. getNameSrv() }
  vim.cmd("redrawstatus")
  vim.notify(labels[_G.ToolsStatusMode], vim.log.levels.INFO)
end, { noremap = true, silent = true, desc = "Toggle LSP status mode" })


-- HL statusline
for group, color in pairs({
	mode = {bg = '#ada299', fg = '#002fbb', bold = true},
	file = {bold = true},
	modi = {bg = '#e9c76b', fg = '#662227', bold = true},
	buff = {bg = '#ada299', fg = '#002fbb'},
	line = {bg = '#ada299'},
	lines = {bg = '#c4bcb5'}}) do
	vim.api.nvim_set_hl(0, "HL_"..group, color)
end

vim.opt.statusline = table.concat({
  "%#HL_mode# %-3{%v:lua.vim.fn.mode()%}%*",
  "%#HL_file# %-.50f%* ",
  "%#HL_modi#%-M%*",
  "%=",
  "%#HL_lines# %{v:lua.ToolsStatus()} %*", -- <-- LSP-индикатор
  "%#HL_buff#%n%*",
  "%#HL_line# %v:%p%%/%*",
  "%#HL_lines#%L%*"}, "")

