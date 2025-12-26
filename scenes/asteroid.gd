extends Area2D

var rotation_speed = 1.0

func _ready():
	# Задаем случайный поворот при появлении
	rotation_speed = randf_range(-2.0, 2.0)

func _process(delta):
	# Астероид просто красиво крутится
	rotation += rotation_speed * delta

func _on_body_entered(body):
	if body.name == "Player":
		# Штраф: отнимаем топливо или просто отталкиваем
		body.velocity = (body.global_position - global_position).normalized() * 500
		body.fuel -= 15
		print("Столкновение! Топливо потеряно.")
