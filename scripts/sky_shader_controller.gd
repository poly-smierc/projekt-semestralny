extends Node
class_name SkyShaderController

var shader_material : ShaderMaterial

const PROP_NAME = "shader_parameter/transition"
const DURATION = 3.0

func _ready() -> void:
	var parent : CanvasItem = get_parent()
	if parent.material is not ShaderMaterial:
		push_warning("SkyShaderController needs a shader material to work with")
	else:
		if parent.material.get_shader_parameter("transition") == null:
			push_warning("SkyShaderController did not receive the correct shader")
			return
		shader_material = parent.material
		
func _on_rain_change_state(new_state: Rain.RainState) -> void:
	var tween = create_tween()
	var trans_value := 1.0 if new_state==Rain.RainState.RAINY else 0.0
	tween.tween_property(shader_material, PROP_NAME, trans_value, DURATION)
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.play()
