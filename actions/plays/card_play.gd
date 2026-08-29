class_name CardPlay extends AbstractPlayerAction

var type = PlayerActionManager.CARD_PLAY
var player:AbstractPlayer
var card:AbstractCard

var pay := AbstractGameActionContainer.new()
var resolve := AbstractGameActionContainer.new()
var cleanup := AbstractGameActionContainer.new()

static func create_from_args(args):
	var player=args[0]
	var card=CardLibraryHelper.get_card_from_id_and_name(args[1],args[2])
	return CardPlay.new(player,card)

func _init(player:AbstractPlayer,card:AbstractCard):
	self.player=player
	self.card=card



func is_play_blocked():
	# Check card.cannot_be_played
	# Check card is in hand
	#	(cards that aren't in hand must be played via means other than CardPlay)
	return false

func on_unplayable():
	return

func send_to_host():
	_send([player,card.id,card.internal_name])

#static func create_copy(player,args):	
	#var card
	#for c in player.hand.get_cards():
		#if(c.guid==args[0] && c.internal_name==args[1]):
			#card = c
	#var play = preload("res://actions/plays/card_play.gd").new(player,card)
	#return play

	

func do():
	# Header: make pre-play decisions
	# (play can still be cancelled at this point IF not obligatory)
	# Header: player pays energy
	# Action: deduct energy
	# Action: card moves to play limbo
	# at this point, AbstractCard and GameplayQueueManager should take over
		# If card is being played multiple times, handle that here
		#	Create duplicate and move it to front of queue
		#	Move card decisions over to duplicate (removing original card's decisions)
		# Header: resolve
		# (run card.play())
		# Header: triggered abilities
		# (action queue continues)
		# Header: cleanup
		# Action: card to discard / exhaust / active powers etc)

	pass

func _to_string():
	return str(super._to_string()," ",player," plays ",card)
