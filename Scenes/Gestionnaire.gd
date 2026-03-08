extends Node

@onready var vaisseau = $"../Vaisseau" as Vaisseau
@onready var obstaclespawn = $"../obstaclespawn" as obstaclespawn
@onready var ground = $"../Ground" as Ground
@onready var interface = $"../Interface"


var points = 0 

func _ready():
	vaisseau.game_start.connect(on_game_start)
	ground.vaisseau_crash.connect(end_game)
	obstaclespawn.vaisseau_crash.connect(end_game)
	obstaclespawn.point_scored.connect(on_point_scored)

func on_game_start():
	obstaclespawn.debut_spawn_obs()
	
func end_game():
	ground.stop()
	vaisseau.mort()
	obstaclespawn.stop()
	interface.on_game_over()
	
func on_point_scored():
	points += 1
	interface.update_points(points)
	
	
