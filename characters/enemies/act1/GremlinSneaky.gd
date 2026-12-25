class_name GremlinSneaky extends AbstractCreature

func load_character(node):
	node.load_character("images/monsters/theBottom/thiefGremlin/skeleton.atlas", 
						"images/monsters/theBottom/thiefGremlin/skeleton.json", 
						-18)
	node.load_animation("animation")
