-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
-- vim.keymap.del("n", "<A-h>")
-- vim.api.nvim_set_keymap("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", { noremap = true, silent = true })
-- vim.keymap.del("n", "gd")
-- vim.keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.format()<CR>", { noremap = true, silent = true })
-- vim.keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { noremap = true, silent = true })
-- vim.keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { noremap = true, silent = true })
-- vim.api.nvim_set_keymap("n", "<A-q>", "<cmd><leader>bd<CR>", { noremap = true, silent = true })
-- vim.keymap.del("n", "<leader>ft")
--
local util = require("util")

local lock_terminal = false
-- local explorer = require("lua.plugins.snacks-explorer")

vim.keymap.set("n", "<leader>jc", function()
    vim.cmd([[CoverageLoad]])
    vim.cmd([[CoverageShow]])
end)

local function reopenTerminal(closeIfAlreadyOpen)
    local tabs = vim.api.nvim_list_tabpages()
    for _, t in pairs(tabs) do
        local windows = vim.api.nvim_tabpage_list_wins(t)

        for _, w in pairs(windows) do
            local windowBuffer = vim.api.nvim_win_get_buf(w)
            local bufferName = util.getBufferName(windowBuffer)

            if bufferName ~= nil and bufferName == "bash" then
                if t == vim.api.nvim_get_current_tabpage() then
                    if closeIfAlreadyOpen then
                        lock_terminal = false
                        Snacks.terminal()
                    end
                    return true
                else
                    local consoleHeight = vim.api.nvim_win_get_height(w)
                    Snacks.terminal()
                    Snacks.terminal()
                    vim.cmd.call("nvim_input('<C-k>')")
                    for _, newWindow in pairs(vim.api.nvim_list_wins()) do
                        local newWindowBuffer = vim.api.nvim_win_get_buf(newWindow)
                        local newBufferName = util.getBufferName(newWindowBuffer)
                        if newBufferName ~= nil and newBufferName == "bash" then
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

vim.api.nvim_create_autocmd("TabEnter", {
    callback = function()
        if lock_terminal then
            reopenTerminal(false)
        end
    end,
})

vim.keymap.set("n", "<leader>gG", function()
    Snacks.lazygit({ cwd = LazyVim.root.git() })
end, { desc = "Lazygit (root)" })

vim.keymap.set("n", "<leader>gg", function()
    Snacks.lazygit()
end, { desc = "Lazygit (cwd)" })

vim.keymap.set("n", "<leader>ft", function()
    local terminalFound = reopenTerminal(true)
    if not terminalFound then
        Snacks.terminal()
    end
end, { desc = "Terminal" })

vim.keymap.set("n", "<leader>fT", function()
    lock_terminal = not lock_terminal
    local terminalFound = reopenTerminal(false)
    if not terminalFound then
        Snacks.terminal()
    end
end, { desc = "Lock Terminal" })

vim.keymap.set("n", "<leader>mcc", function()
    Snacks.terminal("mvn clean compile")
end, { desc = "mvn clean compile" })

vim.keymap.set("n", "<leader>mcj", function()
    -- Snacks.terminal("mvn clean compile")
    vim.cmd.call("nvim_input(':!mvn clean compile<CR>')")
    vim.cmd.call("nvim_input(':JavaBuildBuildWorkspace<CR>')")
end, { desc = "mvn clean compile JavaBuildWorkspace" })

vim.keymap.set("n", "<leader>mp", function()
    Snacks.terminal("mvn clean package")
end, { desc = "mvn clean package" })

vim.keymap.set("n", "<leader>mi", function()
    Snacks.terminal("mvn clean install")
end, { desc = "mvn clean install" })

vim.keymap.set({ "n", "t" }, "<c-/>", function()
    Snacks.terminal()
end, { desc = "Terminal (cwd)" })

vim.keymap.set("n", "<leader>E", function()
    Snacks.explorer({ cwd = LazyVim.root(), hidden = true, ignored = true })
end, { desc = "Explorer (Root Dir)" })

vim.keymap.set("n", "<leader>e", function()
    Snacks.explorer({ hidden = true, ignored = true })
end, { desc = "Explorer (Root Dir)" })

vim.api.nvim_set_keymap("n", "<c-d>", "<c-d>zz", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<c-u>", "<c-u>zz", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>dm", "j[mV$]Mjd", { desc = "Delete method under cursor" })

