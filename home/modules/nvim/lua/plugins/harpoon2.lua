return {
    "ThePrimeagen/harpoon",
    keys = function()
        local harpoon = require("harpoon")
        return {
            {
                "<leader>H",
                function()
                    harpoon:list():add()
                end,
                desc = "Harpoon Add File",
            },
            {
                "<leader>h",
                function()
                    harpoon.ui:toggle_quick_menu(harpoon:list())
                end,
                desc = "Harpoon Quick Menu",
            },

            {
                "<leader>j",
                function()
                    harpoon:list():select(1)
                end,
                desc = "Harpoon Slot 1 (j)",
            },
            {
                "<leader>k",
                function()
                    harpoon:list():select(2)
                end,
                desc = "Harpoon Slot 2 (k)",
            },
            {
                "<leader>l",
                function()
                    harpoon:list():select(3)
                end,
                desc = "Harpoon Slot 3 (l)",
            },
            {
                "<leader>;",
                function()
                    harpoon:list():select(4)
                end,
                desc = "Harpoon Slot 4 (;)",
            },
        }
    end,
}

