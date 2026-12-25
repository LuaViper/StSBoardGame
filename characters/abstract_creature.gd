class_name AbstractCreature

#List of all active effects, positive and negative.
# TODO: do relics go here too?
var powers = []

var hp = 9
var max_hp = 9

var block = 0
# turns out only players have max block. Baseball can go up to 28 if nothing else is using tokens
var max_block = null
# This is false for Players and true for Monsters
var _uses_shared_block_limit
func uses_shared_block_limit()->bool:
	return _uses_shared_block_limit
# in 99% of cases, characters who share a block limit also use physical block tokens
var _uses_physical_block_tokens
# however, baseball might override this to use the HP slider instead
func uses_physical_block_tokens()->bool:
	return _uses_physical_block_tokens
	
# the only vanilla enemy that uses this flag is bronze automaton, which can reach 6 block.
var _never_use_large_block_tokens=false
func never_use_large_block_tokens()->bool:
	return _never_use_large_block_tokens


var atlas_filepath
var skeleton_filepath
var default_anim
var default_timescale = 1.0
var viewport_yoffset = 100
var viewport_width = 512

func _init():
	pass


func load_character(_node):
	pass


func gain_block(context:AbstractGameAction,base_amount:int):
	# If multiple enemies gain Block at the same time, 
	#  a separate function will be necessary to distribute physical block tokens.
	
	#TODO: check character powers for block modifiers (Footwork)
	
	var amount = base_amount
	
	for power:AbstractPower in powers:
		amount=power.modify_block(amount)
	
	if(amount<0):
		amount=0
	
	var prev_block = self.block
	var expected_new_block = prev_block+amount
	
	if(max_block!=null && expected_new_block>max_block):
		#TODO: self.display_max_block_warning
		expected_new_block=max_block
		
	if(amount>0):
		if(self.uses_physical_block_tokens()):
			var amount_to_gain = expected_new_block-prev_block
			var block_added_successfully = Globals.dungeon.token_manager.add_block_to_monster(self,amount_to_gain)
			if(!block_added_successfully):
				#TODO: "out of physical block tokens" warning
				# (or "max shared block is 28", if unlimited block tokens is enabled)
				pass
		else:
			self.block+=amount
			
		
	var new_block = self.block		
	if(new_block>prev_block):
		var amount_gained = new_block-prev_block
		for power:AbstractPower in powers:
			amount=power.on_block_gained(context,amount_gained)
		
