# If not running interactively, don't do anything (leave this at the top of this file)
[[ $- != *i* ]] && return

# Omarchy environment (OMARCHY_PATH + PATH)
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# Omarchy defaults
source "$OMARCHY_PATH/default/bash/rc"

# Personal config
source ~/.config/zsh/secrets-sourcer.zsh
source ~/.aliases.sh

# Tool integrations
complete -C '/usr/local/bin/aws_completer' aws
eval "$(mise activate bash)"

export CLIPSSH_HOST=mrlorentx@forge

# gcloud completion (the CLI itself is a mise tool, already on PATH)
gcloud_root=$(mise where gcloud 2>/dev/null) && [ -f "$gcloud_root/completion.bash.inc" ] && . "$gcloud_root/completion.bash.inc"
unset gcloud_root
