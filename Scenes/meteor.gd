extends Area2D

@export
var speed: int = 100
var rotation_speed: int = 0

signal collision

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var rag := RandomNumberGenerator.new()
	
	#texture
	var meteor_sprites = [
		"res://graphics/PNG/Meteors/meteorBrown_big1.png",
		"res://graphics/PNG/Meteors/meteorBrown_big2.png",
		"res://graphics/PNG/Meteors/meteorBrown_big3.png",
		"res://graphics/PNG/Meteors/meteorBrown_big4.png",
		"res://graphics/PNG/Meteors/meteorGrey_big1.png",
		"res://graphics/PNG/Meteors/meteorGrey_big2.png",
		"res://graphics/PNG/Meteors/meteorGrey_big3.png",
		"res://graphics/PNG/Meteors/meteorGrey_big4.png",
	]
	$Sprite2D.texture = load(meteor_sprites[rag.randi_range(0,len(meteor_sprites)-1)])
	
	#starting position
	var width = get_viewport_rect().size[0]
	var rand_x = rag.randi_range(0,width)
	var rand_y = rag.randi_range(-150,-50)
	position = Vector2(rand_x,rand_y)
	
	#rotation
	rotation_speed = rag.randi_range(-3,3)
	
func _process(delta: float) -> void:
	position += Vector2(0,1)*speed*delta
	rotation += rotation_speed*delta

func _on_body_entered(_body: Node2D) -> void:
	collision.emit()


func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	queue_free()
