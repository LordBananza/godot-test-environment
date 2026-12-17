extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -0.0
var upwardsAccel = 0
@onready var wheels: AnimatedSprite2D = $Wheels
@onready var toadsworth: Node3D = $"SubViewport/toadsworth2"
@onready var animation: AnimationPlayer = $"SubViewport/toadsworth2/AnimationPlayer"


func _physics_process(delta: float) -> void:
	# Add the gravity.
	#if not is_on_floor():
	velocity += get_gravity() * delta + Vector2(0, upwardsAccel*delta)
		

	# Handle jump.
	if Input.is_action_pressed("ui_accept") or Input.is_action_pressed("ui_up"):
		#velocity.y = JUMP_VELOCITY
		upwardsAccel = get_gravity().y * -1.2 + 1
	else:
		upwardsAccel = get_gravity().y * -0.7

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		if direction == 1:
			wheels.play("Forward")
			animation.play("Idle")
		else:
			wheels.play("Backward")
			animation.stop()
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		animation.stop()

	move_and_slide()


func _on_wheels_animation_looped() -> void:
	if (velocity.x == 0):
		wheels.stop();
