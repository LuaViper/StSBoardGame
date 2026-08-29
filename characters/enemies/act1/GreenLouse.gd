class_name GreenLouse extends AbstractCharacter

func load_character(node):
	node.load_character("images/monsters/theBottom/louseGreen/skeleton.atlas", 
						"images/monsters/theBottom/louseGreen/skeleton.json", 
						-3)
	node.load_animation("idle")
