return {
    dir = "/home/marc/nvim-plugins/java-test.nvim",
    -- "mjaruijs/java-test",
    config = function()
        require("java_test").setup({
            testResultPath = "target/surefire-reports/",
        })

        vim.keymap.set("n", "<leader>jT", function()
            require("java_test").toggle()
        end, { desc = "Toggle Java Test Window" })

        vim.keymap.set("n", "<leader>jtc", function()
            local util = require("util")
            local currentFile = util.getBufferName(0)
            if currentFile == nil then
                return
            end

            local testClassName = currentFile:removeSuffix(".java")

            require("java_test").show_spinner()
            vim.fn.jobstart({
                "mvn",
                "clean",
                "org.jacoco:jacoco-maven-plugin:prepare-agent",
                "test",
                "-Dtest=" .. testClassName,
                "org.jacoco:jacoco-maven-plugin:report",
                "-Dlogging.level.nl.inone=error",
                "-Dlogging.level.root=error",
                "-Dspring.main.banner-mode=off",
            }, {
                on_exit = function()
                    vim.schedule(function()
                        require("java_test").load_results()
                        require("coverage").load(true)
                    end)
                end,
            })
        end, { desc = "Test current class" })

        vim.keymap.set("n", "<leader>jtz", function()
            require("java_test").test()
        end)

        vim.keymap.set("n", "<leader>jta", function()
            local util = require("util")
            -- mvn clean org.jacoco:jacoco-maven-plugin:prepare-agent test org.jacoco:jacoco-maven-plugin:report
            require("java_test").show()
            require("java_test").prepare_results()
            vim.notify("Running tests..")
            vim.system({
                "mvn",
                "clean",
                "org.jacoco:jacoco-maven-plugin:prepare-agent",
                "test",
                "org.jacoco:jacoco-maven-plugin:report",
                "-Dlogging.level.nl.inone=error",
                "-Dlogging.level.root=error",
                "-Dspring.main.banner-mode=off",
                "-Dstyle.color=never",
            }, {
                stdout = function(err, data)
                    if data == nil then
                        return
                    end

                    local lines = data:split("\n")
                    for _, line in ipairs(lines) do
                        if line:trim():startsWith("[INFO] Tests run:") or line:trim():startsWith("[ERROR] Tests run:") then
                            vim.schedule(function()
                                local classIndex = string.find(line:trim(), "[^(%-%-)]*$")

                                local className = string.sub(line:trim(), classIndex):trim():removePrefix("in ")
                                require("java_test").load_test_results(className)
                            end)
                        end
                    end
                    -- consoleText = consoleText .. data
                    -- local newLineCount = consoleText:count("\n")
                    -- local lines = consoleText:split("\n")
                    -- for i = previousLineCount + 1, #lines do
                    --     if data:endsWith("\n") then
                    --         vim.schedule(function()
                    --             vim.notify("LINE " .. lines[i])
                    --             -- require("java_test").load_results()
                    --         end)
                    --         if lines[i]:trim():startsWith("[INFO] Tests run:") or lines[i]:trim():startsWith("[ERROR] Tests run:") then
                    --             -- local classIndex = string.find(lines[i]:trim(), "[^s]*$") + 1
                    --             -- local className = string.sub(lines[i]:trim(), classIndex)
                    --             vim.schedule(function()
                    --                 vim.notify("TEST FINISHED: " .. lines[i])
                    --                 -- require("java_test").load_results()
                    --             end)
                    --         end
                    --     end
                    -- end
                    -- previousLineCount = newLineCount
                end,
            }, function()
                vim.schedule(function()
                    -- vim.notify(totalText)
                    -- require("java_test").load_results()
                    require("coverage").load(true)
                end)
            end)
            -- vim.fn.jobstart({
            --     "mvn",
            --     "clean",
            --     "org.jacoco:jacoco-maven-plugin:prepare-agent",
            --     "test",
            --     "org.jacoco:jacoco-maven-plugin:report",
            -- }, {
            --     on_exit = function()
            --         vim.schedule(function()
            --             require("java_test").load_results()
            --             require("coverage").load(true)
            --         end)
            --     end,
            --     stdout_buffered = true,
            --     on_stdout = function(arg)
            --         vim.notify("args: " .. arg)
            --     end,
            -- })
        end, { desc = "Test all files" })
    end,
}
