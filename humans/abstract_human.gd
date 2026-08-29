class_name AbstractHuman

var id
# Player character(s) controlled by this human.
var players:Array[AbstractPlayer] = []	

# List of decisions this human is responsible for. FIFO.
# This list can include decisions from multiple characters.
#	Beware of parallel array issues.
var _decisions:Array[AbstractDecision] = []

func get_current_decision()->AbstractDecision:
	#TODO: should we loop through and remove completed decisions?
	var decision:AbstractDecision = _decisions.front()
	return decision


func _init(_id):
	self.id=_id
