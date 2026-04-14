# ~/.bashrc — starkdcc

# ─── prompt ─────────────────────────────────────────
parse_git_branch() {
    git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}
PS1='\[\033[01;34m\]\w\[\033[01;33m\]$(parse_git_branch)\[\033[00m\] $ '

# ─── navigation ────────────────────────────────────
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ll='ls -lah'
alias la='ls -A'

# ─── git ───────────────────────────────────────────
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gc='git commit -m'
alias gca='git commit --amend --no-edit'
alias gp='git push'
alias gpl='git pull'
alias gl='git log --oneline --graph --decorate --all -20'
alias gd='git diff'
alias gds='git diff --staged'
alias co='git checkout'
alias br='git branch'
alias amend='git commit --amend --no-edit'

# ─── python ────────────────────────────────────────
alias py='python'
alias py3='python3'
alias pip-up='python -m pip install --upgrade pip'
alias venv='python -m venv .venv && source .venv/Scripts/activate'
alias freeze='pip freeze > requirements.txt'

# ─── docker ────────────────────────────────────────
alias d='docker'
alias dc='docker compose'
alias dps='docker ps'
alias dpsa='docker ps -a'
alias dl='docker logs -f'

# ─── misc ──────────────────────────────────────────
alias c='clear'
alias reload='source ~/.bashrc'
alias myip='curl -s ifconfig.me'
alias ports='netstat -tulanp'

# ─── env ───────────────────────────────────────────
export EDITOR='code --wait'
export HISTSIZE=10000
export HISTCONTROL=ignoredups:erasedups

# ─── fzf (if installed) ────────────────────────────
[ -f ~/.fzf.bash ] && source ~/.fzf.bash
