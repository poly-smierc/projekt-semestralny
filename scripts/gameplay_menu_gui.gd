extends CanvasLayer

@onready var pause_button : Button = $PauseButton
@onready var pause_menu : Panel = $PauseMenu
@onready var win_panel : Panel = $WinPanel
@onready var lose_panel : Panel = $LosePanel
@onready var level_panel : Panel = $LevelSelect
@onready var quest_label : Label = $QuestsLabel
@onready var nodes : Array[Node] = get_tree().get_nodes_in_group("Items")
@export var house: House 
var item_dict: Dictionary = {}
var house_health: String = ""
enum UI_State {Gameplay,Pause,Win,Lose,LevelSelect}

var current_state : UI_State = UI_State.Gameplay

func win_triggered() -> void:
	change_state(UI_State.Win)

func lose_triggered() -> void:
	change_state(UI_State.Lose)

func _ready() -> void:
	assert(house,"House needs to be connected")
	house.health_update.connect(house_health_update)
	for node: Item in nodes:
		node.material_get.connect(item_found)
		if item_dict.has(node.data.id):
			item_dict[node.data.id] = [item_dict[node.data.id][0],
				item_dict[node.data.id][1]+1,
				item_dict[node.data.id][2]]
		else:
			item_dict[node.data.id] = [0,1,node.data.name]
	print_quest()
	_close_windows()

func house_health_update(data):
	house_health = "\n\nHouse health: {current_health} / {max_health} \n".format(data)
	print(data, house_health)
	print_quest()


func _process(delta: float) -> void:
	if !Input.is_action_just_pressed("escape"):
		return
	if current_state==UI_State.Gameplay:
		change_state(UI_State.Pause)
	elif current_state==UI_State.Pause:
		change_state(UI_State.Gameplay)

func print_quest():
	var text = "Find items:\n" 
	
	for item in item_dict:
		text+= "{2}: {0}/{1}".format(item_dict[item])
	text += house_health
	quest_label.text = text
		
func item_found(data):
	if item_dict.has(data.id):
		item_dict[data.id] = [item_dict[data.id][0]+1,
			item_dict[data.id][1],
			item_dict[data.id][2]]
	#print(item_dict)
	print_quest()
	


func change_state(new_state : UI_State) -> void:
	_close_gui(current_state)
	current_state = new_state
	if new_state == UI_State.Gameplay:
		get_tree().paused = false
	else:
		get_tree().paused = true
	_open_gui(new_state)

func _close_gui(for_state : UI_State) -> void:
	match for_state:
		UI_State.Gameplay:
			pause_button.visible = false
		UI_State.Pause:
			pause_menu.visible = false
		UI_State.Win:
			win_panel.visible = false
		UI_State.Lose:
			lose_panel.visible = false
		UI_State.LevelSelect:
			level_panel.visible = false

func _open_gui(for_state : UI_State) -> void:
	match for_state: 
		UI_State.Gameplay:
			pause_button.visible = true
		UI_State.Pause:
			pause_menu.visible = true
		UI_State.Win:
			win_panel.visible = true
		UI_State.Lose:
			lose_panel.visible = true
		UI_State.LevelSelect:
			level_panel.visible = true

func _close_windows() -> void:
	pause_menu.visible = false
	pause_button.visible = true
	lose_panel.visible = false
	win_panel.visible = false
	level_panel.visible=false

func _on_pause_button_pressed() -> void:
	print("pause")
	change_state(UI_State.Pause)


func _on_resume_button_pressed() -> void:
	print("resume")
	change_state(UI_State.Gameplay)


func _on_retry_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_return_button_pressed() -> void:
	change_state(UI_State.LevelSelect)


func _on_back_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_level_1_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/Level_Tutorial_1.tscn")
