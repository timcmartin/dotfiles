# Ported from ~/.dotfiles/tmuxinator/purchase.yml
ROOT="$UNISPORKAL/purchase"

# --- Tab: account ---
tab_new purchase
pane_new nvim "nvim"
pane_split right "" term ""

# --- Tab: servers ---
tab_new servers
pane_new rails "echo \"💡 Run 'pnpm dev' here (webpack dev server)\""
pane_split right "" assets "echo \"💡 Run 'gir' here (Rails server)\""
