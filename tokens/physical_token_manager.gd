class_name PhysicalTokenManager

#when adding block:
#	only vanilla situation where we need to worry about asking player where to put tokens
#	is Gremlin Leader with all 8 minions alive.
#	in that case, player decides which one (out of 9) enemies does not receive a block token.

#while block addition is fairly straightforward,
# there are some edge cases with block reduction
#scenario: Neow's minions all have 5-block tokens.
# Watcher hits them with Ragnarok (1x5)
# resulting block distribution should be 4-4-4-3, but only 8 small tokens
#	in order:
# hit minion 1 -> swap 5-token for 4 1-tokens
# hit minion 2 -> swap 5-token for 4 1-tokens
# hit minion 3 -> display "fractured" symbol on block. "Not enough physical Block tokens!" warning appears
#		since there are no 1-block tokens remaining, a total of 5 damage is needed
#		fractured symbol should communicate "1/5"	
# hit minion 4 -> display "fractured" symbol on block
# hit minion 5 -> display "fractured" symbol on block
# attack ends -> fractured 5-block heals back up or disappears depending on ruleset

# alternately, Watcher hits them in a different order with Ragnarok 2x5...
# hit minion 1 -> swap 5-token for 3 1-tokens
# hit minion 2 -> swap 5-token for 3 1-tokens
# hit minion 3 -> 5-token gains 2 "fractured" symbols
# 		since there are only 2 1-block tokens remaining, a total of 3 damage is needed
#		fractured symbol should communicate "2/3"
# hit minion 2 again -> minion 2 has 1 1-token. 
#		denominator on fractured symbol decreases as free tokens have increased
#		fractured symbol threshold is met
#		swap minion 3's 5-token for 3 1-tokens
# hit minion 4 again -> minion 4 gains 2 "fractured" symbols.
#		only 1 1-block token remaining, so "2/4"
# attack ends -> fractured 5-block heals or disappears

# No need to worry about hitting multiple 5-block enemies with AOE, at least.


# Block tokens are complicated enough that there are "take 1 damage / lose not-1 block" edge cases,
# but unlike poison there isn't expected to be a situation where the player is prompted to make a decision
# to manually place tokens on affected enemies.
# We should probably add an optional rule to use the HP slider for baseball block though.
const MAX_SMALL_BLOCK_TOKENS=8 # note: actual physical release has 1 more small block token than TTS
const MAX_LARGE_BLOCK_TOKENS=4
const SMALL_BLOCK_TOKEN_VALUE=1
const LARGE_BLOCK_TOKEN_VALUE=5
var TOTAL_SHARED_BLOCK_LIMIT = MAX_SMALL_BLOCK_TOKENS*SMALL_BLOCK_TOKEN_VALUE + MAX_LARGE_BLOCK_TOKENS*LARGE_BLOCK_TOKEN_VALUE


# Guardian, baseball, and Neow's minions are the only enemies expected to need 5-block tokens.
# Neow's minions in particular WILL need a "sturdy block" / "flimsy block" / "imaginary block" ruleset.
# Automaton can go up to 6 block but no other tokens are needed in that encounter.

var small_block_tokens = []
var large_block_tokens = []

#TODO: is this actually correct -- should token tray belong to token manager?
var _tokentray:TokenTray




func _ready():
	_tokentray = TokenTray.new()
	for i in MAX_SMALL_BLOCK_TOKENS:
		small_block_tokens.append(SmallBlockToken.new().with_data(_tokentray))
	for i in MAX_LARGE_BLOCK_TOKENS:
		large_block_tokens.append(LargeBlockToken.new().with_data(_tokentray))
	

func is_token_free(token):
	return token.location==_tokentray	
	
