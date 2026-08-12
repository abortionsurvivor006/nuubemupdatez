extends Node

 
class_name StatComponent
@export var Name : String
@export var CharacterStats_dict = {"MaxHp": 10, "Hp": 8, "Damage": 1, "DamageMod": 0, "SpeedMod": 0, "Exp.Pts": 0,"Exp.Stored": 0, "Char.Level": 0,"Wpn.Level": 0, "StatusEffect": 0,  }
@export var StateMachineRef : Node 



func LevelCalcs():
	CharacterStats_dict["Exp.Stored"] = CharacterStats_dict["Exp.Stored"] + CharacterStats_dict["Exp.Pts"]

func DamageModUpgrade():
	CharacterStats_dict["Damage"] = CharacterStats_dict["Damage"] + CharacterStats_dict["DamageMod"]

func DamageCalculation():
	CharacterStats_dict["Hp"] - CharacterStats_dict["Damage"]


func HealthCalculation():
	CharacterStats_dict["Hp"] = CharacterStats_dict["MaxHp"]


func _ready() -> void:
	HealthCalculation() 
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
