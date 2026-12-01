# AI Tool Keymaps

All AI tools organized under `<leader>a`

## Sidekick (LazyExtra) - 's' for Sidekick
- `<leader>as` - Toggle Claude Code CLI
- `<leader>aS` - Sidekick Select CLI (capital S)
- `<leader>aP` - Sidekick Prompts (capital P)
- `<leader>ad` - Sidekick Detach Session

## CodeCompanion (Claude Code via ACP) - 'c' for Companion
- `<leader>ac` - CodeCompanion Actions
- `<leader>aC` - CodeCompanion Toggle Chat (capital C)
- `ga` (visual) - Add to CodeCompanion Chat

## Quick Reference
| Key | Tool | Action |
|-----|------|--------|
| `<leader>as` | Sidekick | Toggle Claude Code CLI |
| `<leader>aS` | Sidekick | Select CLI |
| `<leader>aP` | Sidekick | Prompts |
| `<leader>ad` | Sidekick | Detach Session |
| `<leader>ac` | CodeCompanion | Actions |
| `<leader>aC` | CodeCompanion | Toggle Chat |

## Configuration Files
- Sidekick: `lua/plugins/sidekick.lua`
- CodeCompanion: `lua/plugins/codecompanion.lua`, keymaps in `lua/config/keymaps.lua`

## Requirements
- `claude` CLI on `$PATH`
- `pnpm add -g @agentclientprotocol/claude-agent-acp` (CodeCompanion's `claude_code` adapter)
- Auth: reuses the `claude` CLI login (`claude /login`). Optional fallback: `CLAUDE_CODE_OAUTH_TOKEN` from `claude setup-token`, exported in `~/.zsh_secrets`
