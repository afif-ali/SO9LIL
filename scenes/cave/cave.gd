extends Node3D


var played = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Player" and not played:
		$AnimationPlayer.play("cutscene")
		played = true

var done = false
func _process(delta: float) -> void:
	if $Node.get_child_count() == 0 and not done:
		$AnimationPlayer.play("babiesdead")
		done = true

func _on_area_3d_2_body_entered(body: Node3D) -> void:
	if body.name == "Player" and not done:
		$AnimationPlayer.play("sacrifice")
		done = true
