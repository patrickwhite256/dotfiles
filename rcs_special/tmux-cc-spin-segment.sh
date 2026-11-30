# shellcheck shell=bash
# tmux-powerline segment: Claude Code spinner clock.
#
# This segment draws NOTHING. Its job is a side effect: once per status-interval
# it advances the global @cc_spin option to the next braille frame. The
# window-status format (hatcrab-theme.sh) reads @cc_spin to animate windows whose
# @cc_state is "working" (set by ~/.claude/cc-tmux-state.sh).
#
# Why a segment instead of a #() in the format: tmux does not execute a #() found
# inside another #()'s output, and tmux-powerline builds window-status-format as
# #(powerline.sh window-format). A segment runs top-level inside powerline.sh
# every interval, so it's the one reliable per-interval hook. Symlinked into
# ~/.config/tmux-powerline/segments/cc_spin.sh.
#
# Frames live in an array (not a substring) so slicing is index-based and stays
# correct regardless of the shell's locale.

run_segment() {
	# Skip the write entirely when nothing is working — keeps the bar idle-quiet.
	if ! tmux list-windows -a -F '#{@cc_state}' 2>/dev/null | grep -q '^working$'; then
		return 0
	fi
	local frames=(⠋ ⠙ ⠹ ⠸ ⠼ ⠴ ⠦ ⠧ ⠇ ⠏)
	local i=$(( $(date +%s) % ${#frames[@]} ))
	tmux set-option -gq @cc_spin "${frames[$i]}"
	return 0
}
