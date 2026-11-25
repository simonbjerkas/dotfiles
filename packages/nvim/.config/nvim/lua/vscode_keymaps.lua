-- Loaded only inside VS Code (vscode-neovim). Maps the regular nvim keys to
-- VS Code commands so muscle memory carries over.
local vscode = require 'vscode'
local M = {}

vim.g.clipboard = vim.g.vscode_clipboard

-- which-key doesn't run here: after this delay a lone <leader> opens the menu below
vim.o.timeoutlen = 500

local function map(mode, lhs, cmd, desc, opts)
  vim.keymap.set(mode, lhs, function()
    vscode.action(cmd, opts)
  end, { desc = desc })
end

-- Windows / navigation
map('n', '<C-h>', 'workbench.action.navigateLeft', 'Focus left')
map('n', '<C-j>', 'workbench.action.navigateDown', 'Focus down')
map('n', '<C-k>', 'workbench.action.navigateUp', 'Focus up')
map('n', '<C-l>', 'workbench.action.navigateRight', 'Focus right')
map('n', '-', 'workbench.files.action.showActiveFileInExplorer', 'Reveal file in explorer')

-- LSP
map('n', 'gd', 'editor.action.revealDefinition', 'Goto definition')
map('n', 'grd', 'editor.action.revealDefinition', 'Goto definition')
map('n', 'grD', 'editor.action.revealDeclaration', 'Goto declaration')
map('n', 'grr', 'editor.action.goToReferences', 'Goto references')
map('n', 'gri', 'editor.action.goToImplementation', 'Goto implementation')
map('n', 'grt', 'editor.action.goToTypeDefinition', 'Goto type definition')
map('n', 'grn', 'editor.action.rename', 'Rename')
map({ 'n', 'x' }, 'gra', 'editor.action.quickFix', 'Code action')
map('n', 'gO', 'workbench.action.gotoSymbol', 'Document symbols')
map('n', 'gW', 'workbench.action.showAllSymbols', 'Workspace symbols')

-- Git hunks (gitsigns)
map('n', ']c', 'workbench.action.editor.nextChange', 'Next git change')
map('n', '[c', 'workbench.action.editor.previousChange', 'Previous git change')

-- Leader keys: single source for the keymaps and the which-key style menu.
-- { keys, description, VS Code command or Lua function, opts }
-- opts.args: command args, opts.x: also map in visual mode (same command)
local groups = {
  a = 'agent',
  c = 'code',
  h = 'git hunk',
  s = 'search',
  t = 'toggle',
  x = 'diagnostics',
}

local leader = {
  { 'e', 'Toggle file sidebar', 'workbench.action.toggleSidebarVisibility' },
  { '-', 'Reveal file in explorer', 'workbench.files.action.showActiveFileInExplorer' },
  { ' ', 'Find open editors', 'workbench.action.showAllEditorsByMostRecentlyUsed' },
  { '/', 'Search in buffer', 'actions.find' },
  { 'f', 'Format buffer', 'editor.action.formatDocument' },
  { 'b', 'Toggle breakpoint', 'editor.debug.action.toggleBreakpoint' },
  { 'B', 'Conditional breakpoint', 'editor.debug.action.conditionalBreakpoint' },

  { 'ae', 'Toggle agent chat (this window)', 'workbench.action.toggleAuxiliaryBar' },
  { 'aw', 'Open in Agents window', 'workbench.action.openWorkspaceInAgentsWindow' },

  { 'sf', 'Files', 'workbench.action.quickOpen' },
  { 'sg', 'Grep', 'workbench.action.quickTextSearch' },
  {
    'sw',
    'Current word',
    function()
      vscode.action('workbench.action.findInFiles', { args = { query = vim.fn.expand '<cword>' } })
    end,
  },
  { 'sr', 'Resume search', 'workbench.view.search' },
  { 's.', 'Recent', 'workbench.action.openRecent' },
  { 'sc', 'Commands', 'workbench.action.showCommands' },
  { 'sk', 'Keymaps', 'workbench.action.openGlobalKeybindings' },
  { 'sd', 'Diagnostics', 'workbench.actions.view.problems' },
  { 's/', 'In open files', 'workbench.action.findInFiles', { args = { onlyOpenEditors = true } } },

  { 'hs', 'Stage hunk', 'git.stageSelectedRanges', { x = true } },
  { 'hr', 'Reset hunk', 'git.revertSelectedRanges', { x = true } },
  { 'hu', 'Undo stage hunk', 'git.unstageSelectedRanges', { x = true } },
  { 'hS', 'Stage buffer', 'git.stage' },
  { 'hR', 'Reset buffer', 'git.clean' },
  { 'hp', 'Preview hunk', 'editor.action.dirtydiff.next' },
  { 'hd', 'Diff against index', 'git.openChange' },
  { 'hb', 'Blame', 'git.blame.toggleEditorDecoration' },

  { 'tb', 'Line blame', 'git.blame.toggleEditorDecoration' },
  {
    'th',
    'Inlay hints',
    function()
      local on = vscode.get_config 'editor.inlayHints.enabled' ~= 'off'
      vscode.update_config('editor.inlayHints.enabled', on and 'off' or 'on', 'global')
    end,
  },

  { 'xx', 'Diagnostics', 'workbench.actions.view.problems' },
  { 'xX', 'Buffer diagnostics', 'workbench.actions.view.problems' },
  { 'cs', 'Symbols', 'outline.focus' },
  { 'cl', 'LSP references', 'references-view.findReferences' },
}

