-- Re-apply transparency every time the colorscheme changes
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
  end,
})

local specs = {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = { theme = "auto" },
    },
  },
}

-- Add a plugin for every "# owner/repo" line in themes.txt
local path = vim.fn.stdpath("config") .. "/themes/themes.txt"
if vim.fn.filereadable(path) == 1 then
  for _, line in ipairs(vim.fn.readfile(path)) do
    local repo = vim.trim(line):match("^#%s+([%w%-_%.]+/[%w%-_%.]+)$")
    if repo then
      table.insert(specs, {
        repo,
        name = repo:gsub("/", "-"),
        lazy = true,
      })
    end
  end
end

return specs
