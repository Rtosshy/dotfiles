status is-interactive; or return

set -g fish_greeting ""

abbr --add -- v nvim
abbr --add -- emacs 'emacs -nw'
abbr --add -- ls 'eza --icons'
abbr --add -- ll 'eza --icons -lhg --time-style long-iso'
abbr --add -- la 'eza --icons -lhag --time-style long-iso'
abbr --add -- lt 'eza --icons --tree'
abbr --add -- lg lazygit
abbr --add -- grep rg
abbr --add -- cat bat

# Syntax highlight colors
set -g fish_color_command green --bold
set -g fish_color_param white
set -g fish_color_option cyan
set -g fish_color_quote yellow
set -g fish_color_error red --bold
set -g fish_color_autosuggestion brblack
set -g fish_color_valid_path --underline
set -g fish_color_operator magenta
set -g fish_color_escape cyan
set -g fish_color_comment brblack
