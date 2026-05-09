if vim.g.loaded_go_dev == 1 then return end
vim.g.loaded_go_dev = 1
vim.api.nvim_create_user_command("GoInitProject", function() require("go-dev.runner").init_project() end, {})
vim.api.nvim_create_user_command("GoRun", function() require("go-dev.runner").run() end, {})
vim.api.nvim_create_user_command("GoTest", function() require("go-dev.runner").test() end, {})
vim.api.nvim_create_user_command("GoFormat", function() require("go-dev.runner").format() end, {})
