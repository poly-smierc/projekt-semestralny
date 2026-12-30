extends HealthComponent
class_name House

#@export var max_health : int = 100
@onready var nodes := get_tree().get_nodes_in_group("Items")
@export var health: int
var first_bracket : int 
var second_bracket : int
var last_bracket : int
var near_house : bool = false
var repair_count : int = 0 
var house_image : Sprite2D 
var label : Label
signal health_update(data)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("house")
	house_image = $Sprite2D
	label = $Label
	_set_health_brackets()
	for node : Item in nodes:
		node.material_get.connect(materials_collected)
func _set_health_brackets():
	health = max_health
	emit_signal("health_update",{"current_health":health,"max_health": max_health})
	first_bracket = floor(max_health * .75)
	second_bracket = floor(max_health * .5)
	last_bracket = floor(max_health * .25)
	
func take_damage(damage: int) -> void:
	health -= damage
	emit_signal("health_update",{"current_health":health,"max_health": max_health})
	_visualize_damage()

func _visualize_damage() -> void:
	if health > first_bracket:
		house_image.rotation_degrees = 0
	elif health > second_bracket:
		house_image.rotation_degrees =90
	elif health > last_bracket:
		house_image.rotation_degrees =180
	elif health > 0:
		house_image.rotation_degrees =270
	else:
		house_image.visible = false
		label.text = ""

func materials_collected(data) -> void:
	#more logic goes here?
	repair_count += 1
	label.text="Repair available!"
	
func _input(ev):
	if ev is InputEventKey  and not ev.echo:
		if Input.is_key_pressed(KEY_K):
			take_damage(25)
		if Input.is_key_pressed(KEY_R) and near_house and house_image.visible and repair_count>0:
			repair_count -= 1
			max_health *=2
			_set_health_brackets()
			#if repair_count <= 0:
			label.text = "Fixed!"

func _on_body_entered(body: Node2D) -> void:
	if repair_count > 0:
		label.text = "Press R to fix"
	near_house = true

func _on_body_exited(body: Node2D) -> void:
	if repair_count <= 0:
		label.text = ""
	near_house = false
