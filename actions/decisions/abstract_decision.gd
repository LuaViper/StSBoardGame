class_name AbstractDecision

var _prompt:AbstractPrompt = null

func is_made():
	return false

func is_valid():
	# expected to return an error message or maybe even a decision-resolving class if invalid
	return false

func no_valid_options_exist():
	# returns true if a valid decision cannot be made at the moment
	# for example, a targeting decision will always be invalid if no valid targets exist
	return false

func create_prompt():
	if(!AssertHelper.Assert(!_prompt,str("AbstractDecision ",self._to_string()," tried to create an AbstractPrompt but one already exists"))):
		return
	#TODO: create the prompt
	
func _to_string():
	return str("AbstractDecision#",self.guid)
