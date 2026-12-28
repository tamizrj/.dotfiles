# fish abbreviations and alii

# general
alias c=clear
alias v=nvim
alias so="exec fish"

# git
abbr -a g git
abbr -a gs git status
abbr -a ga git add
abbr -a gaa git add -A
abbr -a gps git push
abbr -a gpl git pull
abbr -a gcm --set-cursor "git commit -m \"%\""
abbr -a gsw git switch
abbr -a gl git log
abbr -a gr git restore
abbr -a gd git diff

# CP
if test (uname) = Darwin
    # ASan is currently buggy on macOS
    alias mygpp="g++ -std=c++23 -Wall -Wextra -fsanitize=undefined -g"
    abbr pa "pbpaste | ./a.out"
    abbr pi "pbpaste > input.txt"
else
    alias mygpp="g++ -std=c++23 -Wall -Wextra -fsanitize=address,undefined -g"
    if type -q wl-paste
        abbr pa "wl-paste | ./a.out"
        abbr pi "wl-paste > input.txt"
    else if type -q xclip
        abbr pa "xclip -selection clipboard -o | ./a.out"
        abbr pi "xclip -selection clipboard -o > input.txt"
    end
end
abbr -a --position anywhere --command ./a.out I "< input.txt"
abbr ai "./a.out < input.txt"
