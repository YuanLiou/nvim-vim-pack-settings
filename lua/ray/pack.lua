vim.g.mapleader = " "

local gh = function(repo)
    return "https://github.com/" .. repo
end

vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name = ev.data.spec.name
        local kind = ev.data.kind
    end,
})

vim.pack.add({
    -- Telescope
    gh("nvim-lua/plenary.nvim"),
    gh("nvim-telescope/telescope.nvim"),

    -- Theme
    { src = gh("rose-pine/neovim"), name = "rose-pine" },

    -- Plugins
    gh("github/copilot.vim"),
    gh("mbbill/undotree"),
    gh("tpope/vim-fugitive"),
    gh("easymotion/vim-easymotion"),
    gh("gelguy/wilder.nvim"),
    gh("nvim-tree/nvim-tree.lua"),
    gh("nvim-tree/nvim-web-devicons"),
    gh("udalov/kotlin-vim"),
    gh("christoomey/vim-tmux-navigator"),

    -- LSP Zero
    { src = gh("VonHeikemen/lsp-zero.nvim"), version = "v4.x" },

    -- LSP Support
    gh("neovim/nvim-lspconfig"),
    gh("williamboman/mason.nvim"),
    gh("williamboman/mason-lspconfig.nvim"),

    -- Autocompletion
    gh("hrsh7th/nvim-cmp"),
    gh("hrsh7th/cmp-nvim-lsp"),
    gh("hrsh7th/cmp-buffer"),
    gh("hrsh7th/cmp-path"),
    gh("saadparwaiz1/cmp_luasnip"),
    gh("hrsh7th/cmp-nvim-lua"),

    -- Snippets
    gh("L3MON4D3/LuaSnip"),
    gh("rafamadriz/friendly-snippets"),
}, {
    load = true,
})

vim.cmd.colorscheme("rose-pine")

vim.keymap.set("n", "<C-h>", "<cmd><C-U>TmuxNavigateLeft<CR>", { silent = true })
vim.keymap.set("n", "<C-j>", "<cmd><C-U>TmuxNavigateDown<CR>", { silent = true })
vim.keymap.set("n", "<C-k>", "<cmd><C-U>TmuxNavigateUp<CR>", { silent = true })
vim.keymap.set("n", "<C-l>", "<cmd><C-U>TmuxNavigateRight<CR>", { silent = true })
vim.keymap.set("n", "<C-\\>", "<cmd><C-U>TmuxNavigatePrevious<CR>", { silent = true })

vim.api.nvim_create_user_command("PackClean", function()
    local inactive = vim.iter(vim.pack.get())
        :filter(function(p)
            return not p.active
        end)
        :map(function(p)
            return p.spec.name
        end)
        :totable()

    if #inactive == 0 then
        vim.notify("No inactive packages")
        return
    end

    vim.pack.del(inactive)
end, {})
