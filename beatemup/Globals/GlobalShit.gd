extends Node
@onready var PlayerStat = $PlayerHandle/Player/StatsSystem
@onready var Enemy01 = $"."

signal CombatCalc(Attacker, Damage, Target, StateTransition)
signal HurtWhatsInMyBox()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CombatCalc.connect(_on_CombatCalc) # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#func _on_CombatCalc():
	pass


func _on_CombatCalc(Attacker, Damage, Target):
	pass
	#Target.CharacterStats_dict["Hp"] -= Damage
	#Target.StateMachineRef



	
