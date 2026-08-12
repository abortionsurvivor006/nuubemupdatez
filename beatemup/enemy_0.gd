extends CharacterBody2D
class_name  BasicEnemy
@onready var sTarget = %Heart1
@onready var AnimTree = $StateMachine/AnimationPlayer/AnimationTree
@onready var A2D = $%Area2D2
@onready var Player = %StatsSystem
@onready var EStatComp = %StatZ
@onready var MyStat = %StatZ.CharacterStats_dict
@onready var PlayerBody = %Player
@onready var Target : Node = null
#StateMachine Code Below
enum States {Idle, Approaching, Chasing, Attack, Cooldown, Hurt}
var state: States = States.Idle




func ChangeState(NewState):
	state = NewState







const  SPEED = 100
#const JUMP_VELOCITY = -400.0
#var TestTimer = Timer.new()
func _ready() -> void:
	pass
	

	


@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:


	if velocity.x:
		$AntPumpkinBaddie.flip_h = velocity.x > 0
	if velocity.x > 0:
		%Hitbox.position.x = 49
	else:
		%Hitbox.position.x = 5



func Idle():
	pass


func Approaching():
	pass
	



func Attack():
	pass 

func Cooldown():
	pass

func Hurt():
	pass


func WalkToPlayer(): 
	var Distance = global_position.distance_to(sTarget.global_position)
	
	if Distance > 5:
		var direction = (sTarget.global_position-global_position).normalized()
		velocity = direction * SPEED
	else:
		velocity = Vector2.ZERO
	move_and_slide()




func _on_tree_entered() -> void:
	pass 


@warning_ignore("unused_parameter")
func _on_area_2d_2_area_entered(area: Area2D) -> void:
	
	var HittableChildren = area.get_parent().get_children()
	Target = area.get_parent()
	
	
	for child in HittableChildren:
		if child.is_in_group("HasStats"):
			Target = child
			break
	
	
	
	ChangeState(States.Attack)
	#GlobalShit.CombatCalc.emit(self, %StatZ.CharacterStats_dict["Damage"], Target)

	
	@warning_ignore("unused_variable")
	var Hitbox = $Area2D2
	var AreaMonitorTimer = Timer.new()
	AreaMonitorTimer.one_shot = true
	AreaMonitorTimer.wait_time = 3
	
	if AreaMonitorTimer.time_left != 0:
		%Area2D2.monitoring = true
		ChangeState(States.Idle)



#func _on_player_player_spawned() -> void:
	#ChangeState(States.Approaching) # Replace with function body.


func _on_timer_timeout() -> void:
	pass # Replace with function body.


func _on_state_machine__controls_player_was_hurt() -> void:
	ChangeState(States.Cooldown) # Replace with function body.




func HitboxOrientationFlippingYAY():
	A2D.position.x = 49
