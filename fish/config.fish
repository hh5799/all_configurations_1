if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Auto-start tmux in interactive sessions
if status is-interactive
    and not set -q TMUX
    and [ "$TERM" = alacritty ]
    exec tmux new-session -A -s main
end

alias cls="clear"
alias ll="ls -la"
alias fastfetch="fastfetch --logo-type small"
