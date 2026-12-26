# OneHalf Light colors for fzf.
# Note: _fzf_wrapper.fish only sets its layout defaults when FZF_DEFAULT_OPTS
# is unset, so they are repeated here to keep the same fzf behavior.
set -gx FZF_DEFAULT_OPTS '--cycle --layout=reverse --border --height=90% --preview-window=wrap --marker="*" --color=bg:#fafafa,fg:#383a42 --color=hl:#0184bc,hl+:#0184bc --color=fg+:#383a42,bg+:#bfceff --color=gutter:#fafafa --color=prompt:#0184bc,spinner:#a626a4,pointer:#50a14f,marker:#e45649 --color=info:#696c77,border:#696c77,header:#696c77'
