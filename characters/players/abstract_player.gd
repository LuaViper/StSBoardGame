class_name AbstractPlayer extends AbstractCreature

func _init():
	self._uses_shared_block_limit = false
	self._uses_physical_block_tokens = false
	self.max_block = 20

func _to_string():
	#TODO: _to_string is NYI for abstractplayer
	return self.to_string()

var id:int

var _humans = []
func get_humans()->AbstractHuman:
	return _humans

var _decisions:Array[AbstractDecision] = []
	


var color = "BGRed"
var starter_strike_count=4
var starter_defend_count=4



var hand:CardGroup = CardGroup.new()
var draw_pile:CardGroup = CardGroup.new()
var limbo:CardGroup = CardGroup.new() # refers to the location of cards that are currently resolving. Slightly different from VG.
var discard_pile:CardGroup = CardGroup.new()
var exhaust_pile:CardGroup = CardGroup.new()
var powers_zone:CardGroup = CardGroup.new()

########### NOT CURRENTLY USED: ######################
## The stack of cards created when you quickly drag multiple cards past the drop line.
#var queue_stack = []
## The stack of cards actually being played. Should only contain one card at a time plus copies and triggered cards (e.g. Havoc)
#var playing_stack = []
######################################################

var reward_pile = []
var rare_reward_pile = []
var removed_pile = []

var energy
var base_energy_per_turn = 3
var displayed_energy_per_turn = base_energy_per_turn

# A collection of references to physical tokens.
var shivs = []
var miracles = []
# References to physical orb slots. Orb slots in turn contain references to physical cubes.
var orb_slots = []

# If invalidate_count > 0, player queued a card that shouldn't have been queueable
var _invalidate_count:int = 0


#func get_current_decision()->AbstractDecision:
	#return _decisions.front()
#
#func get_current_human_decision()->AbstractDecision:	
	#var human:AbstractHuman = get_human()
	#AssertHelper.Assert(human,"Character "+self._to_string()+" does not have a Human assigned to them")
	#return human.get_current_decision()

func create_starter_cards_from_library():
	var result = []
	var cards = Globals.card_library.filter(func(card:AbstractCard): return card.data.color == self.color)
	for card in cards:
		if(card.data.rarity=="STARTER"):
			#TODO: check card tags instead of searching name
			if(card.data.vgname.containsn("Strike")):
				for i in range(1,starter_strike_count):
					result.append(card.make_copy())
			elif(card.data.vgname.containsn("Defend")):
				for i in range(1,starter_defend_count):
					result.append(card.make_copy())
			else:
				result.append(card.make_copy())
	#TODO: if ascension level is 5+, add an Ascender's Bane
	
	#TODO: add all cards in result to player's deck (and draw pile)	
	return result

func create_card_rewards_from_library():
	var result = []
	var cards = Globals.card_library.filter(func(card:AbstractCard): return card.data.color == self.color)
	for card in cards:
		if(card.data.rarity=="COMMON"):		
			# Common card: add 2 copies
			for i in range(1,2):
				result.append(card.make_copy())
		elif(card.data.vgname.containsn("UNCOMMON")):
			# Uncommon card: add 1 copy
			for i in range(1,1):
				result.append(card.make_copy())
	#TODO: add all cards in result to player's card rewards
	return result

func create_rare_rewards_from_library():
	var result = []
	var cards = Globals.card_library.filter(func(card:AbstractCard): return card.data.color == self.color)
	for card in cards:
		if(card.data.rarity=="RARE"):	
			# Rare card: add 1 copy	
			for i in range(1,1):
				result.append(card.make_copy())
	#TODO: add all cards in result to player's card rewards
	return result


func attempt_play_card(card:AbstractCard):
	var result=card.can_be_played(self)
	if(result==true):
		pass
	else:
		#TODO: result is either false or contains an error message;
		#	communicate error message to player
		pass
	pass
	
func mark_as_invalidated(play:AbstractPlayerAction):
	self._invalidated = true
	
	#TODO: if player belongs to THIS computer, send revalidate message
	pass