local by_keys = {}
for _, m in ipairs(leader) do
  local keys, desc, action, opts = m[1], m[2], m[3], m[4] or {}
  local fn = type(action) == 'function' and action or function()
    vscode.action(action, { args = opts.args })
  end
  by_keys[keys] = fn
  vim.keymap.set('n', '<leader>' .. keys, fn, { desc = desc })
  if opts.x then
    map('x', '<leader>' .. keys, action, desc)
  end
end
map('x', '<leader>f', 'editor.action.formatSelection', 'Format selection')
map('x', '<leader>sw', 'workbench.action.findInFiles', 'Search selection')

-- Called back from the menu (VS Code side) with the chosen key sequence
function M.run(keys)
  local fn = by_keys[keys]
  if fn then
    fn()
  end
end

local function menu_tree()
  local root, sub = {}, {}
  for g, name in pairs(groups) do
    sub[g] = {}
    table.insert(root, { key = g, desc = '+' .. name, children = sub[g] })
  end
  for _, m in ipairs(leader) do
    local keys, desc = m[1], m[2]
    if #keys == 2 and sub[keys:sub(1, 1)] then
      table.insert(sub[keys:sub(1, 1)], { key = keys:sub(2), desc = desc, seq = keys })
    else
      table.insert(root, { key = keys, desc = desc, seq = keys })
    end
  end
  return root
end

local menu_js = [[
const show = (nodes, path) => {
  const label = (k) => (k === ' ' ? 'SPC' : k);
  const qp = vscode.window.createQuickPick();
  qp.title = ['Leader', ...path.map(label)].join(' › ');
  qp.placeholder = 'Press a key (Esc to close)';
  const sorted = [...nodes].sort((a, b) =>
    (!!b.children - !!a.children) || a.key.localeCompare(b.key, 'en', { caseFirst: 'lower' }));
  qp.items = sorted.map((n) => ({ label: label(n.key), description: n.desc, node: n }));
  let done = false;
  const pick = (n) => {
    done = true;
    qp.hide();
    if (n.children) show(n.children, [...path, n.key]);
    else vscode.commands.executeCommand('vscode-neovim.lua',
      `require('vscode_keymaps').run(${JSON.stringify(n.seq)})`);
  };
  qp.onDidChangeValue((v) => {
    if (done || !v) return;
    const n = nodes.find((x) => x.key === v);
    if (n) pick(n);
    else qp.value = '';
  });
  qp.onDidAccept(() => { if (!done && qp.selectedItems[0]) pick(qp.selectedItems[0].node); });
  qp.onDidHide(() => qp.dispose());
  qp.show();
};
show(args.tree, []);
]]

vim.keymap.set('n', '<leader>', function()
  vscode.eval_async(menu_js, { args = { tree = menu_tree() } })
end, { desc = 'Leader menu' })

return M
