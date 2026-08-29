class_name AbstractGameActionContainer extends AbstractGameAction

var children = []

func do()->void:
	#TODO NEXT: since assert doesn't actually do anything in release builds, write out own
	AssertHelper.Assert(false,"Tried to run do() on an AbstractGameActionContainer instead of an actual action")

func is_done()->bool:
	for action in children:
		if(!action.is_done()):
			return false
	return true

# Semi-private function. Only for use by GameActionManager to step through nested actions. This probably needs a rethink.
func current_action_search()->AbstractGameAction:
	for action in children:
		if(action.current_action_search()):
			return action
	
	return null
		
		
