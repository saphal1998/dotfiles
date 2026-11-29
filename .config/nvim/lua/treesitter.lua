vim.pack.add({
    {
        src = "https://github.com/nvim-treesitter/nvim-treesitter",
        version = "main",
    },
})

local function setup_treesitter()
    vim.api.nvim_create_autocmd("FileType", {
        pattern = {
            "c", "cpp", "go", "gomod", "gosum",
            "gowork", "lua", "cmake", "make",
        },
        callback = function(args)
            pcall(vim.treesitter.start, args.buf)
        end,
    })
end

setup_treesitter()
