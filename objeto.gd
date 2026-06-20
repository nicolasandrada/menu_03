extends Area2D

func _on_body_entered(body):

	if body is Personaje:

		body.sumar_puntos(100)

		print("Obtuviste 100 puntos")

		queue_free()
