require("config.options")
require("config.keybinds")

-- Function to keep Treesitter parsers in line with plugin updates
vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
        local d = ev.data
        if d.spec.name == 'nvim-treesitter' and d.kind == 'update' then
            if not d.active then vim.cmd.packadd('nvim-treesitter') end
            vim.cmd('TSUpdate')
        end
    end,
})

-- Function to make sure reveal.nvim is working
vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
        local d = ev.data
        if d.spec.name == 'reveal.nvim' and (d.kind == 'install' or d.kind == 'update') then
            vim.system(
                { 'sh', '-c', 'npm ci && npm run build' },
                { cwd = d.path, text = true },
                function(res)
                    vim.schedule(function()
                        if res.code == 0 then
                            vim.notify('reveal.nvim built')
                        else
                            vim.notify('reveal.nvim build failed:\n' .. (res.stderr or ''), vim.log.levels.ERROR)
                        end
                    end)
                end
            )
        end
    end,
})

-- Plugins ==============================================================

vim.pack.add({
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvim-lua/plenary.nvim',
    "https://github.com/MunifTanjim/nui.nvim",
    {
        src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
        version = vim.version.range('3')
    },
    'https://github.com/folke/tokyonight.nvim',
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/nvim-lualine/lualine.nvim',
    'https://github.com/mikavilpas/yazi.nvim',
    'https://github.com/folke/which-key.nvim',
    'https://github.com/sphamba/smear-cursor.nvim',
    'https://github.com/romgrk/barbar.nvim',
    'https://github.com/windwp/nvim-autopairs.git',
    'https://github.com/YousefHadder/markdown-plus.nvim',
    'https://github.com/MeanderingProgrammer/render-markdown.nvim',
    'https://github.com/nvim-telescope/telescope.nvim',
    'https://github.com/nvimdev/dashboard-nvim',
    --'https://github.com/calops/hmts.nvim',    -- keep this commented out until they update it to be compatible with newer nvim versions
    'https://github.com/indium114/cheaty.nvim',
    'https://github.com/josstei/whisk.nvim',
    'https://github.com/sQVe/sort.nvim.git',
    'https://github.com/jdtron/reveal.nvim',
    'https://github.com/johnpgr/bible-reader.nvim',
    'https://github.com/petertriho/nvim-scrollbar'
})

vim.keymap.set('n', '<leader>ff', require('telescope.builtin').find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', require('telescope.builtin').live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', require('telescope.builtin').buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', require('telescope.builtin').help_tags, { desc = 'Telescope help tags' })

vim.cmd [[colorscheme tokyonight-night]]

require('lualine').setup {
    options = { theme = 'tokyonight-night' }
}

require('nvim-autopairs').setup()

require('nvim-treesitter').setup()

require('nvim-treesitter').install({ 'lua', 'markdown', 'markdown_inline', 'bash', 'json', 'nix', 'toml', 'yaml' })

vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})

require('smear_cursor').setup({
    -- Your options
})

require("markdown-plus").setup({
    filetypes = { "markdown", "text", "txt" },
})

local logo = [[
 ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗       ██████╗ ████████╗██╗    ██╗
 ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║       ██╔══██╗╚══██╔══╝██║    ██║
 ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║       ██████╔╝   ██║   ██║ █╗ ██║
 ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║       ██╔══██╗   ██║   ██║███╗██║
 ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║▄█╗    ██████╔╝   ██║   ╚███╔███╔╝
 ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝╚═╝    ╚═════╝    ╚═╝    ╚══╝╚══╝

  ]]
logo = string.rep("\n", 8) .. logo .. "\n\n"

require('dashboard').setup {
    -- config
    theme = 'hyper',
    config = {
        header = vim.split(logo, "\n"),
        shortcut = {
            { desc = '󰊳 Update', group = '@property', action = 'PackUpdate', key = 'u' },
            {
                icon = ' ',
                icon_hl = '@variable',
                desc = 'Files',
                group = 'Label',
                action = 'Telescope find_files',
                key = 'f',
            },
        },
        footer = { "Welcome back, Mr. Wayne" },
    },
}

require("cheaty").setup({
    width      = 0.6,
    height     = 0.6,
    save_file  = vim.fs.joinpath(vim.fn.stdpath("data"), "cheaty.md"),
    cheatsheet = {
        "# This is a sample cheatsheet!",
        "Customise it by editing *this buffer* (just press `i`)",
        "Or in the `cheatsheet` section of the config!"
    }
})

require('bible-reader').setup({
    -- Format options for Bible display
    format = {
        max_line_length = 80,  -- Maximum line length for text wrapping (default: 80)
        indent_size = 2,       -- Number of spaces to indent wrapped lines (default: 0)
        verse_spacing = 1,     -- Number of lines between verses (default: 0)
        chapter_header = true, -- Whether to show chapter headers (default: true)
        break_verses = true,   -- Whether to start each verse on a new line (default: true)
    },
    -- Default translation (e.g., 'en_kjv' for King James Version)
    default_translation = 'en_nasb',
    -- UI language (default: 'en')
    language = 'en'
})

require("scrollbar").setup({
    providers = {
        search = { incsearch = true },
        marks = { numbers = true },
        cursor = true,
    },
    scrollbar = {
        preset = "zed",
        autohide = true,
        mouse = true,
    },
})

-- reveal.nvim hard-codes /usr/sbin/node, which doesn't exist on NixOS.
-- Redirect that one path to whichever node is on PATH.
if vim.uv.fs_stat('/usr/sbin/node') == nil then
    local real_spawn = vim.uv.spawn
    vim.uv.spawn = function(path, ...)
        if path == '/usr/sbin/node' then
            path = vim.fn.exepath('node')
        end
        return real_spawn(path, ...)
    end
end

require("reveal").setup()

require("which-key").setup()

require("sort").setup()

-- This is a temporary fix so I can update plugins before DNF gets NeoVim 0.13
vim.api.nvim_create_user_command("PackUpdate", function()
    require("vim.pack").update()
end, { desc = "Update all plugins via vim.pack" })

vim.lsp.enable({ 'lua_ls', 'nixd', 'cssls', 'jsonls', 'taplo', 'yamlls' })

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client and client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
        end
    end,
})

vim.diagnostic.config({ virtual_text = true })








