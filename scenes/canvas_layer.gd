extends CanvasLayer

@onready var player = get_node("../Player")
@onready var label = $Label
@onready var game_over_menu = $GameOverMenu

func _ready():
	# Скрываем меню при старте
	game_over_menu.visible = false

func _process(_delta):
	# Обновляем текст (старый код)
	label.text = "Топливо: " + str(int(player.fuel)) + "\n"
	label.text += "Деньги: $" + str(GameManager.money)
	
	# Проверка на Game Over
	if player.fuel <= 0:
		show_game_over()

func show_game_over():
	game_over_menu.visible = true
	# Ставим игру на паузу, чтобы всё замерло
	get_tree().paused = true

# Функция для кнопки перезагрузки
func _on_restart_button_pressed():
	# Снимаем с паузы перед перезагрузкой
	get_tree().paused = false
	# Сбрасываем деньги в менеджере
	GameManager.money = 0
	GameManager.has_passenger = false
	# Перезагружаем текущую сцену
	get_tree().reload_current_scene()
