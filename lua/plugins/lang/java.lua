local util = require("util")

local lock_console = false

local function reopenConsole(closeIfAlreadyOpen)
    local tabs = vim.api.nvim_list_tabpages()
    for _, t in pairs(tabs) do
        local windows = vim.api.nvim_tabpage_list_wins(t)

        for _, w in pairs(windows) do
            local windowBuffer = vim.api.nvim_win_get_buf(w)
            local bufferName = util.getBufferName(windowBuffer)

            if bufferName ~= nil and bufferName == "java-console" then
                if t == vim.api.nvim_get_current_tabpage() then
                    if closeIfAlreadyOpen then
                        lock_console = false
                        vim.cmd([[JavaRunnerToggleLogs]])
                    end
                    return true
                else
                    local consoleHeight = vim.api.nvim_win_get_height(w)
                    vim.cmd([[JavaRunnerToggleLogs]])
                    vim.cmd([[JavaRunnerToggleLogs]])
                    vim.cmd.call("nvim_input('<C-k>')")
                    for _, newWindow in pairs(vim.api.nvim_list_wins()) do
                        local newWindowBuffer = vim.api.nvim_win_get_buf(newWindow)
                        local newBufferName = util.getBufferName(newWindowBuffer)
                        if newBufferName ~= nil and newBufferName == "java-console" then
                            vim.api.nvim_win_set_height(newWindow, consoleHeight)
                        end
                    end
                    return true
                end
            end
        end
    end

    return false
end

return {
    "MJARuijs/nvim-java",
    config = function()
        require("java").setup({
            java_debug_adapter = {
                -- enable = false,
            },
        })
        vim.lsp.enable("jdtls")

        vim.api.nvim_create_autocmd("TabEnter", {
            callback = function()
                if lock_console then
                    reopenConsole(false)
                end
            end,
        })

        vim.keymap.set("n", "<leader>jc", function()
            vim.cmd([[JavaClearLogger]])
        end)

        vim.keymap.set("n", "<leader>jb", function()
            vim.cmd([[JavaBuildBuildWorkspace]])
        end)

        vim.keymap.set("n", "<leader>jC", function()
            vim.cmd([[JavaGetLogger]])
        end)

        vim.keymap.set("n", "<leader>jl", function()
            local consoleFound = reopenConsole(true)
            if not consoleFound then
                vim.cmd([[JavaRunnerToggleLogs]])
            end
        end, { desc = "Toggle Java console" })

        vim.keymap.set("n", "<leader>jL", function()
            lock_console = not lock_console
            local consoleFound = reopenConsole(false)
            if not consoleFound then
                vim.cmd([[JavaRunnerToggleLogs]])
            end
        end, { desc = "Lock Java Console" })

        vim.keymap.set("n", "<leader>jr", function()
            vim.cmd([[JavaRunnerRunMain]])
        end, { desc = "Run program" })

        vim.keymap.set("n", "<leader>jR", function()
            vim.cmd([[JavaRunnerStopMain]])
            vim.cmd([[JavaRunnerRunMain]])
        end, { desc = "Run program" })

        vim.keymap.set("n", "<leader>jq", function()
            vim.cmd([[JavaRunnerStopMain]])
        end, { desc = "Stop program" })

        vim.keymap.set("n", "<leader>jp", function()
            vim.cmd([[JavaProfile]])
        end, { desc = "Open profile UI" })

        -- vim.keymap.set("n", "<leader>jta", function()
        --     vim.cmd([[JavaTestRunAllTests]])
        -- end, { desc = "Run all Test Files" })

        -- vim.keymap.set("n", "<leader>jtc", function()
        --     vim.cmd([[JavaTestRunCurrentClass]])
        -- end, { desc = "Run all tests in current class" })

        vim.keymap.set("n", "<leader>jtm", function()
            vim.cmd([[JavaTestRunCurrentMethod]])
        end, { desc = "Run current test method" })

        -- vim.keymap.set("n", "<leader>jt", "<cmd>JavaTestRunCurrentClass<CR><C-w>j", { desc = "Run Current Test File" })
        -- vim.keymap.set("n", "<leader>jT", "<cmd>JavaTestViewLastReport<CR>", { desc = "View Test Result" })
        -- vim.api.nvim_set_keymap("n", "<leader>jr", "<leader>ft sh run.sh<CR>", {})
        -- vim.keymap.set("n", "<leader>jr", function()
        --   local terminal = require("snacks").terminal
        --   -- terminal:close()
        --   print(terminal.closed)
        --   -- vim.cmd([[<leader>ft]])
        -- end, {})
        vim.lsp.config("jdtls", {
            settings = {
                java = {
                    configuration = {
                        runtimes = {
                            {
                                name = "JavaSE-21",
                                -- path = "/opt/jdk-21",
                                path = vim.fn.expand("/usr/lib/jvm/java-21-openjdk/"),
                                default = true,
                            },
                        },
                    },
                    format = {
                        enabled = true,
                        tabSize = 10,
                    },
                    inlayHints = {
                        parameterNames = {
                            enabled = "none",
                        },
                    },
                },
            },
        })
    end,
    setup = function() end,
}
