---@module 'lazy'
---@type LazySpec
return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  branch = 'main',
  config = function()
    vim.api.nvim_create_autocmd('User', {
      pattern = 'TSUpdate',
      callback = function()
        require('nvim-treesitter.parsers').bicep_params = {
          install_info = {
            url = 'https://github.com/oWretch/tree-sitter-bicep-params',
            revision = 'eac5f4c0b8272ed953017b76800358cb66054997',
            queries = 'queries',
          },
        }
      end,
    })
    vim.treesitter.language.register('bicep_params', 'bicep-params')

    local parsers = { 'bash', 'bicep', 'bicep_params', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' }
    require('nvim-treesitter').install(parsers)

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        local buf, filetype = args.buf, args.match

        local language = vim.treesitter.language.get_lang(filetype)
        if not language then
          return
        end

        if not vim.treesitter.language.add(language) then
          return
        end

        vim.treesitter.start(buf, language)
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
