--Startup screen/navigation
return {
  'goolord/alpha-nvim',
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  event = 'VimEnter',
  config = function()
    local alpha = require 'alpha'
    local dashboard = require 'alpha.themes.dashboard'

    _Gopts = {
      position = 'center',
      hl = 'Type',
      wrap = 'overflow',
    }

    local logo = [[
             |\__/,|   (`\     
           _.|o o  |_   ) )
           -(((---(((--------                       |\      _,,,---,,_
                                              ZZZzz /,`.-'`'    -.  ;-;;,_
           ████ ██████           █████       |,4-  ) )-,_. ,\ (  `'-'
          ███████████             █████    '---''(_/--'  `-'\_)
          █████████ ███████████████████ ███   ███████████
         █████████  ███    █████████████ █████ ██████████████
        █████████ ██████████ █████████ █████ █████ ████ █████   
      ███████████ ███    ███ █████████ █████ █████ ████ █████
     ██████  █████████████████████ ████ █████ █████ ████ ██████
      ]]

    local userName = 'Lazy'
    local marginBottom = 0
    local header_hl = {}


    -- Highlight groups configuration for each segment
    local utils = require('alpha.utils')

    local header_val = vim.split(logo, '\n')
    header_hl = utils.charhl_to_bytehl(header_hl, header_val, false)

    dashboard.section.header.opts.hl = header_hl
    dashboard.section.header.val = header_val
    -- Split logo into lines
    local logoLines = {}
    for line in logo:gmatch '[^\r\n]+' do
      table.insert(logoLines, line)
    end

    alpha.setup(dashboard.opts)
  end,
}

