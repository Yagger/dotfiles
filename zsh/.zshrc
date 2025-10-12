fpath=($HOME/.zsh_completions $fpath)

source $HOME/.zsh_plugins/powerlevel10k/powerlevel10k.zsh-theme
source ~/.p10k.zsh

export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

bindkey -v
export KEYTIMEOUT=1
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^H' backward-delete-char

#------------------------------------------------------
# Autocompletion
#------------------------------------------------------
autoload -U compinit; compinit
_comp_options+=(globdots)   # include hidden files
setopt MENU_COMPLETE        # Automatically highlight first element of completion menu
setopt AUTO_LIST            # Automatically list choices on ambiguous completion.
zstyle ':completion:*' menu select


# Better History
setopt SHARE_HISTORY        # share history between all sessions
setopt HIST_IGNORE_SPACE    # don't record commands that start with a space
setopt INC_APPEND_HISTORY   # write to $HISTFILE immediately, not just when exiting the shell
setopt HIST_IGNORE_ALL_DUPS # remove old duplicates from history
setopt HIST_VERIFY          # don't execute immediately when picking from history
HISTSIZE=50000              # store more than the default 10_000 entries
SAVEHIST=$HISTSIZE          # and also store all these entries in our $HISTFILE

# Plugins
source <(fzf --zsh)
source $HOME/.zsh_plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $HOME/.zsh_plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
