function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  command yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd <"$tmp"
  [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

is_dark_mode() {
  if [[ "$OSTYPE" == darwin* ]]; then
    [[ $(defaults read -g AppleInterfaceStyle 2>/dev/null) == "Dark" ]]
  else
    [[ "$(cat ~/.cache/color-scheme 2>/dev/null)" == "dark" ]]
  fi
}
p() {
  (
    cd "$HOME/.pi/agent/chat" || exit 1
    command pi "$@"
  )
}
# op() {
#   local cwd="$(pwd)"
#   if [[ $cwd = "$HOME" ]]; then
#     mkdir -p ~/.omp/scratch
#     omp --cwd="$HOME/.omp/scratch" "$@"
#   else
#     omp "$@"
#   fi
# }

# source "$HOME/Documents/AppConf/sing-box/toggle.sh"
