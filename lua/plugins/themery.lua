return {
    "zaldih/themery.nvim",
    lazy = false,
    config = function()
	local path = vim.fn.stdpath("config") .. "/themes/themes.txt"
	local themes = {}

	if vim.fn.filereadable(path) == 1 then
	    for _, line in ipairs(vim.fn.readfile(path)) do
		line = vim.trim(line)
		if line ~= "" and not vim.startswith(line, "#") then
		    table.insert(themes, line)
		end
	    end
	end

	require("themery").setup({
	    themes = themes,
	    livePreview = true,
	})
    end
}
