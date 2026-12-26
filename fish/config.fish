# Remove greeting
set fish_greeting ""


# PATH
fish_add_path ~/.local/bin
fish_add_path ~/.cargo/bin 
fish_add_path ~/.composio/composio
source ~/.config/fish/other_aliases/flatpak.fish
source ~/.config/fish/other_aliases/pacman.fish

source ~/.config/fish/other_aliases/ssh_agents.fish
# Aliases
alias ls 'ls --color=auto'
alias ll 'ls -la'

alias l 'ls --color=auto'
alias vi 'nvim '
alias y 'yazi .'
alias pow 'sudo iw dev wifi-tplink set  power_save off'
alias show "iwctl station wifi-tplink show "
alias devices "iwctl device list "
alias ed 'zeditor'
alias discon "iwctl station wlan0 disconnect "
alias vm "MESA_LOADER_DRIVER_OVERRIDE=iris vmware"
alias unfuck "sudo systemctl restart NetworkManager"
alias wifirestart "sudo /home/l0wkey/tools/fix-wifi-restart.sh"
alias fanon "sudo ./tools/isw/isw -b on "
alias fanoff "sudo ./tools/isw/isw -b off "

alias cde "opencode"
alias o "zoxide"

# leetcode thing 
# 1. Use single quotes so $some is evaluated when the command runs
alias lex 'leetcode exec $some'
alias lest 'leetcode test $some'
alias led 'leetcode edit $some'
alias lp 'leetcode p $some'
alias llist 'leetcode list'
alias gridcraft "ai.storyteller.gridcraft"
function lick
    set -gx some $argv[1]
end


# 3. Updated help menu to reflect usage
function lhelp 
    echo "
    Current ID (\$some): $some

    lex   -> leetcode exec \$some -> this will execute it 
    lest  -> leetcode test \$some -> this will test the thing 
    led   -> leetcode edit \$some -> this will let us edit the thing 
    lp    -> leetcode p \$some    -> this will give the info about the problem 
    llist -> leetcode list \$some
    "
end



# alias tkill "tmux kill-session -a"

function watcher 
  while true 
        clear
        echo "Checking Archer status... (Ctrl+C to stop)"
        ping -I wifi-tplink -c 1 8.8.8.8 > /dev/null
        if test $status -eq 0
            echo (set_color green)"Archer: ALIVE" (set_color normal)
        else
            echo (set_color red)"Archer: SLEEPING" (set_color normal)
            notify-send "dead boyyyy "
        end
        sleep 20
    end
end

# Prompt
function fish_prompt
    printf '\033[1;34mIl0Ve@B00b1Es\033[0m:\033[1;34m%s\033[0m$ ' (basename (pwd))
end

eval "$(zoxide init fish)"



set -g ANDROID_HOME $HOME/Android/Sdk
set -g ANDROID_SDK_ROOT $HOME/Android/Sdk
fish_add_path $ANDROID_SDK_ROOT/cmdline-tools/latest/bin
fish_add_path $ANDROID_SDK_ROOT/platform-tools
set -g ANDROID_HOME /opt/android-sdk
set -g ANDROID_SDK_ROOT /opt/android-sdk

# Linear CLI (set LINEAR_API_KEY locally if needed)
fish_add_path ~/.npm-global/bin

# Composio CLI
set --export COMPOSIO_INSTALL_DIR "/home/l0wkey/.composio"
set --export PATH $COMPOSIO_INSTALL_DIR $PATH

# opencode
fish_add_path /home/l0wkey/.opencode/bin

# >>> ESP-IDF EIM PATH >>>
# Added by ESP-IDF extension so the EIM CLI can be launched directly.
if not contains -- "/usr/bin" $PATH
    set -gx PATH "/usr/bin" $PATH
end
# <<< ESP-IDF EIM PATH <<<

thefuck --alias | source

# Nix package manager
if test -e ~/.nix-profile/etc/profile.d/nix.fish
    source ~/.nix-profile/etc/profile.d/nix.fish
end
