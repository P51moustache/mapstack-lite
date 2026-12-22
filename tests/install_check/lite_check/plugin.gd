@tool
extends EditorPlugin
## Drives MapStack Lite's dock the way a person does, in a fresh project: press Install MapStack Free, press OK on
## the license, then wait until MapStack is installed and turned on. Prints one verdict line, `LITE_CHECK pass: ...`
## or `LITE_CHECK FAIL: ...`, and quits the editor. Run by tools/install_check.sh; never shipped (outside addons/
## in the repository, and the store zip holds addons/mapstack_lite/ only).

const INSTALL_WORDS := "Install MapStack Free"
const SETTLE_S := 5.0  # Lets the editor finish its first scan before the button is pressed.
const POLL_S := 2.0
const LIMIT_S := 900.0  # A 600 MB download on a slow line; the 2026-11-30 run took 117 s.

var _start_ms := 0
var _dock: Node

func _enter_tree() -> void:
	_start_ms = Time.get_ticks_msec()
	get_tree().create_timer(SETTLE_S).timeout.connect(_press_install)

func _press_install() -> void:
	_dock = EditorInterface.get_base_control().find_child("MapStack Lite", true, false)
	if _dock == null:
		_finish(false, "the MapStack Lite dock is not in the editor")
		return
	var main: Button = _dock.get("_main")
	print("LITE_CHECK dock: %s | button: %s (visible %s)" % [_dock.get("_state").text, main.text, main.visible])
	if not main.visible or main.text != INSTALL_WORDS:
		_finish(false, "the dock shows no %s button" % INSTALL_WORDS)
		return
	main.pressed.emit()
	var confirm: ConfirmationDialog = _dock.get("_confirm")
	print("LITE_CHECK license dialog (visible %s): %s" % [confirm.visible, confirm.dialog_text.replace("\n", " ")])
	confirm.get_ok_button().pressed.emit()
	_poll()

func _poll() -> void:
	var seconds := (Time.get_ticks_msec() - _start_ms) / 1000.0
	if EditorInterface.is_plugin_enabled("mapstack"):
		var cfg := ConfigFile.new()
		cfg.load("res://addons/mapstack/plugin.cfg")
		_finish(true, "MapStack Free %s installed and turned on %.0f s after the editor opened"
			% [cfg.get_value("plugin", "version", "?"), seconds])
		return
	if seconds > LIMIT_S:
		_finish(false, "MapStack is still not on after %.0f s; the dock says: %s" % [seconds, _dock.get("_state").text])
		return
	get_tree().create_timer(POLL_S).timeout.connect(_poll)

func _finish(ok: bool, why: String) -> void:
	print("LITE_CHECK ", "pass: " if ok else "FAIL: ", why)
	get_tree().quit(0 if ok else 1)
