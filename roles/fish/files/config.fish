set fish_greeting ""


if status is-login
    # Is login shell only
end

function bell_on_error --on-event fish_postexec
    test $status -ne 0; and printf '\a'
end

if status is-interactive
    # Commands to run in interactive sessions can go here
    starship init fish | source

    # source "$HOME/opt/fzf/shell/key-bindings.fish"

    fish_config theme choose tokyonight_storm

    set --erase --universal fish_key_bindings

    direnv hook fish | source

    abbr --add v nvim
    abbr --add gp "git pull"
    abbr --add gP "git push"
    abbr --add gc "git commit --verbose --interactive --patch"
    abbr --add gcm --set-cursor "git commit -m \"%\""
    abbr --add ga "git add -ip"

    abbr --add gg lazygit

    bind \cH backward-kill-word


    # if builtin type /usr/local/bin/aws 1>/dev/null 2>/dev/null; then
    #     complete -C '/usr/local/bin/aws_completer' aws
    # fi
    #
    # if builtin type /usr/bin/kubectl 1>/dev/null 2>/dev/null; then
    #     source <(/usr/bin/kubectl completion fish)
    # fi
    #
    #
    # if builtin type /usr/bin/flutter 1>/dev/null 2>/dev/null; then
    #     source <(/usr/bin/flutter fish-completion)
    # fi
    #
    # if builtin type /usr/bin/terraform 1> /dev/null 2> /dev/null; then
    #     complete -o nospace -C /usr/bin/terraform terraform
    # fi
    #
    #
    # if builtin type /usr/bin/atlas 1>/dev/null 2>/dev/null; then
    #     source <(/usr/bin/atlas completion fish)
    # fi


    # if builtin type docker 1>/dev/null 2>/dev/null
    #     docker completion fish | source
    # end

    # if builtin type /usr/bin/go-task 1>/dev/null 2>/dev/null
    #     /usr/bin/go-task --completion fish | source
    # end
    #

    if builtin type /usr/bin/mise 1> /dev/null 2> /dev/null
        /usr/bin/mise activate fish | source
    end

    if builtin type /usr/bin/fzf 1> /dev/null 2> /dev/null
        /usr/bin/fzf --fish | source
    end

    if builtin type /usr/bin/mlr 1> /dev/null 2> /dev/null
        function csv2json
            command mlr --icsv --ojson -S $argv cat
        end
        function tsv2json
            command mlr --icsv --ifs tab --ojson -S $argv cat
        end
    end

    # if builtin type /usr/bin/atuin 1> /dev/null 2> /dev/null
    #     /usr/bin/atuin init fish  --disable-up-arrow | source
    # end
end
