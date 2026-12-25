class_name CardPlayPopulatePhasesAction extends AbstractGameAction

var card_play:CardPlay
var card:AbstractCard

func _init(card:AbstractCard,card_play:CardPlay):
	self.card=card
	self.card_play=card_play
	
func do():
	card.populate_pay_and_resolve()
	card.populate_cleanup()
	
	pass
	
