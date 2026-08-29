class_name AbstractPlayerAction extends AbstractGameActionContainer

# play_id is currently used for multiplayer comms
# 	it will be set when received from another client (or self)
var play_id

# Plays are "not obligatory" when directly initated by the player,
# and "obligatory" when caused by a different game mechanic.
var obligatory

func as_multiplayer(play_id,human:AbstractHuman,player:AbstractPlayer):
	self.play_id=play_id
	self.human_owner=human
	self.player_owner=player
	return self


static func create_play_from_args(play_id,human,player,type,args):		
	#if we're here, MultiplayerManager has already checked that human_id is controlling player_id
	var play:AbstractPlayerAction
	match type:
		PlayerActionManager.CARD_PLAY:
			play = CardPlay.create_from_args(args)
		_:
			if(!AssertHelper.Assert(false,"Couldn't create_play_from_args with given type "+type)):return

	
	play.play_id=play_id
	play.human_owner=human
	play.player_owner=player
	return play
	

	

func send_to_host():
	#Override and call send_to_host_serialized
	pass

# Protected function. For use only in send_to_host of child classes.
# TODO LATER: we tried using ...args but it would keep repacking the array within nested function calls; not ideal. maybe figure out how to do it properly
func _send(args):
	Globals.multiplayer_manager.send_serialized(self.player_owner,self.type,args)


func do():
	#TODO LATER: this space reserved in case we want to
	# handle something in the UI history panel from here
	pass

func on_unplayable():
	# If the play is not obligatory:
	#	remove the play from queue
	#	also remove all plays from the same player from the queue
	#TODO: to avoid race conditions, we need to place a block on the player
	#	and wait for the player to send a special acknowledge/unblock play

	# If the play IS obligatory:
	#	depends on the type of play--
	#	cards go to discard pile unless something specific exhausts them
	pass

func are_decisions_missing():
	return false

func on_decisions_missing():
	# If the play is not obligatory:
	#	remove the play from queue
	#	also remove all plays from the same player from the queue
	# If the play IS obligatory:
	#	player_owner's queue is stuck until player_owner makes a decision
	#	(when playing Regulation mode, ALL player queues are stuck)
	pass
	
func _to_string():
	#reminder: GUIDs are only unique within the context of a single player.
	# multiple players will have overlapping GUIDs
	return str("AbstractPlay#",play_id)
