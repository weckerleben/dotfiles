

alias ..="cd .."
alias ...="cd ../.."
alias ll="ls -l"
alias la="ls -la"
alias ~="cd ~"
alias dotfiles='cd $DOTFILES_PATH'

# Git
alias gaa="git add -A"
alias gc='$DOTLY_PATH/bin/dot git commit'
alias gca="git add --all && git commit --amend --no-edit"
alias gco="git fetch --all -p && git checkout"
#alias gd='$DOTLY_PATH/bin/dot git pretty-diff'
alias gs="git fetch --all -p && git status -sb"
alias gf="git fetch --all -p"
alias gps="git push -u"
alias gpsf="git push --force"
alias gpl="git pull --rebase --autostash"
alias gb="git branch"
alias gl='$DOTLY_PATH/bin/dot git pretty-log'
alias gm='git merge'
gd() {
    rm -f .diff

    local paths=("$@")
    [[ ${#paths[@]} -eq 0 ]] && paths=(.)
    
    echo "Write an Odoo style commit message for the following changes:" > .diff
    echo "" >> .diff

    git status -sb -- "${paths[@]}" >> .diff
    echo "===============================" >> .diff

    git add -N -- "${paths[@]}" >/dev/null 2>&1

    git diff -- "${paths[@]}" >> .diff
    echo "===============================" >> .diff
    git diff --cached -- "${paths[@]}" >> .diff
}
alias gac='git add --all && git commit -m'

# Utils
alias k='kill -9'
alias i.='(idea $PWD &>/dev/null &)'
alias c.='(code $PWD &>/dev/null &)'
alias o.='open .'
alias up='dot package update_all'
alias rmch='find . -name "*.pyc" -delete && find . -type d -name "__pycache__" -exec rm -r {} +'

alias edsh='vim /Users/weckerleben/.dotfiles/shell/aliases.sh'
alias runodoo='source /Users/weckerleben/Documents/penguin/odoo/venv/bin/activate && python3 /Users/weckerleben/Documents/penguin/odoo/odoo-bin --config=/Users/weckerleben/Documents/penguin/odoo.conf'
alias run='clear && ./run.sh'

# Function for scaffolding Odoo modules
nm() {
    /Users/weckerleben/Documents/penguin/odoo/odoo-bin scaffold "$1" ./
}

alias gitwe='git config --global user.name "William Eckerleben" && git config --global user.email "wgre2000@gmail.com"'
alias gitda='git config --global user.name "Diana Alvarenga" && git config --global user.email "dianaalvarenga1997@gmail.com"'

updpass() {
  local dbname="$1"
  psql -U postgres -d "$dbname" -c "UPDATE res_users SET password = '\$pbkdf2-sha512\$600000\$B.BcCyEkJKT0PocQotR6jw\$/6MfB1OR3ZWyY3OOlVIHQxERs6TbZd9PS/bJ1q9r13xsloWxDL/5bMItZGJVOyQjTMItwEtd/iuntwMIxbsvww';"
}

getsess() {
  local dbname="$1"
  curl -i -s -X POST http://localhost:8069/web/session/authenticate \
    -H "Content-Type: application/json" \
    -d '{
      "jsonrpc": "2.0",
      "method": "call",
      "params": {
        "db": "'"$dbname"'",
        "login": "dev@penguin.digital",
        "password": "123"
      }
    }' | grep -i "Set-Cookie: session_id" | sed -E 's/Set-Cookie: session_id=([^;]+);.*/\1/i'
}
