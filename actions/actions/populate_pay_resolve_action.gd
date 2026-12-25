class_name PopulatePayResolveAction extends AbstractGameAction

var card:AbstractCard
var card_play:CardPlay

func _init(card_play_:CardPlay):
	self.card=card_play_.card
	self.card_play=card_play_
	self.description = str("[DNT]PopulatePayResolveAction ",self)
	super._init()

func do():
	card.populate_pay_and_resolve(card_play)
	mark_as_done()
