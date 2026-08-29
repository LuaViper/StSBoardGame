class_name MoveToLimboAction extends AbstractGameAction

var cards
var sly

func _init(cards,sly:bool=false):
	self.cards=cards
	self.sly=sly
	if(cards.size()>1):
		description = "Cards move to limbo."
	else:
		description = cards[0]._to_string()+" moves to limbo."
	pass

func do():
	for card:AbstractCard in cards:
		card.move_to_limbo()
	_is_done=true
