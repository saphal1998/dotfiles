local brew = vim.fn.exepath("brew")
local prefix
if brew ~= "" then
    prefix = vim.env.HOMEBREW_PREFIX
    if not prefix or prefix == "" then
        prefix = vim.fs.dirname(vim.fs.dirname(brew))
    end
end

return function(formula, executable)
    executable = executable or formula
    if not prefix then
        return executable
    end
    return vim.fs.joinpath(prefix, "opt", formula, "bin", executable)
end
