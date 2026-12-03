local resolve_executable = require("executable")

local function setup_formatting()
    local gofmt = {
        formatCommand = vim.fn.shellescape(resolve_executable("go", "gofmt")),
        formatStdin = true,
    }

    local clang_format = {
        formatCommand = vim.fn.shellescape(resolve_executable("clang-format")) .. ' --assume-filename="${INPUT}"',
        formatStdin = true,
    }

    local stylua = {
        formatCommand = vim.fn.shellescape(resolve_executable("stylua")) .. ' --stdin-filepath "${INPUT}" -',
        formatStdin = true,
    }

    vim.lsp.config("efm", {
        cmd = { resolve_executable("efm-langserver") },
        filetypes = { "go", "c", "cpp", "lua" },
        root_markers = {
            "go.work",
            "go.mod",
            "CMakeLists.txt",
            ".luarc.json",
            ".stylua.toml",
            ".git",
        },
        init_options = {
            documentFormatting = true,
        },
        settings = {
            languages = {
                go = { gofmt },
                c = { clang_format },
                cpp = { clang_format },
                lua = { stylua },
            },
        },
    })

    vim.lsp.enable("efm")

    vim.api.nvim_create_autocmd("BufWritePre", {
        callback = function(args)
            local clients = vim.lsp.get_clients({
                bufnr = args.buf,
                name = "efm",
            })

            if #clients > 0 then
                vim.lsp.buf.format({
                    bufnr = args.buf,
                    name = "efm",
                })
            end
        end,
    })
end


setup_formatting()
