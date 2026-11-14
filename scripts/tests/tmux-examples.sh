#!/bin/sh
set -eu
TEST_DIR=$(CDPATH= cd -P "$(dirname "$0")" && pwd)
TEST_ROOT=$(CDPATH= cd -P "$TEST_DIR/../.." && pwd)
TEST_TMP=$(mktemp -d /tmp/dfe.XXXXXX)
cleanup() {
    if command -v tmux >/dev/null 2>&1; then tmux -S "$TEST_TMP/s" kill-server 2>/dev/null || :; fi
    rm -rf "$TEST_TMP"
}
trap cleanup EXIT HUP INT TERM
export HOME="$TEST_TMP/home with spaces"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"
export SHELL=/bin/sh
unset TMUX
mkdir -p "$HOME" "$TEST_TMP/repo/packages/tmux" "$TEST_TMP/bin" "$HOME/project with spaces"
# Public-only fixture: explicitly omit every private/ignored package file.
cp -R "$TEST_ROOT/bin" "$TEST_ROOT/scripts" "$TEST_ROOT/manifests" "$TEST_ROOT/themes" "$TEST_TMP/repo/"
cp "$TEST_ROOT/packages/tmux/.stow-local-ignore" "$TEST_ROOT/packages/tmux/README.md" "$TEST_TMP/repo/packages/tmux/"
cp -R "$TEST_ROOT/packages/tmux/examples" "$TEST_TMP/repo/packages/tmux/"
! grep -qx tmux "$TEST_TMP/repo/manifests/common.txt"
"$TEST_TMP/repo/bin/dotfiles" install --package tmux --target "$HOME"
[ ! -e "$HOME/.tmux.conf" ]
[ ! -e "$HOME/examples" ]
[ ! -e "$HOME/README.md" ]
cp "$TEST_TMP/repo/packages/tmux/examples/tmux.conf.example" "$TEST_TMP/repo/packages/tmux/.tmux.conf"
"$TEST_TMP/repo/bin/dotfiles" install --package tmux --target "$HOME"
"$TEST_TMP/repo/bin/dotfiles" install --package tmux --target "$HOME"
"$TEST_TMP/repo/bin/dotfiles" restow --package tmux --target "$HOME"
[ -L "$HOME/.tmux.conf" ]
"$TEST_TMP/repo/bin/dotfiles" uninstall --package tmux --target "$HOME"
printf '%s\n' private > "$HOME/.tmux.conf"
if "$TEST_TMP/repo/bin/dotfiles" install --package tmux --target "$HOME" >/dev/null 2>&1; then exit 1; fi
[ "$(cat "$HOME/.tmux.conf")" = private ]
"$TEST_TMP/repo/bin/dotfiles" install --package tmux --target "$HOME" --backup-conflicts
find "$HOME/.local/state/dotfiles/backups" -name .tmux.conf -exec grep -qx private {} \;
if ! command -v tmux >/dev/null 2>&1; then printf '%s\n' 'SKIP: tmux runtime unavailable'; exit 0; fi
TEST_REAL_TMUX=$(command -v tmux)
export TEST_REAL_TMUX TEST_TMP
cat > "$TEST_TMP/bin/tmux" <<'WRAPPER'
#!/bin/sh
set -eu
case "$1" in
    attach-session|switch-client) printf '%s\n' "$*" >> "$TEST_TMP/connect.log" ;;
    *) unset TMUX; exec "$TEST_REAL_TMUX" -S "$TEST_TMP/s" "$@" ;;
esac
WRAPPER
chmod +x "$TEST_TMP/bin/tmux"
export PATH="$TEST_TMP/bin:$PATH"
tmux -f "$HOME/.tmux.conf" new-session -d -s fixture
launcher="$TEST_ROOT/packages/tmux/examples/session.sh.example"
sh "$launcher" work "$HOME/project with spaces"
[ "$(cat "$TEST_TMP/connect.log")" = 'attach-session -t =work' ]
[ "$(tmux list-windows -t '=work' -F '#{window_name}')" = "$(printf '%s\n' editor shell)" ]
[ "$(tmux display-message -p -t '=work:editor' '#{pane_current_path}')" = "$HOME/project with spaces" ]
tmux list-panes -a -F '#{pane_id}:#{pane_pid}' > "$TEST_TMP/before"
TMUX=fixture sh "$launcher" work "$HOME/project with spaces"
tmux list-panes -a -F '#{pane_id}:#{pane_pid}' > "$TEST_TMP/after"
cmp "$TEST_TMP/before" "$TEST_TMP/after"
[ "$(tail -n 1 "$TEST_TMP/connect.log")" = 'switch-client -t =work' ]
printf '%s\n' 'PASS: public tmux examples and manual install'
