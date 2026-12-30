extends Area2D
class_name Item

signal material_get(id)
@export var data: ItemData

func _on_body_entered(body: Node2D) -> void:
	#print(body.get_groups())
	if visible and body.is_in_group("player"):
		visible = false
		material_get.emit(data)
	
