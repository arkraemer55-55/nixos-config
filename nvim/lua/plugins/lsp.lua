return {
    {
        "neovim/nvim-lspconfig",
        config = function()
            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(ev)
                    local opts = { buffer = ev.buf}
                    local client = vim.lsp.get_client_by_id(ev.data.client_id)

                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
                    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
                    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
                    vim.keymap.set("n", "<leader>d", function()
                        if vim.diagnostic and vim.diagnostic.open_float then
                            vim.diagnostic.open_float()
                        end
                    end, opts)

                    if client and client:supports_method("textDocument/formatting") then
                        vim.api.nvim_create_autocmd("BufWritePre", {
                            buffer =ev.buf,
                            callback = function()
                                if vim.bo[ev.buf].filetype == "python" then
                                    vim.lsp.buf.format({
                                        bufnr = ev.buf,
                                        async = false,
                                        filter = function(c)
                                            return c.name == "ruff"
                                        end,
                                    })
                                else
                                  vim.lsp.buf.format({ bufnr = ev.buf, async = false })
                              end
                end,
            })
        end
    end,
})

            vim.lsp.enable({ "pyright", "ruff" })
        end,
    },
}
