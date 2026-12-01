extends Control

const RAIN_TEXT = "rain!!!!"
const CALM_TEXT = "no rain :)"

@onready var rain_state := $Panel/VBoxContainer/RainState
@onready var time_left := $Panel/VBoxContainer/TimeLeft

func _format_time(time: int) -> String:
	var minutes = time/60
	var seconds = time % 60
	return "%02d" % minutes + ":%02d" % seconds

func _on_rain_state_updated(state: Rain.RainState):
	rain_state.text = RAIN_TEXT if state==Rain.RainState.RAINY else CALM_TEXT

func _on_rain_tick(time: int) -> void:
	time_left.text = _format_time(time)
