local resolve_executable = require("executable")

local function setup_lsp()
    vim.lsp.config("gopls", {
        cmd = { resolve_executable("gopls") },
        filetypes = { "go", "gomod", "gowork" },
        root_markers = { "go.work", "go.mod", ".git" },
    })

    vim.lsp.config("clangd", {
        cmd = { resolve_executable("llvm", "clangd"), "--clang-tidy" },
        filetypes = { "c", "cpp" },
        root_markers = {
            "compile_commands.json",
            "CMakeLists.txt",
            ".git",
        },
    })

    vim.lsp.config("lua_ls", {
        cmd = { resolve_executable("lua-language-server") },
        filetypes = { "lua" },
        root_markers = {
            ".luarc.json",
            ".luarc.jsonc",
            ".git",
        },
        settings = {
            Lua = {
                runtime = {
                    version = "LuaJIT",
                },
                diagnostics = {
                    globals = { "vim" },
                },
                workspace = {
                    library = { vim.env.VIMRUNTIME },
                    checkThirdParty = false,
                },
            },
        },
    })

    vim.lsp.enable({ "gopls", "clangd", "lua_ls" })
end

setup_lsp()
