# ~/.config/fish/config.fish, managed by chezmoi; kept in step with ~/.zshrc.
# Shortcuts come from aliases.fish, sourced once PATH is set. Machine-specific or private
# settings go in ~/.config/fish/local.fish (untracked), sourced at the end.

# PATH: each fish_add_path -gPm moves its entry to the front, so the last one added wins.
fish_add_path -gPm ~/.local/bin
test -d ~/bin; and fish_add_path -gPm ~/bin
# Ubuntu's snaps (chezmoi, Neovim), last: its /etc/profile.d adds them for bash and sh only
test -d /snap/bin; and fish_add_path -gPa /snap/bin
if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv fish | source
    fish_add_path -gPm $HOMEBREW_PREFIX/opt/openjdk/bin
    # gnubin contains a 'sed' link to 'gsed', overriding the broken MacOS one
    fish_add_path -gPm $HOMEBREW_PREFIX/opt/gnu-sed/libexec/gnubin
end

# Editor for git, sudoedit and the like: Neovim where installed, else Vim
if command -q nvim
    set -gx EDITOR nvim
else
    set -gx EDITOR vim
end

# Default Python: the data/notebook env defined in ~/Documents/dotfiles/python (uv project).
# Project folders override it via their own .envrc (direnv).
set -gx PYTHON_DEFAULT_ENV ~/.local/share/python-default
fish_add_path -gPm $PYTHON_DEFAULT_ENV/bin
function _pydefault
    UV_PROJECT_ENVIRONMENT=$PYTHON_DEFAULT_ENV uv $argv --project ~/Documents/dotfiles/python
end
function pyadd; _pydefault add $argv; end
function pyrm; _pydefault remove $argv; end
function pysync; _pydefault sync $argv; end
function pyup; _pydefault lock --upgrade; and _pydefault sync; end

test -d ~/pico/pico-sdk; and set -gx PICO_SDK_PATH ~/pico/pico-sdk
test -d ~/.colima; and set -gx DOCKER_HOST "unix://$HOME/.colima/docker.sock"
fish_add_path -gPm (set -q KREW_ROOT; and echo $KREW_ROOT; or echo ~/.krew)/bin

# Homebrew: fewer parallel downloads (default is 2x CPU cores) and a per-connection cap
set -gx HOMEBREW_DOWNLOAD_CONCURRENCY 2
set -gx HOMEBREW_CURLRC ~/.config/homebrew/curlrc

if status is-interactive
    fish_vi_key_bindings
    # Edit the command line in $EDITOR: Ctrl-X Ctrl-E while typing (Alt-E works too)
    bind -M insert ctrl-x,ctrl-e edit_command_buffer

    # Not in MSYS2 on Windows: there it would start one agent per shell
    if not set -q MSYSTEM
        if not set -q SSH_AUTH_SOCK
            ssh-agent -c | source >/dev/null
        end
        if not set -q SSH_AUTH_SOCK
            echo "WARN: Still no \$SSH_AUTH_SOCK, skipping unlock of identities" >&2
        else if not ssh-add -L >/dev/null
            ssh-add
        end
    end

    source ~/.config/fish/aliases.fish
    # direnv hooks itself (Homebrew's vendor_conf.d/direnv.fish)
    # History search: atuin on Ctrl-R, shared with zsh (up-arrow stays plain fish history)
    command -q atuin; and atuin init fish --disable-up-arrow | source
    # Directory jumping: z NAME, zi to pick
    command -q zoxide; and zoxide init fish | source
end

test -r ~/.config/fish/local.fish; and source ~/.config/fish/local.fish
