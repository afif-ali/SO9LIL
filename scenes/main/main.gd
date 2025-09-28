extends Node



func _ready() -> void:
	SceneManager.s_switch_scene.connect(
		func(scene:String):
			for i in get_children():
				i.queue_free()
			add_child(load(scene).instantiate())
	)
	
	SceneManager.switch_scene("res://scenes/forest/forest.tscn")
