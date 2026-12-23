function herdr
    set -lx EDITOR nvim
    set -lx VISUAL nvim
    set -lx GIT_EDITOR nvim
    command herdr $argv
end
