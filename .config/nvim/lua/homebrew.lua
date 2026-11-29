local prefix = vim.env.HOMEBREW_PREFIX
if not prefix or prefix == "" then
    local brew = vim.fn.exepath("brew")
    if brew == "" then
        brew = vim.fn.executable("/opt/homebrew/bin/brew") == 1
            and "/opt/homebrew/bin/brew" or "/usr/local/bin/brew"
    end
    prefix = vim.fs.dirname(vim.fs.dirname(brew))
end

return function(formula, executable)
    return vim.fs.joinpath(prefix, "opt", formula, "bin", executable or formula)
end
