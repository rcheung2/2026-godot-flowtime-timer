extends Node

var work_time: float = 0.0
var running: bool = false

func _process(delta: float) -> void:
	if running:
		work_time += delta
		_update_display()

func _update_display() -> void:
	var minutes = int(work_time / 60.0)
	var seconds = int(work_time) % 60
	var frames = int((work_time - int(work_time)) * 60.0)
	var label := get_parent().get_node("WorkTimerLabel") as Label
	label.text = "%03d:%02d.%02d" % [minutes, seconds, frames]

func start() -> void:
	running = true

func pause() -> void:
	running = false

func reset() -> void:
	running = false
	work_time = 0.0
	_update_display()

func stop_and_calculate_break() -> float:
	running = false
	var minutes = work_time / 60.0
	return _calculate_break(minutes)

func _calculate_break(x_minutes: float) -> float:
	return (11.0 / 2340.0) * x_minutes * x_minutes + (193.0 / 2340.0) * x_minutes
