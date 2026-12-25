class_name Ruleset

enum ReactionQueueType{APNAP, VG_STYLE}

#The only vanilla "tank enemy" is Spheric Guardian.
#BlockType covers a rare vanilla edge case where a specific combination of hallway enemies survives until turn 4, blocks all at the same time, and then takes damage to a 5-block token.
# STURDY = rules as written, insufficient damage will not remove block if 5-tokens cannot be converted to 1-tokens.
# FLIMSY = rules as written, remove inconvertible 5-tokens even if only 1 damage was dealt. Easier on players.
# UNLIMITED = unlimited small tokens (and large tokens, but that doesn't really change anything). 
#		* Even with UNLIMITED tokens, total block on all enemies will still not go above 28.
enum LargeBlockTokenBehavior{STURDY, FLIMSY, UNLIMITED}

var large_token_block_behavior = LargeBlockTokenBehavior.STURDY
