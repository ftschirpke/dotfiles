# manage ssh and gpg keys
. ~/.config/zsh/evaluate_keys.sh
export GPG_TTY=$(tty)

source $ZDOTDIR/aliases.sh

# path adjustments
source $ZDOTDIR/path_additions.sh

export WLR_RENDERER=vulkan
export XDG_CURRENT_DESKTOP=sway
export PROTON_ENABLE_WAYLAND=1
export PROTON_ENABLE_HDR=1

# only execute right after login
if [[ -z $WAYLAND_DISPLAY ]] && [[ $(tty) = /dev/tty1 ]]
then
    sway --unsupported-gpu
fi
