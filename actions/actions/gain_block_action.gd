class_name GainBlockAction extends AbstractGameAction

var player:AbstractPlayer
var amount:int

func _init(player_,amount_):
	super._init()
	self.player=player_
	self.amount=amount_
	
func do():
	player.gain_block(self,amount)
	mark_as_done()
