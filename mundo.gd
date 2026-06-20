extends Node2D

func _on_area_2d_body_entered(body):

	if body.is_in_group("jugador"):

		print("Entrando a Mundo 2")

		get_tree().change_scene_to_file("res://mundo2.tscn")
