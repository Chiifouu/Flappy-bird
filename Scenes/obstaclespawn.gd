extends Node

class_name obstaclespawn

signal vaisseau_crash
signal point_scored 

var obs1_scene = preload("res://Scenes/obstacle_1.tscn")


@export var obs_speed = -150

@onready var temps = $Temps

func _ready():
	temps.start()

func debut_spawn_obs():
	temps.timeout.connect(spawn_obs)

func spawn_obs():
	var obs = obs1_scene.instantiate() as Obstacle1
	add_child(obs)
	
	var viewport_rect = get_viewport().get_camera_2d().get_viewport_rect()
	obs.position.x = viewport_rect.end.x
	
	var half_height = viewport_rect.size.y / 2
	obs.position.y = randf_range(viewport_rect.size.y * 0.15 - half_height, viewport_rect.size.y * 0.65 - half_height)
	
	obs.vaisseau_entered.connect(on_vaisseau_entered)
	obs.point_scored.connect(on_point_scored)
	obs.set_speed(obs_speed)
	
func on_vaisseau_entered():
	vaisseau_crash.emit()
	stop()

func stop():
	temps.stop()
	for obs in get_children().filter(func (child): return child is Obstacle1):
		(obs as Obstacle1).speed = 0
	
func on_point_scored():
	point_scored.emit()
	