# Returns true if successful (there were enough block tokens).
func add_block_to_monster(creature:AbstractCreature,amount:int)->bool:
	#TODO NEXT: if we're using imaginary tokens, we don't need to worry about the exact limits at all --
	#	we can use unlimited 1 AND 5 tokens and the effect on block will be the same.
	
	AssertHelper.Assert(creature.uses_shared_block_limit(),str("Called add_block_to_monster on a creature (",creature,") who does not use the block token limit"))
	AssertHelper.Assert(amount>0,str("Called add_block_to_monster but amount (",amount,") was not > 0"))
	var result

	@warning_ignore("confusable_local_declaration")
	var small_tokens_in_use = small_block_tokens.filter(func(_token): return func(_token): return _token.location!=_tokentray)
	@warning_ignore("confusable_local_declaration")
	var large_tokens_in_use = large_block_tokens.filter(func(_token): return func(_token): return _token.location!=_tokentray)
	@warning_ignore("confusable_local_declaration")
	var small_tokens_on_creature = small_block_tokens.filter(func(_token): return func(_token): return _token.location==creature)
	#@warning_ignore("confusable_local_declaration")
	#var large_tokens_on_creature = large_block_tokens.filter(func(_token): return func(_token): return _token.location==creature)
	var free_small_tokens:Array = small_block_tokens.filter(func(_token): return is_token_free(_token))
	var free_large_tokens:Array = large_block_tokens.filter(func(_token): return is_token_free(_token))
	#TODO: instead, total up all block tokens *in use* then subtract from TOTAL_SHARED_BLOCK_LIMIT
	var total_block_in_use = small_tokens_in_use.size()*SMALL_BLOCK_TOKEN_VALUE + large_tokens_in_use.size()*LARGE_BLOCK_TOKEN_VALUE
	var total_remaining_shared_block = TOTAL_SHARED_BLOCK_LIMIT - total_block_in_use
	var remaining_block = amount #just a rename to make it easier to follow
	# Usually the shared block limit is enforced by the remaining tokens.
	# However, if we're using imaginary tokens, then we need to manually cap the block at the shared limit.
	if(remaining_block > total_remaining_shared_block):
		remaining_block = total_remaining_shared_block
	if(!creature.never_use_large_block_tokens()):
		while(remaining_block >= 5):
			var token:LargeBlockToken = get_free_token(free_large_tokens,LargeBlockToken)
			#TODO: needs a "context" actiongroup
			if(token):
				token.place_on(creature)
			else:
				break
	while(remaining_block >= 1):
		var token:SmallBlockToken = get_free_token(free_small_tokens,SmallBlockToken)
		if(token):
			token.place_on(creature)				
			remaining_block -= 1
			small_tokens_on_creature.append(token)
			if(small_tokens_on_creature.size()>=5):
				attempt_swap_small_block_tokens_out_for_large(creature)
		else:
			break
	return (remaining_block==0)

# ...array is byref, yes?
func get_free_token(pool:Array,classname):
	if(pool.size()>0):
		return pool.pop_back()
	elif Globals.dungeon.ruleset.large_token_block_behavior==Ruleset.LargeBlockTokenBehavior.UNLIMITED:
		return classname.new()
	return null
	
func attempt_swap_small_block_tokens_out_for_large(creature:AbstractCreature):
	if(creature.never_use_large_block_tokens()):
		return

	var free_large_tokens:Array = large_block_tokens.filter(func(_token): return is_token_free(_token))
	var large_token:LargeBlockToken = get_free_token(free_large_tokens,LargeBlockToken)
	if(!large_token):
		return

	@warning_ignore("confusable_local_declaration")
	var small_tokens_on_creature = small_block_tokens.filter(func(_token): return func(_token): return _token.location==creature)
	AssertHelper.Assert(small_tokens_on_creature.size()>=5,"Somehow called attempt_swap on a creature with < 5 small block tokens")
	#move first five tokens back to token pool
	for i in 5:
		var small_token = small_tokens_on_creature[i]
		small_token.location = _tokentray
	
	#Don't call place_on when replacing existing tokens
	large_token.location = creature

	
	
