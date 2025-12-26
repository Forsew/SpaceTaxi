extends Node

var money = 0
var has_passenger = false
var target_node = null

var delivery_point_scene = preload("res://scenes/DeliveryPoint.tscn")
var passenger_scene = preload("res://scenes/Passenger.tscn")

func _ready():
	# Подождем немного и создадим первого пассажира
	await get_tree().create_timer(1.0).timeout
	spawn_new_passenger()

func spawn_new_passenger():
	# Ищем все планеты в игре
	var planets = get_tree().get_nodes_in_group("planets")
	if planets.size() > 0:
		var random_planet = planets[randi() % planets.size()]
		# Ищем точку спавна внутри планеты
		var spawn_pos = random_planet.get_node("SpawnPoint").global_position
		
		var p = passenger_scene.instantiate()
		p.position = spawn_pos
		get_tree().current_scene.add_child(p)
		set_target(p)

func set_target(node):
	target_node = node

func get_target_pos():
	if is_instance_valid(target_node):
		return target_node.global_position
	return null

func pickup_passenger():
	has_passenger = true
	var point = delivery_point_scene.instantiate()
	# Ставим точку доставки в случайное место (или на другую планету)
	point.position = Vector2(randf_range(-500, 1500), randf_range(-500, 1500))
	get_tree().current_scene.add_child(point)
	set_target(point)

func complete_order():
	money += 100
	has_passenger = false
	print("Заказ выполнен!")
	# Сразу запускаем поиск нового пассажира
	spawn_new_passenger()
