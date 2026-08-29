class_name CardLibraryHelper

static func get_all_cards(with_condition:Callable, from=null):
	var result={}
	if(not from):
		from=Globals.card_library.card_list
	for key in from:
		var card=from[key]
		if(with_condition.call(card)):
			result.append(card)
	return result
	
static func get_and_remove_all_cards(with_condition:Callable, from:Array):
	var result={}
	AssertHelper.Assert(from,"Must call get_and_remove_all_cards with a source list of cards")
	for key in from:
		var card=from[key]
		if(with_condition.call(card)):
			result.append(card)
	return result

static func get_card_from_id(card_id)->AbstractCard:
	if(!AssertHelper.Assert(Globals.dungeon.cards.has(card_id),str("Couldn't find card_id ",card_id))):return
	return Globals.dungeon.cards[card_id]
	
	
# Same as get_card_from_id but with additional error checking.
static func get_card_from_id_and_name(card_id,internal_name)->AbstractCard:
	var card = get_card_from_id(card_id)
	if(!AssertHelper.Assert(card.internal_name==internal_name,str("Mismatch between card ID ",card_id," (",card.internal_name,") and expected name ",internal_name))):
		return
	return card
