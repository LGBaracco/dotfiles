# Home Manager session variables (GTK/QT theming, PATH, ...).
# HM only ships the POSIX version once programs.fish is off, so translate it.
if type -q babelfish
    set -l f /etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh
    test -r $f; and babelfish <$f | source
end

fish_add_path -g $HOME/.local/bin $HOME/.config/emacs/bin $HOME/.juliaup/bin $HOME/.opencode/bin $HOME/.cargo/bin

set -gx EDITOR nvim
set -gx VISUAL nvim

status is-interactive; or exit

set -g fish_greeting

# ── Aliases ──────────────────────────────────────────────────────────────────
alias ls eza
alias ll 'eza -lah --icons auto'
alias tree 'eza --tree --icons'
# fish 4.x embeds its functions, so zoxide 0.9.8 can't read cd.fish from disk.
# Copy the real cd first (before the alias shadows it); zoxide's init then skips its own copy.
functions --copy cd __zoxide_cd_internal 2>/dev/null
alias cd z # zoxide
alias bat batcat
alias g git
alias gs 'git status'
alias ga 'git add'
alias gc 'git commit'
alias ta 'tmux attach'
alias td 'tmux detach'
alias tk 'tmux kill-session'
alias tK 'tmux kill-server'

alias vi nvim
alias vim nvim
alias neovim nvim
# Off-Nix plugin/tool/parser sync (lua/config/tools.lua); exits 1 on failure
alias packsync 'nvim --headless +PackSync +qa'

# SSHFS mounts: workstation, JURECA (/p → /mnt/jureca), JUPITER (/e → /mnt/jupiter)
alias mws 'sshfs lbaracco@medpc057.ime.kfa-juelich.de:/home/lbaracco /mnt/workpc/ && sshfs lbaracco@medpc057.ime.kfa-juelich.de:/ /mnt/workroot/'
# Clears a stale mount first; dead links fail after ~45s, reconnects give up after 10s
alias mjr 'fusermount3 -uz /mnt/jureca 2>/dev/null; sshfs -o AddressFamily=inet -o IdentityFile=$HOME/.ssh/id_jureca -o follow_symlinks,reconnect,ServerAliveInterval=15,ServerAliveCountMax=3,ConnectTimeout=10 baracco1@jureca.fz-juelich.de:/p /mnt/jureca/'
alias mju 'fusermount3 -uz /mnt/jupiter 2>/dev/null; sshfs -o AddressFamily=inet -o IdentityFile=$HOME/.ssh/id_jupiter -o follow_symlinks,reconnect,ServerAliveInterval=15,ServerAliveCountMax=3,ConnectTimeout=10 baracco1@login.jupiter.fz-juelich.de:/e /mnt/jupiter/'
# SSH tunnel for Jupyter on HPC: tunnel [-p <remote-port>] <node>
function tunnel
    argparse 'p/port=' -- $argv; or return 1
    if test (count $argv) -ne 1
        echo "usage: tunnel [-p <remote-port>] <node>" >&2
        return 1
    end
    set -l port 8888
    set -q _flag_port; and set port $_flag_port
    ssh -4 -i ~/.ssh/id_jureca -N -L 8888:$argv[1]:$port baracco1@jureca.fz-juelich.de
end
# Claude Code read-only Ask mode (agent + Bash hook in ~/.claude)
alias ask 'CLAUDE_ASK_MODE=1 claude --agent ask'

# pi setup for mapping agent
alias pimapper 'PI_CODING_AGENT_DIR=$HOME/Documents/mapping_agent/.pi/agent pi'
# Rebuild shortcuts
alias nfu 'cd ~/nixos && nix flake update --commit-lock-file'
alias nrs 'nh os switch $HOME/nixos#$hostname'
alias nrt 'nh os test $HOME/nixos#$hostname'
alias nrb 'nh os boot $HOME/nixos#$hostname'

# ── Gruvbox dark hard (morhetz/gruvbox bright colours, as ghostty/tmux/starship) ──
set -g fish_color_normal ebdbb2
set -g fish_color_command b8bb26
set -g fish_color_keyword d3869b
set -g fish_color_quote fabd2f
set -g fish_color_redirection 8ec07c
set -g fish_color_end fe8019
set -g fish_color_error fb4934 --bold
set -g fish_color_param ebdbb2
set -g fish_color_comment 928374
set -g fish_color_operator 8ec07c
set -g fish_color_escape fe8019
set -g fish_color_autosuggestion 7c6f64
set -g fish_color_cwd b8bb26
set -g fish_color_cwd_root fb4934
set -g fish_color_option 83a598
set -g fish_color_valid_path --underline
set -g fish_color_selection --background=504945
set -g fish_color_search_match --background=504945
set -g fish_pager_color_prefix b8bb26 --bold
set -g fish_pager_color_completion ebdbb2
set -g fish_pager_color_description 928374
set -g fish_pager_color_progress fb4934 --bold

# ── Tools ────────────────────────────────────────────────────────────────────
type -q zoxide; and zoxide init fish | source
if type -q starship; and test "$TERM" != dumb
    starship init fish | source
end

# opencode
