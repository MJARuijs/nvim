return {
    dir = "/home/marc/nvim-plugins/java-test.nvim",
    -- "mjaruijs/java-test",
    config = function()
        require("java_test").setup({
            testResultPath = "target/surefire-reports/",
        })

        vim.keymap.set("n", "<leader>zk", function()
            require("java_test").show()
        end)

        vim.keymap.set("n", "<leader>zh", function()
            require("java_test").setContent()
        end)
    end,
}
