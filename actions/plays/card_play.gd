class_name CardPlay extends AbstractPlayerAction

var type = PlayerActionHelper.CARD_PLAY
var player:AbstractPlayer
var card:AbstractCard

# "Pay" phase is folded into "resolve" phase as they share the same reaction group
#var pay := AbstractGameActionContainer.new()
# "Choose" phase is currently unused as VG handles target selection before pay phase 
#var choose := AbstractGameActionContainer.new()

var pay_and_resolve := AbstractGameActionContainer.new()
var cleanup := AbstractGameActionContainer.new()

static func create_from_args(args):
	var player=args[0]
	var card=CardLibraryHelper.get_card_from_id_and_name(args[1],args[2])	
	return CardPlay.new(player,card)

func _init(player:AbstractPlayer,card:AbstractCard):
	self.player=player
	self.card=card
	pay_and_resolve.add_action(PopulatePayResolveAction.new(self))
	pay_and_resolve.description=str("[DNT]PayAndResolve ",pay_and_resolve)
	self.children.append(pay_and_resolve)
	cleanup.description=str("[DNT]Cleanup ",cleanup)
	self.children.append(cleanup)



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

	
	

func _to_string():
	return str(super._to_string()," ",player," plays ",card)
