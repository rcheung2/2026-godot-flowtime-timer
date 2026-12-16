extends Control

enum Mode { WORK, BREAK }
var mode: Mode = Mode.WORK

@onready var work_timer: Node = $WorkTimer
@onready var break_timer: Node = $BreakTimer

func _ready() -> void:
	_update_ui()
	$StartWorkButton.pressed.connect(_on_start_work_pressed)
	$PauseWorkButton.pressed.connect(_on_pause_work_pressed)
	$StopWorkButton.pressed.connect(_on_stop_work_pressed)
	$ResetWorkButton.pressed.connect(_on_reset_work_pressed)

	$StartBreakButton.pressed.connect(_on_start_break_pressed)
	$PauseBreakButton.pressed.connect(_on_pause_break_pressed)
	$SkipBreakButton.pressed.connect(_on_skip_break_pressed)


func _update_ui() -> void:
	var in_work = mode == Mode.WORK

	# --- WORK MODE BUTTONS ---
	if in_work:
		var running = work_timer.running

		$StartWorkButton.visible = not running
		$PauseWorkButton.visible = running
		$ResetWorkButton.visible = true
		$StopWorkButton.visible = true
		$StartBreakButton.visible = false
		$PauseBreakButton.visible = false
		$SkipBreakButton.visible = false
		
		$WorkTimerLabel.visible = true
		$BreakTimerLabel.visible = false
		$WorkLabel.visible = true
		$BreakLabel.visible = false

	# --- BREAK MODE BUTTONS ---
	else:
		var running = break_timer.running

		$StartBreakButton.visible = not running
		$PauseBreakButton.visible = running
		$SkipBreakButton.visible = true

		$StartWorkButton.visible = false
		$PauseWorkButton.visible = false
		$StopWorkButton.visible = false
		$ResetWorkButton.visible = false
		
		$WorkTimerLabel.visible = false
		$BreakTimerLabel.visible = true
		$WorkLabel.visible = false
		$BreakLabel.visible = true

func _on_start_work_pressed() -> void:
	work_timer.start()
	_update_ui()

func _on_pause_work_pressed() -> void:
	work_timer.pause()
	_update_ui()

func _on_stop_work_pressed() -> void:
	var break_minutes: float = work_timer.stop_and_calculate_break()
	mode = Mode.BREAK
	break_timer.start_break(break_minutes)
	_update_ui()

func _on_reset_work_pressed() -> void:
	work_timer.reset()
	_update_ui()

func _on_start_break_pressed() -> void:
	# break already started when work stopped; this can be used to resume if paused
	break_timer.running = true
	_update_ui()

func _on_pause_break_pressed() -> void:
	break_timer.toggle_pause()
	_update_ui()

func _on_skip_break_pressed() -> void:
	break_timer.skip()
	_update_ui()

func on_break_finished() -> void:
	mode = Mode.WORK
	work_timer.reset()
	_update_ui()