vim.keymap.set("v", "]m", "$]m^zz", { desc = "Jump to next method" })
vim.keymap.set("v", "}M", "$]M^jzz", { desc = "Jump to end of method" })
vim.keymap.set("v", "[m", "^[m^zz", { desc = "Jump to previous method" })
vim.keymap.set("v", "{M", "^[M^zz", { desc = "Jump to end of previous method" })
vim.keymap.set("n", "]m", "$]m^zz", { desc = "Jump to next method" })
vim.keymap.set("n", "}M", "$]M^zz", { desc = "Jump to end of method" })
vim.keymap.set("n", "[m", "^[m^zz", { desc = "Jump to previous method" })
vim.keymap.set("n", "{M", "^[M^zz", { desc = "Jump to end of previous method" })
vim.api.nvim_set_keymap("n", "}C", "]C", { desc = "Jump to end of class" })

vim.keymap.set({ "n", "t" }, "<A-h>", "<cmd>tabprevious<CR>")
vim.keymap.set({ "n", "t" }, "<A-l>", "<cmd>tabnext<CR>")
-- vim.api.nvim_set_keymap("n", "<A-j>", "<cmd>horizontal resize -1<CR>", { noremap = true, silent = true })
-- vim.api.nvim_set_keymap("n", "<A-k>", "<cmd>horizontal resize +1<CR>", { noremap = true, silent = true })
-- vim.api.nvim_set_keymap("n", "<A-l>", "<cmd>vertical resize +1<CR>", { noremap = true, silent = true })

vim.keymap.set({ "n", "t" }, "<A-C-h>", "<cmd>vertical resize -3<CR>")
vim.keymap.set({ "n", "t" }, "<A-C-j>", "<cmd>horizontal resize -3<CR>")
vim.keymap.set({ "n", "t" }, "<A-C-k>", "<cmd>horizontal resize +3<CR>")
vim.keymap.set({ "n", "t" }, "<A-C-l>", "<cmd>vertical resize +3<CR>")

