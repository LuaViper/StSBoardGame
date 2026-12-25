class_name ActionManager

var all_actions := AbstractGameActionContainer.new()
# index starts as 1 as action#0 is the all_actions container itself
var action_start_index = 1
# a dictionary consisting of AbstractPlayer keys pointing to a dictionary of AbstractHumans who have sent REVALIDATE messages.
var character_revalidate_list = {}

# This list is rebuilt every frame.
var _humans_who_need_to_submit_decisions = {}

# Not _process.
#func update()->void:
	#var action = self.actions.front
	#if(action):
		#if(action.is_done()):
			#self.actions.pop_front()
		#else:
			#action.update()
			#if(action.is_done()):
				#self.actions.pop_front()

func does_human_need_to_submit_decision(human:AbstractHuman)->bool:
	return get_humans_who_need_to_submit_decisions().has(human)

func get_humans_who_need_to_submit_decisions()->Dictionary:
	return _humans_who_need_to_submit_decisions

func add_character_who_needs_to_submit_decisions(character:AbstractPlayer)->void:
	for human:AbstractHuman in character.get_humans():
		_humans_who_need_to_submit_decisions[human] = true
				
func update()->void:
	_humans_who_need_to_submit_decisions = {}
	
	var flattened_actions := all_actions.flatten()
	#print("Action queue top-level length: ",all_actions.children.size())
	print("Flattened action queue length: ",flattened_actions.size())
	if(flattened_actions.size()>=2):
		var bp
		bp=1
	
	all_actions.do()
	
	
	
	
	





func add_to_bottom(action:AbstractGameAction)->void:
	all_actions.children.append(action)
	
