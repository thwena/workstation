# Managed by Ansible

set -g fish_greeting

set -gx EDITOR vim
set -gx VISUAL vim

if status is-interactive
    zoxide init fish | source
    fzf --fish | source
end

# Thwena Prompt colors
# Jonathan Theme

set fish_color_normal cdd6f4

set fish_color_command 82AAFF

set fish_color_keyword C792EA

set fish_color_param E4E4E4

set fish_color_quote C3E88D

set fish_color_redirection FFCB6B

set fish_color_end F07178

set fish_color_error FF5370

set fish_color_comment 676E95

set fish_color_operator 89DDFF

set fish_color_escape C792EA

set fish_color_autosuggestion 5C6370

set fish_color_search_match --background=313244

set fish_color_selection --background=45475A

set fish_color_match C792EA

set fish_color_valid_path 89DDFF

set fish_color_cwd 89DDFF

set fish_color_cwd_root FF5370

function fish_prompt
    # Python virtual environment
    if set -q VIRTUAL_ENV
        set_color brmagenta
        printf "(%s)\n" (basename "$VIRTUAL_ENV")
    end

    # Username
    set_color 9300F0
    printf "%s" "$USER"

    # @
    set_color normal
    printf "@"

    # Hostname
    set_color 00CFFF
    printf "%s\n" (prompt_hostname)

    # Current directory
    set_color 6CB6FF
    printf "%s" (prompt_pwd)

    # Git branch
    if command git rev-parse --is-inside-work-tree >/dev/null 2>&1
        set_color F4C430
        printf " (%s)" (git branch --show-current 2>/dev/null)
    end

    # Blank line
    echo

    # Prompt
    set_color FF7A00
    printf "~:> "

    set_color normal
end

# --------------------------------------------------------------------
# Navigation
# --------------------------------------------------------------------

abbr -a -- ll 'eza -lah --icons'
abbr -a -- la 'eza -a --icons'
abbr -a -- lt 'eza --tree --icons'

# --------------------------------------------------------------------
# Convenience
# --------------------------------------------------------------------

abbr -a -- cls clear
abbr -a -- v vim

# --------------------------------------------------------------------
# Git
# --------------------------------------------------------------------

abbr -a -- gs 'git status'
abbr -a -- ga 'git add'
abbr -a -- gc 'git commit'
abbr -a -- gp 'git push'
abbr -a -- gl 'git pull'
