eval "$(/opt/homebrew/bin/brew shellenv)"

zoxide init fish | source
starship init fish | source
atuin init fish | source

####### Colour Scheme #########
if status --is-interactive
    #eval sh $HOME/.config/base16-shell/scripts/base16-eighties.sh
    fish_config theme choose "Dracula Official"

end

######## Environment ########
set -gx fish_greeting ''

fish_add_path "/usr/local/bin"
fish_add_path "$HOME/.local/bin"
fish_add_path /opt/homebrew/opt/libpq/bin

set -gx EDITOR vim
set -gx SSH_AUTH_SOCK $HOME/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh
set -gx CLOUDSDK_PYTHON_SITEPACKAGES 1

set -gx GAMCFGDIR /Users/miles/GAMConfig

# ASDF configuration code
if test -z $ASDF_DATA_DIR
    set _asdf_shims "$HOME/.asdf/shims"
    source "$HOME/.asdf/plugins/golang/set-env.fish"
else
    set _asdf_shims "$ASDF_DATA_DIR/shims"
    source "$ASDF_DATA_DIR/plugins/golang/set-env.fish"
end

# Do not use fish_add_path (added in Fish 3.2) because it
# potentially changes the order of items in PATH
if not contains $_asdf_shims $PATH
    set -gx --prepend PATH $_asdf_shims
end
set --erase _asdf_shims

######### Aliases #########

alias g "git";
alias k "kubectl";
alias tailscale "/Applications/Tailscale.app/Contents/MacOS/Tailscale";
alias helm-login "gcloud auth application-default print-access-token | helm registry login -u oauth2accesstoken \
           --password-stdin europe-west1-docker.pkg.dev"
alias ls "eza"
alias tfmt "terraform fmt -recursive -diff ."

######### Functions #########

function rf; source ~/.config/fish/config.fish; end
function ef; vim ~/.config/fish/config.fish; rf; end
function ev; vim ~/.vimrc; end
function eg; vim ~/.gitconfig; end
function essh; vim ~/.ssh/config; end
function esr; vim ~/.config/starship.toml; end
function uuid; uuidgen | sed 's/-//g' | tr [:upper:] [:lower:]; end
function approve-dbt -a name;
    atc consoles authorise --gcp-project=NONE --service=NONE --name $name -n dbt --context tooling;
end
function approve-platform -a name;
    cd ~/code/platform;
    atc consoles authorise --name $name --target-env production;
end

