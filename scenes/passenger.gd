extends Area2D

func _ready():
	GameManager.set_target(self)

func _on_body_entered(body):
	if body.name == "Player":
		# Создаем временный звук, чтобы он не удалился вместе с пассажиром
		var audio = AudioStreamPlayer.new()
		audio.stream = load("res://assets/cashier-with-money.wav")
		get_tree().current_scene.add_child(audio)
		audio.play()
		
		GameManager.pickup_passenger()
		queue_free()
