extends Timer
class_name Rain

const DEFAULT_WAIT_TIME = 1.0

## Damage dealt every second by the rain
@export var damage := 1

## Array of intervals of each rain state (by default it starts
## in [enum Rain.RainState.CALM], unless [member Rain.start_with_rain] 
## is set to true)
@export var rain_times := [
	60,
	60
]

## Debug option to start with rainy state (should be set to false)
@export var start_with_rain := false

enum RainState {
	CALM=0,
	RAINY=1
}

var time_to_state_switch : float
var current_state : RainState
var current_phase := 0

signal tick_updated(time: int)
signal calm_tick
signal rain_tick
signal state_updated(new_state: RainState)
signal rain_ended

func _ready() -> void:
	# Ignore the wait time and one shot settings
	assert(len(rain_times)!=0, "There must be at least one rain phase")
	for i in rain_times:
		assert(i>0, "%d cannot be a rain time value" % i)
	
	wait_time = DEFAULT_WAIT_TIME
	one_shot = false
	time_to_state_switch = rain_times[current_phase]
	current_state = RainState.RAINY if start_with_rain else RainState.CALM
	timeout.connect(_timer_tick)
	if start_with_rain:
		push_warning("start_with_rain is set to true!")
	
	

# Purpose: Process every tick of a timer
func _timer_tick() -> void:
	if current_state==RainState.CALM:
		_calm_state()
	elif current_state==RainState.RAINY:
		_rainy_state()
		
	if time_to_state_switch<=0:
		_handle_state_switch()
		state_updated.emit(current_state)
	else:
		time_to_state_switch-=1
	tick_updated.emit(time_to_state_switch)


# Purpose: Logic for calm state
func _calm_state() -> void:
	calm_tick.emit()
	

# Purpose: Logic for rainy state
func _rainy_state() -> void:
	rain_tick.emit()
	var health_components := get_tree().get_nodes_in_group("health")
	for component : HealthComponent in health_components:
		component.take_damage(damage)
		

# Purpose: Handle state switches
func _handle_state_switch() -> void:
	if current_state==RainState.CALM:
		current_state = RainState.RAINY
	elif current_state==RainState.RAINY:
		current_state = RainState.CALM
		
	current_phase+=1
	if current_phase>=len(rain_times):
		stop()
		rain_ended.emit()
	else:
		time_to_state_switch = rain_times[current_phase]
	
