extends CharacterBody2D

var jump_power = 500

func hurt():
	$AnimatedSprite2D.play("hurt")

func _process(delta: float) -> void:
	self.velocity.y += get_gravity().y * delta
	
	if is_on_floor():
		$AnimatedSprite2D.play("default")
	
	if(Input.is_action_just_pressed("jump")):
		self.velocity.y = -jump_power
		$AnimatedSprite2D.play("jump")
	move_and_slide()
