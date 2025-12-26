extends Area2D

func _on_body_entered(body):
	if body.name == "Player":
		body.fuel = 100 # Полный бак
		print("Заправлено!")
