extends Node
class_name RainConnector

@export var rain : Rain
@export var particles : GPUParticles2D
@export var ui_rain_timer : Control
@export var sky_shader_controller : SkyShaderController

func _ready() -> void:
	assert(rain, "Rain musn't be null")
	assert(particles, "Particles musn't be null")
	assert(ui_rain_timer, "UI musn't be null")
	await get_tree().process_frame
	
	rain.state_updated.connect(_on_rain_state_updated)
	rain.state_updated.connect(ui_rain_timer._on_rain_state_updated)
	rain.tick_updated.connect(ui_rain_timer._on_rain_tick)
	
	if sky_shader_controller:
		rain.state_updated.connect(sky_shader_controller._on_rain_change_state)
	
	# HACK: not proud of this in any way but fuck it, i want pretty text
	rain.state_updated.emit(rain.current_state)
	rain.tick_updated.emit(rain.time_to_state_switch)
	
func _on_rain_state_updated(new_state: Rain.RainState):
	if new_state==Rain.RainState.RAINY:
		particles.emitting = true
	elif new_state==Rain.RainState.CALM:
		particles.emitting = false
