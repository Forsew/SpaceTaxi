extends Area2D

func _on_body_entered(body):
	if body.name == "Player":
		GameManager.complete_order()
		queue_free() # Точка доставки исчезает после выполнения
