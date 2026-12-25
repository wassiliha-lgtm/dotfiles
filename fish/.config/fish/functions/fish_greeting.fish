function fish_greeting
    command -v fastfetch &> /dev/null; or return
    if test -e ~/.cache/fastfetch.jsonc
        fastfetch -c ~/.cache/fastfetch.jsonc
    else
        fastfetch
    end
end
