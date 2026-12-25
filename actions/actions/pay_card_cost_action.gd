class_name PayCardCostAction extends AbstractGameAction

var card:AbstractCard

func _init(card:AbstractCard):
	self.card=card
	super._init()
	


func update()->void:
	if(!AssertHelper.Assert(card,"PayCardCostAction's card must not be null")):
		mark_as_done()
		return
	
	# if player doesn't have enough energy, invalidate
	
	
	pass
