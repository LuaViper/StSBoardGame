#TODO: @abstract prefix was introduced in 4.5, use it

class_name AbstractGameAction

static var next_guid = 0
var guid

var human_owner:AbstractHuman
var player_owner:AbstractPlayer
var description:String

var sub_actions

var decisions

var _is_done:bool=false

func _init():
	self.guid = next_guid; next_guid+=1

func _to_string()->String:
	return description
	
func is_done()->bool:
	return _is_done
	
func is_blocking()->bool:
	return false
	
func mark_as_done()->void:
	_is_done = true

func do():
	AssertHelper.Assert(false,"Tried to run virtual function do() on base AbstractGameAction instead of a child class")
	
# Semi-private function. Only for use by GameActionManager to step through nested actions. This probably needs a rethink.
func current_action_search()->AbstractGameAction:
	if(self.is_done()):
		return null
	if(self.owner.get_current_human_decision()):
		return null
	return self
