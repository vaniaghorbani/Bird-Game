extends Camera2D

@export var base_speed: float = 3.0    # سرعت پایه دوربین
@export var catchup_speed: float = 3.0   # شدت دنبال کردن بازیکن (برای lerp)
@export var lose_margin: float = -1.0  # فاصله مجاز عقب افتادن
@onready var killzone: Area2D = $"../../killzone"

var player: Node2D

var game_started:bool = false

func _ready():
	player = get_parent()

func _process(delta):
	if !game_started:
		if Input.is_action_just_pressed("jump"):  # فرض می‌کنیم اسپیس برای jump هست
			game_started = true
	else:
		# دوربین همیشه به سمت جلو حرکت می‌کنه
		global_position.x += base_speed * delta

		# اگر بازیکن جلوتر از دوربین بود، دوربین نرم به سمتش میاد
		if player.global_position.x > global_position.x:
			global_position.x = clamp(player.global_position.x,global_position.x, catchup_speed * delta)
		
		var left_edge = global_position.x - (get_viewport_rect().size.x / 2)
		# اگر بازیکن عقب افتاد → Game Over
		if player.global_position.x < left_edge - lose_margin:
			get_tree().change_scene_to_file("../../killzone")
