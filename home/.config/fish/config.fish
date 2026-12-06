set -g fish_greeting
fish_add_path -g /opt/homebrew/bin /opt/homebrew/sbin
fish_add_path -ga ~/.local/bin
set -gx EDITOR nano
source ~/.orbstack/shell/init2.fish 2>/dev/null

status is-interactive; or return

# mise needs no line here: Homebrew's mise activates itself in fish
zoxide init fish --cmd cd | source
fzf --fish | source

set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_showuntrackedfiles 1
set -g __fish_git_prompt_showupstream informative
set -g __fish_git_prompt_color cyan
set -g __fish_git_prompt_color_branch cyan --italics

# dotfiles main* ❯   (❯ turns red after a failed command)
function fish_prompt
    set -l last $status
    set -l mark (test $last -eq 0; and echo cyan; or echo red)
    echo -n -s (set_color --bold cyan) (prompt_pwd -D 2) (set_color normal) \
        (fish_git_prompt ' %s') ' ' (set_color --bold $mark) '❯ ' (set_color normal)
end

alias ls 'eza -lh --group-directories-first'
alias lsa 'ls -a'
alias cx 'printf "\e[2J\e[3J\e[H"; and claude --permission-mode bypassPermissions'

abbr g git
abbr gcm 'git commit -m'
abbr gcam 'git commit -a -m'
abbr gcad 'git commit -a --amend'
abbr lzg lazygit
abbr oc opencode
abbr cy 'codex -s danger-full-access -a never'
abbr d docker
abbr n nano
abbr mup 'MISE_MINIMUM_RELEASE_AGE=0 mise up'
abbr bup 'brew upgrade --greedy -y && brew cleanup'
