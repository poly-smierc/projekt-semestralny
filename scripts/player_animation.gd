extends AnimatedSprite2D

var controller : PlayerController

const IDLE = &"Idle"
const WALK = &"Walk"
const VELOCITY_THRESHOLD = 100.0

func _ready() -> void:
	if get_parent() is PlayerController:
		controller = get_parent()
		

# Purpose: Quicker animation canceling condition
func _is_moving() -> bool:
	var velocity_value = abs(controller.velocity.x)-VELOCITY_THRESHOLD
	return velocity_value>0 or (velocity_value<=0 and controller.is_on_wall())

func _process(delta: float) -> void:
	if not controller:
		return
		
	# player going right, flip the sprite
	if controller.velocity.x>0:
		flip_h = true
	elif controller.velocity.x<0:
		flip_h = false
		
	if _is_moving():
		play(WALK)
	else:
		play(IDLE)
