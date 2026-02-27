local function augroup(name)
  return vim.api.nvim_create_augroup("custom_" .. name, { clear = true})
end
local autocmd = vim.api.nvim_create_autocmd

autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
  group = augroup("HighlightYank"),
	callback = function()
		vim.highlight.on_yank({ timeout = 200 })
	end,
})
