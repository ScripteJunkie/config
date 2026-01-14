export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

ENABLE_CORRECTION="true"
HISTSIZE=5000 # in-mem
SAVEHIST=100000 # file

plugins=(git colorize pip python brew macos zsh-syntax-highlighting zsh-autosuggestions)

source $ZSH/oh-my-zsh.sh

source $HOME/.config/zsh/.env
source $HOME/.config/zsh/setup.sh
source $HOME/.config/zsh/path.sh
source $HOME/.config/zsh/alias.sh
# source $HOME/.config/zsh/colors.sh

# The next line updates PATH for the Google Cloud SDK.
if [ -f '~/google-cloud-sdk/path.zsh.inc' ]; then . '~/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '~/google-cloud-sdk/completion.zsh.inc' ]; then . '~/google-cloud-sdk/completion.zsh.inc'; fi

clear