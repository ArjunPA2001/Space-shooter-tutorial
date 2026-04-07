extends Node2D

var meteorScene : PackedScene = load("res://Scenes/meteor.tscn")
var laserScene: PackedScene = load("res://Scenes/laser.tscn")
var number_of_stars = 10

var health: int = 5

func _ready() -> void:
	#set health ui
	get_tree().call_group('ui',"set_health",health)
	#add stars
	var rag := RandomNumberGenerator.new()
	var size:= get_viewport().get_visible_rect().size
	var star := $Stars.get_child(0)
	print(size)
	for i in range(number_of_stars):
		var s = star.duplicate()
		var x_pos = rag.randi_range(0,int(size.x))
		var y_pos = rag.randi_range(0,int(size.y))
		s.position = Vector2(x_pos,y_pos)
		
		var rand_scale = rag.randf_range(0.5,1)
		s.scale = Vector2(rand_scale,rand_scale)
		
		var transparency = rag.randf_range(0.3,0.8)
		s.modulate.a = transparency
		
		s.speed_scale = rag.randf_range(0.5,1.5)
		
		s.play()
		$Stars.add_child(s)

func _on_meteor_timer_timeout() -> void:
	var meteor = meteorScene.instantiate()
	$Meteors.add_child(meteor)
	
	#connect to signal
	meteor.connect('collision',_on_meteor_collision)
	
func _on_meteor_collision():
	health-=1
	get_tree().call_group('ui',"set_health",health)
	if health <= 0:
		get_tree().call_deferred("change_scene_to_file","res://Scenes/game_over.tscn")
	
func _on_player_laser(pos) -> void:
	var laser = laserScene.instantiate()
	laser.position = pos
	$Lasers.add_child(laser)
