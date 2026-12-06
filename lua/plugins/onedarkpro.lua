return {
    "olimorris/onedarkpro.nvim",
    priority = 1000,
    config = function()
        require("onedarkpro").setup({
            options = {
                cursorline = true,
                transparency = false,
                terminal_colors = true,
            },
        })

        vim.cmd.colorscheme("onelight")
    end,
}
