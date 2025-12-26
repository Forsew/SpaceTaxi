extends CharacterBody2D

@onready var pivot = $Pivot
@onready var engine_sound = $EngineSound
var thrust_power = 600.0 
var rotation_speed = 3.0 
var fuel = 100.0

func _physics_process(delta):
	if fuel <= 0:
		return
	# Повороты
	var rotation_dir = Input.get_axis("left", "right")
	rotation += rotation_dir * rotation_speed * delta
	
	# Тяга двигателя
	if Input.is_action_pressed("thrust") and fuel > 0:
		# Двигаемся в сторону, куда смотрит "нос" (вверх)
		velocity += Vector2.UP.rotated(rotation) * thrust_power * delta
		fuel -= 5 * delta
	
	# Эффект инерции (сопротивление среды)
	# В космосе почти 0, поэтому затухание очень слабое
	velocity *= 0.995 
	
	# Движение (гравитация планет теперь будет сама менять твою velocity)
	move_and_slide()
	
	# Логика стрелки-указателя
	var target_pos = GameManager.get_target_pos()
	if target_pos != null:
		pivot.visible = true
		# Заставляем ось вращаться в сторону цели
		pivot.look_at(target_pos)
	else:
		pivot.visible = false # Скрываем стрелку, если цели нет
		
	if Input.is_action_pressed("thrust") and fuel > 0:
		if not engine_sound.playing:
			engine_sound.play()
	else:
		engine_sound.stop()
