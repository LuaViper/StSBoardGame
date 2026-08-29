class_name AbstractDecision

var _prompt:AbstractPrompt = null

func is_made():
	return false

func is_invalid():
	# expected to return an error message or maybe even a decision-resolving class if invalid
	return false

func will_always_be_invalid():
	# for example, a targeting decision will always be invalid if no valid targets exist
	return false

func create_prompt():
	if(!AssertHelper.Assert(!_prompt,str("AbstractDecision ",self._to_string()," tried to create an AbstractPrompt but one already exists"))):
		return
	
func _to_string():
	return str("AbstractDecision#",self.guid)
