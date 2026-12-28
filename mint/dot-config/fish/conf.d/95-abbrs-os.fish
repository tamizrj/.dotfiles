# Linux Mint-specific CP alias and clipboard abbreviations

alias mygpp="g++ -std=c++23 -Wall -Wextra -fsanitize=address,undefined -g"
if type -q wl-paste
    abbr pa "wl-paste | ./a.out"
    abbr pi "wl-paste > input.txt"
else if type -q xclip
    abbr pa "xclip -selection clipboard -o | ./a.out"
    abbr pi "xclip -selection clipboard -o > input.txt"
end
