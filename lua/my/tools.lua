local opts = { noremap = true, silent = true }

vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2b2b2b" })

-- добовляет тэги к полям структуры на golang
local function gen_json_current_line()
	if vim.bo.filetype ~= "go" then
		return
	end

	local line = vim.api.nvim_get_current_line()

	-- проверяем что в строке нет json
	if string.find(line, 'json', 2) == nil then
		-- поиск пробела с конца строки
		local x,_ = string.find(line, ' ', 2)
		if x ~= nil and x > 2 then
			-- выдиляем имя поля структуры, также удаляем все пробелы и символы перевода
			local field = string.lower(string.gsub(string.sub(line, 1, x), "%s+", ""))
			vim.api.nvim_set_current_line(line .. ' `json:"' .. field .. '"`')
			-- перемещаем курсор вниз
			vim.cmd('norm! j')
		end
	end
end

-- Создаём команду для вызова функции
-- Использование: вводим только тег dev, a, strong, ... нажимаем a-` получаем законченный тег
-- vim.api.nvim_create_user_command("JsonLine", gen_json_current_line, {})
-- vim.api.nvim_set_keymap('n', '<a-2>', "<CMD>JsonLine<CR>")
vim.keymap.set({'n','i'}, '<a-1>', gen_json_current_line,  opts)


-- автодополнение HTML тэгов
local function gen_snip_current_line()
	local ext = vim.bo.filetype
	if ext ~= "html" and ext ~= "svelte" then
		return
	end

	local line = vim.api.nvim_get_current_line()
	local cursor_pos = vim.api.nvim_win_get_cursor(0)  -- Позиция курсора (строка, колонка)
	local row, col = cursor_pos[1], cursor_pos[2]

  -- Ищем позицию начала подстроки (до первого символа " ", ">", "," или начала строки)
  local start_pos = col
  while start_pos > 0 do
    local char = line:sub(start_pos, start_pos)
    if char == " " or char == "\t" or char == ">" or char == "," or char == "}" then
      break
    end
    start_pos = start_pos - 1
  end

	local teg = ">"
	local col_new = col
	local col_cur = col + 2									-- новое положение курсора
	local ch2 = line:sub(col, col)					-- последний символ
	local ch1 = " "

	if ch2 == "." then
		ch1 = line:sub(col - 1, col - 1)
	end

	if ch1 == "#" and ch2 == "." then
		col_new = col - 2
		teg = [[ id="" class="">]]
		col_cur = col + 15
	elseif ch1 == "a" and ch2 == "." then
		col_new = col - 1
		teg = [[ class="" href="">]]
		col_cur = col + 17
	elseif ch2 == "." then
		col_new = col - 1
		teg = [[ class="">]]
		col_cur = col + 9
	elseif ch2 == "a" then
		teg = [[ href="">]]
		col_cur = col + 8
	end

  local substring = teg .. "</" .. line:sub(start_pos + 1, col_new) .. ">"

	-- Модифицируем строку: добавляем выделенный фрагмент дважды
  -- local new_line = line:sub(1, col) .. substring .. line:sub(col + 1)
  -- local new_line = line:sub(1, start_pos) .. "<" .. line:sub(start_pos + 1, col_new) .. substring .. line:sub(col + 1)
	vim.api.nvim_set_current_line(line:sub(1, start_pos) .. "<" .. line:sub(start_pos + 1, col_new) .. substring .. line:sub(col + 1))
	vim.api.nvim_win_set_cursor(0, { row, col_cur })
end

vim.keymap.set({'n','i'}, "<a-`>", gen_snip_current_line, opts)

-- получение цвета фона текущец строки
local function put_color()
	local hl = vim.api.nvim_get_hl(0, { name = 'CursorLine' })
	if hl.bg then
		local bg_color = string.format('#%06x', hl.bg)
		print("CursorLine bg color:", bg_color)
	end
end

vim.keymap.set({'n','i'}, '<a-5>', put_color, opts)


-- список всех keymaps
local function keymap_list()
  local keymaps = vim.api.nvim_exec2("map", { output = true }).output
  local lines = vim.split(keymaps, "\n")
  local buff = vim.api.nvim_create_buf(true, true)
  vim.api.nvim_set_current_buf(buff)
  vim.api.nvim_buf_set_lines(buff, 0, -1, false, lines)
end

vim.keymap.set("n", "<leader>gk", keymap_list, opts)


-- сменить директорию на путь из текущего буфера
local function getCurrPath()
	-- Получаем полный путь к файлу в текущем буфере
	local file_path = vim.api.nvim_buf_get_name(0)

	-- Получаем директорию файла
	local dir_path = file_path and vim.fs.dirname(file_path)
	vim.cmd("cd " .. dir_path)
end

-- временно для проверки работы getCurrPath
vim.keymap.set("n", "<leader>k", getCurrPath, opts)
