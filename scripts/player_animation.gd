extends AnimatedSprite2D

var controller : PlayerController

const IDLE = &"Idle"
const WALK = &"Walk"

func _ready() -> void:
	if get_parent() is PlayerController:
		controller = get_parent()
		

func _process(delta: float) -> void:
	if not controller:
		return
		
	# player going right, flip the sprite
	if controller.velocity.x>0:
		flip_h = true
	elif controller.velocity.x<0:
		flip_h = false
		
	if controller.velocity.x!=0 or \
	(controller.velocity.x==0 and controller.is_on_wall()):
		play(WALK)
	else:
		play(IDLE)
