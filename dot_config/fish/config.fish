source /usr/share/cachyos-fish-config/cachyos-config.fish

# Runtime PATHs; directories only appear after their owning components install.
for p in $HOME/.local/bin $HOME/.cargo/bin $HOME/go/bin $HOME/.bun/bin
    if test -d $p
        set -gx PATH $p $PATH
    end
end
if command -q bun
    set -gx BUN_INSTALL $HOME/.bun
end
if test -S $XDG_RUNTIME_DIR/podman/podman.sock
    set -gx DOCKER_HOST unix://$XDG_RUNTIME_DIR/podman/podman.sock
end

if status is-interactive
    # Starship custom prompt
    command -v starship &>/dev/null && starship init fish | source

    # direnv + zoxide
    command -v direnv &>/dev/null && direnv hook fish | source
    command -v zoxide &>/dev/null && zoxide init fish --cmd cd | source

    # Extra listing abbrs (ls/la/ll/lt already provided by cachyos-fish-config)
    abbr l 'ls'
    abbr lla 'eza -la --color=always --group-directories-first --icons=always'

    # Git abbrs
    abbr gs 'git status'
    abbr ga 'git add .'
    abbr gc 'git commit -am'
    abbr gd 'git diff'
    abbr gl 'git log'
    abbr gp 'git push'
    abbr gpl 'git pull'
    abbr gsw 'git switch'
    abbr gsm 'git switch main'
    abbr gb 'git branch'
    abbr gbd 'git branch -d'
    abbr gco 'git checkout'
    abbr gsh 'git show'
    abbr gst 'git stash'
    abbr gsp 'git stash pop'
    abbr lg 'lazygit'
    # Mark prompt start (OSC 133;A) so foot can jump between prompts
    function mark_prompt_start --on-event fish_prompt
        echo -en "\e]133;A\e\\"
    end
end

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
