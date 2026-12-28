# Adding a dotfiles directory to the path so that we can source files from there
export DOTFILES_REPO_PATH="$HOME/dotfiles"

# Deduplicate PATH entries across login/interactive shells
typeset -U path PATH

# Ensure Homebrew, user local, and /usr/local bin directories are on PATH
if [[ -n "$HOMEBREW_PREFIX" ]]; then
  path=("$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin" $path)
elif [[ -d /opt/homebrew/bin ]]; then
  path=(/opt/homebrew/bin /opt/homebrew/sbin $path)
fi
path=("$HOME/.local/bin" /usr/local/bin $path)

# nvm
export NVM_DIR="$HOME/.nvm"
if [[ -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ]]; then
  source "$HOMEBREW_PREFIX/opt/nvm/nvm.sh"
fi

# TERMINFO: https://gpanders.com/blog/the-definitive-guide-to-using-tmux-256color-on-macos/
export TERMINFO_DIRS=$TERMINFO_DIRS:$HOME/.local/share/terminfo

#Adding Scripts
path+=("$HOME/dotfiles/scripts")

# Adding Android SDK (https://www.revelo.com/blog/how-to-build-an-android-development-environment-without-android-studio)
# export ANDROID_SDK_ROOT="$HOME/Development/Android/sdk"
# export ANDROID_CMD_LINE_TOOLS="$ANDROID_SDK_ROOT/cmdline-tools/latest"
# export ANDROID_PLATFORM_TOOLS="$ANDROID_SDK_ROOT/platform-tools"
# export ANDROID_AVD_HOME="$ANDROID_SDK_ROOT/avd"
# export PATH="$PATH:$ANDROID_CMD_LINE_TOOLS/bin:$ANDROID_SDK_ROOT:$ANDROID_PLATFORM_TOOLS"

# Adding cargo and rust 
# export PATH=$PATH:$HOME/.cargo/bin 

# Adding Go Bin to path
# export GOPATH=$HOME/go
# export GOBIN=$GOPATH/bin
# export PATH=$PATH:$GOBIN


# pnpm
# export PNPM_HOME="$HOME/.pnpm"
# case ":$PATH:" in
#   *":$PNPM_HOME:"*) ;;
#   *) export PATH="$PNPM_HOME:$PATH" ;;
# esac
