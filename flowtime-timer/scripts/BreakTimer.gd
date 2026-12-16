extends Node

var break_length_sec: float = 0.0
var remaining_sec: float = 0.0
var running: bool = false

func start_break(minutes: float) -> void:
	break_length_sec = minutes * 60.0
	remaining_sec = break_length_sec
	running = false
	_update_display()

func _process(delta: float) -> void:
	if running:
		remaining_sec -= delta
		if remaining_sec <= 0.0:
			remaining_sec = 0.0
			running = false
			_finish_break()
		_update_display()

func _update_display() -> void:
	var minutes = int(remaining_sec / 60.0)
	var seconds = int(remaining_sec) % 60
	var frames = int((remaining_sec - int(remaining_sec)) * 60.0)
	var label := get_parent().get_node("BreakTimerLabel") as Label
	label.text = "%03d:%02d.%02d" % [minutes, seconds, frames]

func pause() -> void:
	running = false

func skip() -> void:
	remaining_sec = 0.0
	running = false
	_silent_finish()

func _finish_break() -> void:
	var audio := get_parent().get_node("AudioPlayer") as AudioStreamPlayer
	audio.play()
	var app := get_parent() as Node
	if app.has_method("on_break_finished"):
		app.on_break_finished()

func _silent_finish() -> void:
	var app := get_parent() as Node
	if app.has_method("on_break_finished"):
		app.on_break_finished()

func toggle_pause() -> void:
	running = not running
