return {
    "mjaruijs/nvim-coverage",
    version = "*",
    enabled = true,
    config = function()
        require("coverage").setup({
            auto_reload = true, -- reload when the report file changes
            commands = true,
            lang = {
                java = {
                    -- Maven:
                    coverage_file = "target/site/jacoco/jacoco.xml",
                    -- Gradle:
                    -- coverage_file = "build/reports/jacoco/test/jacocoTestReport.xml",
                },
            },
            summary = {
                -- customize the summary pop-up
                -- min_coverage = 80.0, -- minimum coverage threshold (used for highlighting)
            },
            highlights = {
                -- customize highlight groups created by the plugin
                covered = { fg = "#C3E88D" }, -- supports style, fg, bg, sp (see :h highlight-gui)
                uncovered = { fg = "#F07178" },
            },
            signs = {
                -- use your own highlight groups or text markers
                covered = { hl = "CoverageCovered", text = "▎", priority = 200 },
                partial = { hl = "CoveragePartial", text = "▎", priority = 200 },
                uncovered = { hl = "CoverageUncovered", text = "▎", priority = 200 },
            },
        })

        vim.keymap.set("n", "<leader>jts", function()
            require("coverage").load(true)
            require("coverage").summary()
        end)

        vim.keymap.set("n", "<leader>jtC", function()
            -- mvn clean org.jacoco:jacoco-maven-plugin:prepare-agent test org.jacoco:jacoco-maven-plugin:report
            vim.notify("Running tests..")
            vim.fn.jobstart({ "mvn", "clean", "org.jacoco:jacoco-maven-plugin:prepare-agent", "test", "org.jacoco:jacoco-maven-plugin:report" }, {
                on_exit = function(_, code)
                    vim.schedule(function()
                        if code == 0 then
                            require("coverage").load(true)
                            vim.notify("Tests completed")
                        else
                            vim.notify("Tests failed", vim.log.levels.ERROR)
                        end
                    end)
                end,
            })
        end)
    end,
}
