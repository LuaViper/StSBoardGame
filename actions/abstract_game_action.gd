#TODO: @abstract prefix was introduced in 4.5, use it

@abstract class_name AbstractGameAction

static var next_guid = 0
var guid

var human_owner:AbstractHuman
var player_owner:AbstractPlayer
var description:String

var _parent_action:AbstractGameActionContainer

var decisions:=AbstractDecisionContainer.new()

var _is_done:bool=false
var _is_invalid:bool=false
var _is_ineffective:bool=false

func _init():
	self.guid = next_guid; next_guid+=1

func _to_string()->String:
	return description

func get_parent_action()->AbstractGameActionContainer:
	return _parent_action
	
func is_done()->bool:
	return _is_done
	
func is_invalid()->bool:
	return _is_invalid	

func is_ineffective()->bool:
	return _is_ineffective	
	
func mark_as_done()->void:
	_is_done = true

@abstract func do()
	
func flatten()->Array:
	#print("Called flatten on ",self.to_string())
	var result = []
	result.append(self)
	return result	

func is_skipped_in_action_queue()->bool:
	# override this as necessary.
	# (for example, ReactionContainer overrides this to check for parent's done status)
	if(is_already_processed()):
		return true
	if(is_skipped_if_decision_is_pending()):
		if(Globals.dungeon.action_manager.does_human_need_to_submit_decision(human_owner)):
			return true
	return false
	
func is_skipped_if_decision_is_pending()->bool:
	# PromptDecision, SubmitDecision, and Revalidate override this and return false instead
	return true

func is_already_processed()->bool:
	if(is_done()):
		return true
	if(is_ineffective()):
		return true
	if(is_invalid()):
		return true
	return false
