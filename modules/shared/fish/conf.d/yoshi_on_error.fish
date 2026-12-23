function yoshi_on_error --on-event fish_postexec
    set -l last_status $status
    test $last_status -eq 0; and return
    set -q WEZTERM_PANE; or return
    command -q base64; or return

    set -l nonce (printf '%s-%s' (date +%s) (random))
    set -l encoded (printf '%s' "$nonce" | base64 | string collect)

    if set -q TMUX
        printf '\ePtmux;\e\e]1337;SetUserVar=YOSHI_ERROR=%s\a\e\\' "$encoded"
    else
        printf '\e]1337;SetUserVar=YOSHI_ERROR=%s\a' "$encoded"
    end
end
