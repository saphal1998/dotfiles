vim.pack.add({
    {
        src = "https://github.com/nvim-treesitter/nvim-treesitter",
        version = "main",
    },
})

local function setup_treesitter()
    local languages = {
        "c", "cpp", "go", "gomod", "gosum",
        "gowork", "lua", "cmake", "make",
    }

    vim.api.nvim_create_autocmd("FileType", {
        pattern = languages,
        callback = function(args)
            pcall(vim.treesitter.start, args.buf)
        end,
    })

    require("nvim-treesitter").install(languages):await(vim.schedule_wrap(function(err)
        if err then
            vim.notify(tostring(err), vim.log.levels.ERROR)
            return
        end

        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            if vim.api.nvim_buf_is_loaded(buf)
                and vim.tbl_contains(languages, vim.bo[buf].filetype)
                and not vim.treesitter.highlighter.active[buf]
            then
                pcall(vim.treesitter.start, buf)
            end
        end
    end))
end

setup_treesitter()
