class_name AbstractGameActionContainer extends AbstractGameAction

var children = []
var reactions:AbstractGameReactionContainer = null

func _init():
	self.description = str("[DNT]AbstractGameActionContainer ",self)

func add_action(action:AbstractGameAction)->void:
	children.append(action)
	action._parent_action=self

func create_reaction_container()->void:
	reactions=AbstractGameReactionContainer.new()
	reactions._parent_action = self

func flatten()->Array:
	#print("Called flatten on ",self.to_string())
	var result = []
	result.append(self)
	for child in children:
		#print("About to call flatten on ",child)
		result.append_array(child.flatten())
	if(self.reactions):
		result.append_array(self.reactions.flatten())
	return result


func do()->void:	
	for action:AbstractGameAction in children:
		if(action.is_skipped_in_action_queue()):
			continue
		else:
			action.do()
			return
	if(reactions):
		if(!reactions.is_skipped_in_action_queue()):
			reactions.do()


func is_done()->bool:
	for action in children:
		if(!action.is_done()):
			return false
	return true
