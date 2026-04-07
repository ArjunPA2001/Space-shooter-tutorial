extends Area2D

@export var speed: int = 1000

func  _ready() -> void:
	var tween = create_tween()
	tween.tween_property($Sprite2D,'scale',Vector2(1,1),0.2).from(Vector2(0,0))

func _process(delta: float) -> void:
	position += Vector2(0,-1)*speed*delta
