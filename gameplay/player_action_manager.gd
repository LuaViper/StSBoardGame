class_name PlayerActionManager

#TODO: rename back to PlayerActionHelper as we're using just the GameActionManager queue

# List of plays received from the multiplayer game host.
# These are executed one at a time
var plays = []

enum {CARD_PLAY}

static var next_play_id = 0


func is_host():
	#TODO:
	if(true): return true
	pass

static func get_play_id_and_increment():
	#TODO: this could break if it rolls over max_int
	var result = next_play_id
	next_play_id += 1
	return result


#func update()->void:
	#if(!Globals.game_action_manager.actions.is_empty()):
		#return
#
	#
	## Take the next play at the head of the queue
	## Check if it can be played
	##	If it can't be played, run on_unplayable()
	##	Otherwise, play it
	#
	#if(!plays.is_empty()):
		##TODO: don't pop_front right away -- need to check Decisions first
		#var play = plays.pop_front()
		#if(play.is_play_blocked()!=false):
			#play.on_unplayable()
		#else:
			#play.process()
	#
	#pass
