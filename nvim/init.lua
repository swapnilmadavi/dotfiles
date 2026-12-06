-- Disable netrw to avoid conflicts with nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Set Space as leader key
vim.g.mapleader = " "

-- Enable 24-bit colour
vim.opt.termguicolors = true

-- Show absolute line numbers
vim.opt.number = true

-- Install plugins using vim.pack (Neovim 0.12+ native)
vim.pack.add({
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
  { src = 'https://github.com/nvim-tree/nvim-tree.lua' },
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter' },
  { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' },
  { src = 'https://github.com/neovim/nvim-lspconfig' },
})

-- Set up nvim-tree
require("nvim-tree").setup()

-- Set up nvim-treesitter
require("nvim-treesitter").setup()

-- Start Tree-sitter highlighting for these filetypes
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "typescript", "typescriptreact", "javascript", "javascriptreact", "html", "css", "json" },
  callback = function()
    vim.treesitter.start()
  end,
})

-- Set colorscheme
vim.cmd.colorscheme("catppuccin-mocha")

-- Keymaps
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })

-- TypeScript 7+ language server; prefers the project's node_modules/.bin/tsc
vim.lsp.enable("tsc")

-- Native LSP completion
vim.opt.completeopt = { "menuone", "noselect", "popup" }
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
  end,
})

-- Show diagnostics inline for the cursor's line
vim.diagnostic.config({ virtual_text = { current_line = true } })
