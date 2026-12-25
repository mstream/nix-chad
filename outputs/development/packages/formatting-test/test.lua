-- luacheck: globals vim

-- Appends blank lines to a properly formatted file and expects its original
-- content to be restored by the configured formatter.
local buffer = vim.api.nvim_get_current_buf()
local path = vim.api.nvim_buf_get_name(buffer)
local original = vim.fn.readfile(path)

vim.api.nvim_buf_set_lines(buffer, -1, -1, false, { "", "", "" })

local failure
require("conform").format({ bufnr = buffer, async = false, lsp_format = "never", timeout_ms = 60000 }, function(err)
	failure = err
end)

local formatted = vim.api.nvim_buf_get_lines(buffer, 0, -1, false)
if not failure and vim.deep_equal(original, formatted) then
	print("ok: " .. path .. "\n")
	vim.cmd("qall!")
end

print("failed: " .. path .. " (" .. vim.bo[buffer].filetype .. ") " .. tostring(failure) .. "\n")
print(vim.diff(table.concat(original, "\n") .. "\n", table.concat(formatted, "\n") .. "\n"))
vim.cmd("cquit")
