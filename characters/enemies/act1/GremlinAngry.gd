class_name GremlinAngry extends AbstractCreature

func load_character(node):
	node.load_character("images/monsters/theBottom/angryGremlin/skeleton.atlas", 
						"images/monsters/theBottom/angryGremlin/skeleton.json", 
						-10)
	node.load_animation("idle")
