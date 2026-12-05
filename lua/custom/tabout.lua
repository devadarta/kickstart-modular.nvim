local M = {}

local CLOSING_CHARS = {
  [')'] = true,
  [']'] = true,
  ['}'] = true,
  ['"'] = true,
  ["'"] = true,
  ['`'] = true,
  ['>'] = true,
}

-- Simula a digitação de uma tecla.
local function feedkeys(keys)
  -- A função nvim_feedkeys() espera que teclas especiais (<Tab>, <CR>, <Esc>, ...) sejam convertidas
  -- para seus códigos internos. Por isso utilizamos nvim_replace_termcodes() antes de enviá-las ao editor.
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(keys, true, false, true), 'n', false)
end

local function is_closing_char(col)
  local line = vim.api.nvim_get_current_line()
  local next_char = line:sub(col + 1, col + 1)
  return CLOSING_CHARS[next_char] == true
end

--[[
  Implementa o comportamento inteligente da tecla <Tab>.
  Se o próximo caractere for um delimitador de fechamento, move o cursor para fora do par.
  Caso contrário, mantém o comportamento padrão do <Tab>.
--]]
function M.smart_tab()
  -- Se o blink.cmp estiver carregado e com menu aberto ou snippet ativo, deixa ele agir
  local ok, blink = pcall(require, 'blink.cmp')
  if ok and (blink.is_visible() or blink.snippet_active()) then return blink.select_and_accept() end

  local pos = vim.api.nvim_win_get_cursor(0)
  local row, col = pos[1], pos[2]

  if is_closing_char(col) then
    -- Move o cursor uma posição para a direita (+1)
    vim.api.nvim_win_set_cursor(0, { row, col + 1 })
    return
  end
  -- Comportamento padrão da tecla <Tab>
  feedkeys '<Tab>'
end

return M
