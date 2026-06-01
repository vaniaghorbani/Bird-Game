extends CharacterBody2D

@onready var jump_sound: AudioStreamPlayer = $jump_sound


const SPEED = 75.0
const JUMP_VELOCITY = -150.0
var game_started:bool = false

func _physics_process(delta: float) -> void:
	# بررسی شروع بازی با زدن اسپیس
	if not game_started:
		if Input.is_action_just_pressed("jump"):  # فرض می‌کنیم اسپیس برای jump هست
			game_started = true
	else:
 # اگه بازی شروع نشده، هیچ چیزی اجرا نشه
		# Add the gravity.
		if not is_on_floor():
			velocity += (get_gravity()/2.5) * delta

		# Handle jump.
		if Input.is_action_just_pressed("jump"):
			velocity.y = JUMP_VELOCITY
			if !jump_sound.is_playing():
				jump_sound.play()

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := 1
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()
