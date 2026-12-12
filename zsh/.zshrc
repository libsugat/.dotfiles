# Source global definitions
if [ -f /etc/zshrc ]; then
    . /etc/zshrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=100000
SAVEHIST=100000
setopt EXTENDED_HISTORY       # Records timestamps for yearly filtering
setopt HIST_EXPIRE_DUPS_FIRST # Trims duplicates first if the limit is ever hit
setopt HIST_IGNORE_DUPS       # Skips consecutive identical commands
setopt HIST_IGNORE_SPACE      # Commands starting with a space won't be logged
setopt SHARE_HISTORY          # Syncs history across multiple terminal windows

bindkey -e
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/sugat/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

# Vim keybindind for zsh
bindkey -v

# Starship.rs
eval "$(starship init zsh)"


# Fans control alias
alias fan-turbo='sudo bash -c "echo 0 > /sys/devices/platform/asus-nb-wmi/hwmon/hwmon3/pwm1_enable"'
alias fan-auto='sudo bash -c "echo 2 > /sys/devices/platform/asus-nb-wmi/hwmon/hwmon3/pwm1_enable"'
alias fan-show='sudo bash -c "cat /sys/devices/platform/asus-nb-wmi/hwmon/hwmon3/pwm1_enable"'

# Syntax highlighting
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
# Auto Suggestion
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_STRATEGY=(match_prev_cmd history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
ZSH_AUTOSUGGEST_USE_ASYNC=1
ZSH_AUTOSUGGEST_HISTORY_IGNORE="(cd *|rm *|ls *|pkill *)"

bindkey '^I' complete-word
bindkey '^@' autosuggest-accept

source <(fzf --zsh)

# NPM config user space
export PATH="$PATH:$HOME/.local/share/npm-global/bin"

# ---- Yazi setup ----
export EDITOR="nvim"

export LESS="-R"

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ncdu='ncdu --color dark'

export MANPAGER="less -R"

export LESS_TERMCAP_mb=$'\e[1;31m'
export LESS_TERMCAP_md=$'\e[1;36m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_so=$'\e[1;44;33m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;32m'
alias diff='diff --color=always'
