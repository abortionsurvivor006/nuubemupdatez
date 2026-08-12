extends Node
@onready var Player = null
@onready var UI = $"../PlayerHandle/Player/UI"
@onready var HitCount = 0
@onready var HitCounter = $"../PlayerHandle/Player/Camera2D/HitCounter"
# Called when the node enters the scene tree for the first time.
signal PlayerSpawned(player)
func _ready() -> void:
	PlayerSpawned.connect(_on_PlayerSpawned)
	
	# Replace with function body.
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass #HitCounter.text = str(HitCount)


func _on_PlayerSpawned(player) -> void:
	Player = player # Replace with function body.
