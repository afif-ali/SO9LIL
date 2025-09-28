extends Node3D

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		$AnimationPlayer.play("cave")

func go_to_cave():
	SceneManager.switch_scene("res://scenes/cave/cave.tscn")
