return {
  'mason-org/mason-lspconfig.nvim',
  dependencies = {
    { 'mason-org/mason.nvim', opts = {} }, -- downloads servers
    'neovim/nvim-lspconfig',               -- tells Neovim how to start each server
    'saghen/blink.cmp',
  },
  config = function()
    -- Servers that Mason downloads for you
    local servers = {
      --'asm_lsp',               -- asm, nasm
      'awk_ls',                -- awk
      'bashls',                -- bash, zsh (partial)
      'clangd',                -- c, cpp
      'neocmake',              -- cmake
      'cssls',                 -- css
      'dockerls',              -- dockerfile
      'fish_lsp',              -- fish
      'gopls',                 -- go
      'html',                  -- html
      'hyprls',                -- hyprlang (Hyprland config)
      --'jdtls',                 -- java
      'ts_ls',                 -- javascript, typescript, jsx, tsx
      'jsonls',                -- json
      'kotlin_language_server',-- kotlin
      'texlab',                -- latex
      'lua_ls',                -- lua
      'luau_lsp',              -- luau
      'marksman',              -- markdown
      --'nginx_language_server', -- nginx
      'nim_langserver',        -- nim
      'pyright',               -- python
      'rust_analyzer',         -- rust
      'sqlls',                 -- sql
      'taplo',                 -- toml
      'lemminx',               -- xml
      'yamlls',                -- yaml
      'zls',                   -- zig
      'vimls',                 -- vim script
    }

    require('mason-lspconfig').setup({ ensure_installed = servers })

	-- Mason can't download these two, so use them only if they're already installed
	if vim.fn.executable('sourcekit-lsp') == 1 then
	    vim.lsp.enable('sourcekit')   -- swift (comes with the Swift toolchain / Xcode)
	end
	if vim.fn.executable('qmlls') == 1 then
	    vim.lsp.enable('qmlls')       -- qmljs (comes with Qt 6)
	end
	if vim.fn.executable('asm-lsp') == 1 then
	    vim.lsp.enable('asm_lsp')     -- asm, nasm (built with cargo, not Mason)
	end
	if vim.fn.executable('asm-lsp') == 1 then
	    vim.lsp.enable('asm_lsp')     -- asm, nasm (built with cargo, not Mason)
	end
	if vim.fn.executable('jdtls') == 1 then        -- ← add these
	    vim.lsp.enable('jdtls')       -- java (downloaded manually)   ← three
	end                                            -- ← lines

    -- Stop lua_ls warning that `vim` is undefined in your config
    vim.lsp.config('lua_ls', {
      settings = { Lua = { diagnostics = { globals = { 'vim' } } } },
    })

    -- Show errors next to your code
    vim.diagnostic.config({ virtual_text = true })

    -- Suggestions as you type, and gd = go to definition
    --[[vim.api.nvim_create_autocmd('LspAttach', {
      callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client:supports_method('textDocument/completion') then
          vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }
          vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
        end
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = args.buf })
      end,
    })]]
    -- Tell every server that blink.cmp can handle completion
    vim.lsp.config('*', {
      capabilities = require('blink.cmp').get_lsp_capabilities(),
    })

    -- Your own LSP keymaps
    vim.api.nvim_create_autocmd('LspAttach', {
      callback = function(args)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = args.buf })
      end,
    })
  end,
}
