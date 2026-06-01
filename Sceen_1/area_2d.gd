extends Area2D

func _on_body_entered(body: Node2D) -> void:
	print("enter")
	print("scene has to change.")
	get_tree().change_scene_to_file("res://Sceen_1/menu.tscn")



func _on_body_exited(body: Node2D) -> void:
	print("did not enter")
