extends CharacterBody2D

@export var speed: int = 300
var can_shoot: bool = true

signal laser(position)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2(100,500)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = direction*speed
	
	#Shoot input
	if Input.is_action_just_pressed("shoot") and can_shoot:
		$LaserCooldown.start()
		can_shoot = false
		laser.emit($LaserStartPosition.global_position)
		$LaserSound.play()
	
	move_and_slide()


func _on_laser_cooldown_timeout() -> void:
	can_shoot = true
