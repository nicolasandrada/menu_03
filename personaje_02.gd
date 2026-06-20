#class_name Personaje
extends CharacterBody2D

var speed = 400
var puntaje = 0

@onready var anim = $AnimatedSprite2D

func _physics_process(delta):

	velocity.y += 1200 * delta

	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = -800

	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		velocity.y = 0

	var dir = Input.get_axis("ui_left", "ui_right")

	velocity.x = dir * speed

	animaciones()

	move_and_slide()

func animaciones():

	if velocity.y < 0:
		anim.play("salto")

	elif velocity.x != 0:
		anim.play("correr")

	else:
		anim.play("quieto")

	if velocity.x > 0:
		anim.flip_h = false

	if velocity.x < 0:
		anim.flip_h = true

func sumar_puntos(puntos):

	puntaje += puntos

	print("Puntaje total: ", puntaje)
