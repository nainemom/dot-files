# ── Environment ─────────────────────────────────────────────
typeset -U path                                             # no duplicate PATH entries
path=($HOME/bin $HOME/.local/bin $path)                     # my bin folders first
[[ -f ~/.profile ]] && source ~/.profile                    # local/secret env (not in git)

# ── History ─────────────────────────────────────────────────
HISTFILE=~/.zsh_history HISTSIZE=50000 SAVEHIST=50000
setopt EXTENDED_HISTORY    # save timestamp + duration
setopt SHARE_HISTORY       # share live between terminals, save right away
setopt HIST_IGNORE_DUPS    # skip a command identical to the previous one
setopt HIST_IGNORE_SPACE   # skip commands starting with a space (secrets)
setopt HIST_VERIFY         # !! and !$ show the command before running it

# ── Completion ──────────────────────────────────────────────
unsetopt LIST_BEEP                                     # no beep when Tab lists matches
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'    # case-insensitive Tab
autoload -Uz compinit && compinit

# ── Prompt (robbyrussell theme needs these) ─────────────────
autoload -Uz colors && colors
setopt PROMPT_SUBST

# ── Plugins (antidote) ──────────────────────────────────────
zstyle ':omz:plugins:nvm' lazy yes       # load nvm on first node/npm/nvm use
zstyle ':omz:plugins:nvm' autoload yes   # switch Node version on cd into .nvmrc folders

# Install antidote on first run
if [[ ! -f ~/.antidote/antidote.zsh ]]; then
  git clone --depth=1 https://github.com/mattmc3/antidote.git ~/.antidote
  rm -f ~/.zsh_plugins.zsh   # force a rebuild below
fi

# Rebuilds ~/.zsh_plugins.zsh from this list whenever this file changes
if [[ ! ~/.zsh_plugins.zsh -nt ~/.zshrc ]]; then
  source ~/.antidote/antidote.zsh
  antidote bundle >| ~/.zsh_plugins.zsh <<'EOF'
    ohmyzsh/ohmyzsh path:lib/async_prompt.zsh           # ┐
    ohmyzsh/ohmyzsh path:lib/git.zsh                    # ├ prompt: ➜ folder git:(branch) ✗
    ohmyzsh/ohmyzsh path:themes/robbyrussell.zsh-theme  # ┘
    ohmyzsh/ohmyzsh path:lib/key-bindings.zsh           # Home/End etc.; Up/Down search by typed prefix
    ohmyzsh/ohmyzsh path:plugins/nvm                    # Node version manager
    ohmyzsh/ohmyzsh path:plugins/fancy-ctrl-z           # Ctrl+Z again resumes a suspended program
    ohmyzsh/ohmyzsh path:plugins/timer                  # show each command's duration
    lukechilds/zsh-better-npm-completion                # npm run <Tab> lists package.json scripts
    zdharma-continuum/fast-syntax-highlighting          # color commands as you type
    zsh-users/zsh-autosuggestions                       # gray suggestion from history; → accepts
EOF
fi
source ~/.zsh_plugins.zsh
