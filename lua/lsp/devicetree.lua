return {
  'neovim/nvim-lspconfig',
  opts = function(_, opts)
    local lspconfig = require 'lspconfig'
    local configs = require 'lspconfig.configs'
    local capabilities = vim.lsp.protocol.make_client_capabilities()

    -- Workspace root is the current working directory containing 'zephyr/' and 'app/'
    local workspace_dir = vim.fn.getcwd()
    local zephyr_path = workspace_dir .. '/zephyr'

    if not configs.devicetree_ls then
      configs.devicetree_ls = {
        default_config = {
          cmd = { 'devicetree-language-server', '--stdio' },
          filetypes = { 'dts', 'dtsi' },
          root_dir = lspconfig.util.root_pattern('zephyr', 'flake.nix', '.git', '.'),
          settings = {
            devicetree = {
              defaultIncludePaths = {
                zephyr_path .. '/dts',
                zephyr_path .. '/dts/common',
                zephyr_path .. '/dts/arm',
                zephyr_path .. '/dts/arm64',
                zephyr_path .. '/dts/riscv',
                zephyr_path .. '/dts/vendor',
                zephyr_path .. '/dts/vendor/nordic',
                zephyr_path .. '/include',
              },
              cwd = workspace_dir,
              defaultBindingType = 'Zephyr',
              defaultZephyrBindings = {
                zephyr_path .. '/dts/bindings',
              },
              autoChangeContext = true,
              allowAdhocContexts = true,
              contexts = {
                {
                  -- Ensure this points directly to your board file inside zephyr
                  dtsFile = zephyr_path .. '/boards/seeed/xiao_ble/xiao_ble_nrf52840_sense.dts',
                  compile_commands = workspace_dir .. '/build/compile_commands.json',
                  -- Adjust app.overlay path if it's located inside your 'app/' folder or root
                  overlays = { 
                    workspace_dir .. '/app/app.overlay', -- or workspace_dir .. '/app.overlay' if in root
                  },
                },
              },
            },
          },
          capabilities = capabilities,
        },
      }
    end

    lspconfig.devicetree_ls.setup {
      capabilities = capabilities,
    }
  end,
}
