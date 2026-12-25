class_name GameplayLoop extends Node

func _process(delta)->void:
	Globals.dungeon.action_manager.update()
	
