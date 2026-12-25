## A Prompt used to force the player to make a Decision.
## This will block execution of further actions until the prompt is resolved.

@abstract class_name AbstractPrompt extends AbstractGameAction

var decision:AbstractDecision

func is_blocking()->bool:
	if(decision.is_made()):
		return true
	if(!decision.is_valid()):
		return true
	return false
