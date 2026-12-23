# safety
alias r='rm -ir'

# listing and grepping
alias lgrep='ll | grep'
# alias ll='gls --color=auto -NFalh'
# alias ls='gls --color=auto -NFh'
alias la='lsd -Fa'
alias ll='lsd -Fal'
alias ls='lsd -F'
alias exa='exa -F --icons'

# frequently edited files
alias edit.aliases='nvim ~/.dotkyl/lib/*aliases.zsh'
alias edit.cm='nvim "$(git rev-parse --show-toplevel)/.git/CLAUDE_COMMIT_MSG"'
alias edit.npmrc='nvim ~/.npmrc'
alias edit.path='nvim ~/.dotkyl/lib/*path.zsh'
alias edit.profile='nvim ~/.zshrc'
alias edit.prompt='nvim ~/.dotkyl/lib/*prompt.zsh'
alias edit.vimrc='nvim ~/.dotkyl/nvim/init.vim'
alias edit.voxtype='nvim ~/"Library/Application Support/voxtype/config.toml"; echo "👉 Run restart.voxtype to apply changes"'
alias unstuck='nvim ~/Documents/unstuck.md'

# switch npmrc
alias npm.coc='cp ~/.npmrc.coc ~/.npmrc'
alias npm.work='cp ~/.npmrc.work ~/.npmrc'

# things i forget
alias cmdfreq='fc -l 1 | awk '\''{CMD[$2]++;count++;}END { for (a in CMD)print CMD[a] " " CMD[a]/count*100 "% " a;}'\'' | grep -v "./" | column -c3 -s " " -t | sort -nr | nl | head -n25'
alias diff2html='pygmentize -f html -O style=colorful,full -l diff -O encoding=utf-8'
alias eject='hdiutil detach'
alias encoding="vim -c 'execute \"silent !echo \" . &fileencoding | q'"
alias ezrsync='rsync -avhC --progress --no-o'
alias flushdns='sudo dscacheutil -flushcache && sudo killall -HUP mDNSResponder && say "flushed DNS"'
alias history='fc -ilD 1'
alias killcam='sudo killall AppleCameraAssistant; sudo killall VDCAssistant'
alias locate='glocate'
alias locip='ifconfig | grep "inet " | grep -v 127.0.0.1 | cut -d " " -f 2 | head -n 1'
alias noderl='env NODE_NO_READLINE=1 rlwrap node'
alias peon='~/.claude/hooks/peon-ping/peon.sh'
alias rm='echo "see also: trash"; rm'
alias rpass='</dev/urandom tr -dc A-Za-z0-9 | head -c 10'
alias updatedb="export LC_ALL='C' && sudo gupdatedb"
alias yqdebug="yq '.' -o json | yq -I2 -P" # parse and reformat yaml. usage: cat file.yaml | yqpipe

# things i just hate typing
alias bat='bat --theme="${BAT_THEME:-Dracula}"'
alias browse='gh repo view --web'
alias cspend='claude-spend'
alias dc='docker compose'
alias dice='rolldice -s'
alias edocker='eval "$(docker-machine env default)"'
alias ghopen='open "https://github.com/$(grep url .git/config | cut -d: -f2 | cut -d. -f1)/tree/$(git rev-parse --abbrev-ref HEAD)"'
alias mm='memo'
alias mma='memo -a'
alias mmd='memo -d'
alias mme='memo -e'
alias mmn='memo -n'
alias ql='qlmanage -p 2>/dev/null'
alias repostats='onefetch -E --no-merges --number-of-authors 5'
alias restart.voxtype='stty -echo; pkill -x voxtype-bin; while pgrep -x voxtype-bin >/dev/null; do sleep 0.25; done; open -a Voxtype; sleep 0.5; while read -t 0 -k -s; do :; done; stty echo'
alias sopr='source ~/.zshrc'
alias t='todolist'
alias tabview='tabview --width max'
alias tcurl='curl --proxy http://127.0.0.1:1234 --insecure' # curl through a locally running thermoptic proxy
alias tree='tree -I "*.pyc|node_modules|__pycache__"'
alias year='gcal $(date +%Y)'

# debugging
alias claude-clean='CLAUDE_CONFIG_DIR=/Users/kyl/.claude-clean claude'
