# ==============================================
# ================ Oh My Zsh ===================
# ==============================================

# Create a symlink to home directory.
# ln -s ~/repos/dotfiles/.zshrc ~/.zshrc

export ZSH="$HOME/.oh-my-zsh"

plugins=(
    git
    docker
    docker-compose
)

# Zinit will load custom plugins from this folders
ZSH_PLUGIN_DIRS=(
  "$HOME/repos/dotfiles/zsh/plugins"
  "$HOME/repos/dotfiles/histify/zsh/plugins"
)

source $ZSH/oh-my-zsh.sh

# ==============================================
# ================= Homebrew ===================
# ==============================================

export PATH="/Users/cristianlluis/bin:/usr/local/sbin:$PATH"
export HOMEBREW_BUNDLE_DUMP_NO_VSCODE=true

# Needed for hf-brew plugin
HF_BREWFILES=(
    $HOME/repos/dotfiles/Brewfile
    $HOME/repos/dotfiles/histify/brew/Brewfile
    $HOME/repos/dotfiles/histify/brew/Brewfile-sbx
)
BREW_PREFIX=$(brew --prefix)

# ==============================================
# ================== VS Code ===================
# ==============================================

export EDITOR="code"

# ==============================================
# ==================== Git =====================
# ==============================================

export LC_ALL=en_US.UTF-8 # locale - for keeping git cli in english and not in german!
export LANG=en_US.UTF-8
source $HOME/repos/dotfiles/functions/remove_branches.sh
alias gs="git status"
alias gfix="git add -A && git commit --amend --no-edit && git push -f"
alias main="gco master && git pull -p && git remote prune origin"
alias rebase="main && gco - && git rebase master"
alias gba="git --no-pager branch -a"
alias glog="git log --pretty='%C(yellow)%h %C(cyan)%cd %Cblue%aN ⇒%C(auto)%d %Creset%s' --graph --date=format:'%d-%m-%y(%H:%M)'"
alias gloga="git log --pretty='%C(yellow)%h %C(cyan)%cd %Cblue%aN ⇒%C(auto)%d %Creset%s' --graph --date=format:'%d-%m-%y(%H:%M)' --all"
alias hrglog='watch -c -w -t -n 1 "git -c color.ui=always log --pretty=\"%C(yellow)%h %C(cyan)%cd %Cblue%aN ⇒%C(auto)%d %Creset%s\" --graph --date=format:\"%d-%m-%y(%H:%M)\"" ; reset'
alias hrgloga='watch -c -w -t -n 1 "git -c color.ui=always log --pretty=\"%C(yellow)%h %C(cyan)%cd %Cblue%aN ⇒%C(auto)%d %Creset%s\" --graph --date=format:\"%d-%m-%y(%H:%M)\" --all" ; reset'
alias gria='git rebase -i --autosquash'


# ==============================================
# ================ Kubernetes ==================
# ==============================================

alias k=kubectl
alias ks=kubectx
alias kns=kubens

# Needed for hf-teleport plugin
HF_KH_USER=cll
HF_KH_OP_PASSWORD_REF="op://Employee/cll histify Teleport/password"
HF_KH_CLUSTERS=(hf-k8s-test hf-k8s-prod)

# ==============================================
# ============= Virtual Environments ===========
# ==============================================

export PIP_REQUIRE_VIRTUALENV=true
source $HOME/repos/dotfiles/functions/source_env.sh
alias dac='deactivate'

# ==============================================
# ================== Docker ====================
# ==============================================

alias dc="docker-compose"
alias d="docker"
alias rmconts="docker ps -aq | xargs docker rm -f && docker network prune -f"
# for Kevin 🤷🏻‍♀️
alias ambra="docker ps -aq | xargs docker rm -f && docker network prune -f"

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/cris/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions

# ==============================================
# ================== pyenv =====================
# ==============================================

eval "$(pyenv init --path)"

# ==============================================
# =================== fnm ======================
# ==============================================

eval "$(fnm env --use-on-cd)"

# ==============================================
# ================== pnpm ======================
# ==============================================

export COREPACK_ENABLE_AUTO_PIN=0
# export PNPM_HOME="/Users/cris/Library/pnpm"
# case ":$PATH:" in
#   *":$PNPM_HOME:"*) ;;
#   *) export PATH="$PNPM_HOME:$PATH" ;;
# esac

# ==============================================
# ==================crontab ====================
# ==============================================

# use vim for crontab as vscode somehow has issues with it
alias crontab='VISUAL=vim crontab'

# ==============================================
# =================== PDFJS ====================
# ==============================================

export DJANGO_PDFJS_LICENSE_KEY="EN2cV9vPsuEmhSY9XfXW"

# ==============================================
# ================== JAVA 🤷🏻‍♀️ ===================
# ==============================================

export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# ==============================================
# ========== Add custom bin to PATH ============
# ==============================================

export PATH="/Users/cris/repos/dotfiles/bin:$PATH"

# ==============================================
# ========= Starship terminal prompt ===========
# ==============================================

eval "$(starship init zsh)"

# ==============================================
# ================= Postgres ===================
# ==============================================

export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"

# ==============================================
# =================== Zinit ====================
# ==============================================

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust
### End of Zinit's installer chunk

# Load multiple local plugin directories via zinit
for dir in "${ZSH_PLUGIN_DIRS[@]}"; do
  [[ -d "$dir" ]] || continue

  for plugin in "$dir"/*; do
    [[ -d "$plugin" ]] || continue
    zinit light "$plugin"
  done
done

# Replay compdef calls captured while loading zinit plugins.
zinit cdreplay -q

# ==============================================
# ================== Openssh ===================
# ==============================================

export PATH=$(brew --prefix openssh)/bin:$PATH


# ==============================================
# ================ Claude code =================
# ==============================================

export PATH="$HOME/.local/bin:$PATH"

# ==============================================
# ============= Shizzle Funizzle ===============
# ==============================================

# Cliclick paste
cstroke() {
  sleep "${1:-4}" && cliclick -w 5 t:"$(pbpaste)"
}

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# ==============================================
# ========== Karpenter (thx jone ❤️) ===========
# ==============================================

export PATH="$HOME/repos/karpenter/bin:$PATH"

# Docker sandboxes: one command per checkout in ~/sandboxes, with completion
for f in ~/sandboxes/*/bin/sandbox.zsh(N); do source $f; done
