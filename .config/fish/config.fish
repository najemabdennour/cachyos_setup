source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# Git in brief
alias gs='git status'
alias gd='git diff'
alias gdh='git diff HEAD'
alias ga='git add'
alias gsa='git stage *'
alias gcm='git commit -m'
alias gp='git push'
alias g='git'
alias lg='lazygit'







alias fram='free && sync && sudo sh -c "echo 3 > /proc/sys/vm/drop_caches" && free'
alias fswap='sudo swapoff -av && sudo swapon -v -U $(sudo blkid | grep "swap" | grep "UUID" | tr " " "\n" | grep "^UUID=" | cut -d "=" -f2 | cut -d"\"" -f2 )'
alias fcache='sudo rm -rf ~/.cache/*'

