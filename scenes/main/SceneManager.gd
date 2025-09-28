extends Node


signal s_switch_scene(scene:String)

func switch_scene(scene:String):
	s_switch_scene.emit(scene)