-- vim.api.nvim_set_keymap("n", "<A-C-h>", "<cmd>vertical resize -3<CR>", { noremap = true, silent = true })
-- vim.api.nvim_set_keymap("n", "<A-C-j>", "<cmd>horizontal resize -3<CR>", { noremap = true, silent = true })
-- vim.api.nvim_set_keymap("n", "<A-C-k>", "<cmd>horizontal resize +3<CR>", { noremap = true, silent = true })
-- vim.api.nvim_set_keymap("n", "<A-C-l>", "<cmd>vertical resize +3<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("i", "<C-p>", "<ESC>pa", {})
vim.api.nvim_set_keymap("n", "<C-o>", "i<CR><ESC>O", {})
vim.api.nvim_set_keymap("n", "<C-o>", "i<CR><ESC>O", {})

vim.api.nvim_set_keymap("n", "dz", '"_d^a<BS><right><esc>', { noremap = true, silent = true })
vim.keymap.set("n", "d^", '"_d^', { desc = "Delete to Void" })
vim.keymap.set("n", "d", '"_d', { desc = "Delete to Void" })
vim.keymap.set("n", "d", '"_d', { desc = "Delete to Void" })
vim.keymap.set("v", "p", '"_dP', { desc = "Delete to Void" })
vim.keymap.set("n", "x", '"_x', { desc = "Delete to Void" })
vim.keymap.set("n", "c", "d", { desc = "Cut" })
vim.keymap.set("n", "cc", "dd", { desc = "Cut" })

vim.keymap.set("n", "<leader>ar", ":!ags quit & ags run &<CR>")
vim.keymap.set("n", "<leader>aq", ":!ags quit<CR>")

vim.keymap.set("n", "<A-BS>", "^hv0xi<BS><ESC>j", {})

vim.api.nvim_create_autocmd("User", {
    pattern = "VeryLazy",
    callback = function() end,
})

local ng = require("ng")
vim.keymap.set("n", "<leader>ct", function()
    local buffer_name = vim.api.nvim_buf_get_name(0)
    if string.match(buffer_name, ".html$") then
        ng.goto_component_with_template_file({})
    else
        vim.cmd.call("nvim_input('gg2]c')")
        vim.cmd.call("nvim_input(':lua require(\"ng\").goto_template_for_component({})<CR>')")
    end
end, { desc = "Toggle Component/Template" })

vim.keymap.set("n", "gC", function()
    ng.goto_template_for_component({})
    vim.cmd.call("nvim_input(':lua require(\"telescope.builtin\").lsp_definitions({ reuse_win = true })<CR>')")
    vim.defer_fn(function()
        local bufferId = vim.api.nvim_get_current_buf()
        ng.goto_template_for_component({})
        vim.notify("" .. bufferId)
        vim.api.nvim_buf_delete(bufferId, {})
    end, 200)
    -- 'nvim_input(\':lua require("telescope.builtin").lsp_definitions({ reuse_win = true })<CR>:lua require("ng").goto_template_for_component({})<CR>\')'
    -- ng.goto_component_with_template_file({})
    -- ng.goto_template_for_component({})
    -- vim.cmd.call("nvim_input('')")
    -- vim.cmd.call("nvim_input('gg')")
    -- vim.cmd.call("nvim_input(':lua require(\"ng\").goto_template_for_component({})<CR>')")
    -- local buffer_name = vim.api.nvim_buf_get_name(0)
    -- if string.match(buffer_name, ".html$") then
    --     ng.goto_component_with_template_file({})
    -- else
    --     vim.cmd.call("nvim_input('gg2]c')")
    --     vim.cmd.call("nvim_input(':lua require(\"ng\").goto_template_for_component({})<CR>')")
    -- end
end, { desc = "Go to component template" })

local width = 0
vim.keymap.set("n", "<leader>zt", function()
    local currentWidth = vim.api.nvim_win_get_width(0)
    vim.api.nvim_set_option("winwidth", currentWidth)
    width = currentWidth
    -- print(vim.api.nvim_win_set_width(0, vim.api.nvim_win_get_width(0)))
end)

vim.keymap.set("n", "<leader>za", function()
    local currentWidth = vim.api.nvim_win_get_width(0)
    vim.api.nvim_win_set_width(0, width)
    -- vim.api.nvim_set_option("winwidth", width)
    -- print(vim.api.nvim_win_set_width(0, vim.api.nvim_win_get_width(0)))
end)

vim.keymap.set("n", "<leader>zp", function()
    local win_number = vim.api.nvim_get_current_win()
    local window_options = vim.wo[win_number]
    local all_options = vim.api.nvim_get_all_options_info()
    -- vim.api.nvim_set_option_value()
    local result = ""
    for key, val in pairs(all_options) do
        if val.global_local == false and val.scope == "win" then
            result = result .. "|" .. key .. "=" .. tostring(window_options[key] or "<not set>") .. "\n"
        end
    end
    print(util.table_to_string(all_options))
    print(result)
    print(width)
end)

vim.keymap.set("n", "<leader>zl", function()
    local clients = vim.lsp.get_clients()
    local message = util.table_to_string(clients)
    -- for k, v in pairs(clients) do
    --     message = message .. k .. ": [\n"
    --     -- if type(v) == "string" then
    --     --     message = message .. v
    --     -- end
    --     for k2, v2 in pairs(v) do
    --         -- message = message .. type(v2) .. "\n"
    --         if type(v2) == "string" then
    --             message = message .. "\t{" .. k2 .. " : String(" .. v2 .. "}\n"
    --         else
    --             message = message .. "\t{" .. k2 .. """ : " .. type(v2) .. "}\n"
    --         end
    --     end
    --
    --     message = message .. "\n]\n"
    -- end
    vim.notify(message)
end)

vim.api.nvim_create_autocmd("BufEnter", {
    callback = function()
        vim.keymap.set({ "i" }, "<A-h>", "<Left>", { desc = "Cursor Left" })
        vim.keymap.set({ "i" }, "<A-j>", "<Down>", { desc = "Cursor Down" })
        vim.keymap.set({ "i" }, "<A-k>", "<Up>", { desc = "Cursor Up" })
        vim.keymap.set({ "i" }, "<A-l>", "<Right>", { desc = "Cursor Right" })

        vim.keymap.set({ "i", "v" }, "<C-h>", "<esc><C-w>h", { desc = "Go to the left window" })
        vim.keymap.set({ "i", "v" }, "<C-j>", "<esc><C-w>j", { desc = "Go to the down window" })
        vim.keymap.set({ "i", "v" }, "<C-k>", "<esc><C-w>k", { desc = "Go to the up window" })
        vim.keymap.set({ "i", "v" }, "<C-l>", "<esc><C-w>l", { desc = "Go to the right window" })

        -- vim.keymap.set({ "c", "v" }, "<A-j>", "select_next", { desc = "Go to the down window" })
        -- vim.keymap.set({ "c", "v" }, "<C-k>", "<Up>", { desc = "Go to the up window" })
        -- vim.keymap.set("n", "<leader>bb", "<leader>bbzz", { desc = "Swap buffer and center line" })
    end,
})

local kotlinCmd =
    "/home/marc/.jdks/openjdk-26.0.1/bin/java --enable-native-access=ALL-UNNAMED -javaagent:/home/marc/Software/IntelliJ/lib/idea_rt.jar=46095 -Dfile.encoding=UTF-8 -Dsun.stdout.encoding=UTF-8 -Dsun.stderr.encoding=UTF-8 -classpath /home/marc/Documents/Programming/SpoderEngine/target/classes:/home/marc/.m2/repository/org/jetbrains/kotlin/kotlin-stdlib/2.1.21/kotlin-stdlib-2.1.21.jar:/home/marc/.m2/repository/org/jetbrains/annotations/13.0/annotations-13.0.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl/3.4.1/lwjgl-3.4.1.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-assimp/3.4.1/lwjgl-assimp-3.4.1.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-glfw/3.4.1/lwjgl-glfw-3.4.1.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-openal/3.4.1/lwjgl-openal-3.4.1.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-opengl/3.4.1/lwjgl-opengl-3.4.1.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-stb/3.4.1/lwjgl-stb-3.4.1.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl/3.4.1/lwjgl-3.4.1-natives-linux.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-assimp/3.4.1/lwjgl-assimp-3.4.1-natives-linux.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-glfw/3.4.1/lwjgl-glfw-3.4.1-natives-linux.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-openal/3.4.1/lwjgl-openal-3.4.1-natives-linux.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-opengl/3.4.1/lwjgl-opengl-3.4.1-natives-linux.jar:/home/marc/.m2/repository/org/lwjgl/lwjgl-stb/3.4.1/lwjgl-stb-3.4.1-natives-linux.jar MainKt"

vim.keymap.set("n", "<leader>kt", function()
    require("toggleterm").toggle()
end, {})

vim.keymap.set("n", "<a-r>", function()
    os.execute("mvn clean compile ")
    local terminal = require("toggleterm")
    terminal.exec(kotlinCmd)
end, { desc = "Run kotlin project" })

vim.keymap.set("n", "<leader>zz", function()
    require("window-layout-manager").printState()
end, { desc = "Print window layout states" })

vim.keymap.set("n", "<leader>zm", function()
    for k, v in ipairs(vim.fn.glob("~/.config/nvim/**/*.lua", false, true)) do
        if v ~= "/home/marc/.config/nvim/lua/config/lazy.lua" then
            dofile(v)
        end
    end
end)

-----------------------------------------------------------------------------------------------------
-----------------------------------------------NEOVIDE-----------------------------------------------
-----------------------------------------------------------------------------------------------------

if vim.g.neovide then
    local function copy()
        vim.cmd([[normal! "+y]])
    end
    local function paste()
        vim.api.nvim_paste(vim.fn.getreg("+"), true, -1)
    end

    vim.keymap.set("v", "<S-C-c>", copy, { silent = true, desc = "Copy" })
    -- vim.keymap.set("v", "<C-c>", copy, { silent = true, desc = "Copy" })
    -- vim.keymap.set({ "n", "i", "v", "c", "t" }, "<C-v>", paste, { silent = true, desc = "Paste" })
    vim.keymap.set({ "n", "i", "v", "c", "t" }, "<S-C-v>", paste, { silent = true, desc = "Paste" })

    local base_scale_factor = vim.g.neovide_scale_factor

    vim.api.nvim_set_keymap("n", "<C-=>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1<CR>", { silent = true })
    vim.api.nvim_set_keymap("n", "<C-->", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1<CR>", { silent = true })
    vim.api.nvim_set_keymap("n", "<C-+>", ":lua vim.g.neovide_scale_factor = " .. base_scale_factor .. "<CR>", { silent = true })
end
