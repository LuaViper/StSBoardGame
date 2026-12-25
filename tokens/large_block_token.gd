#TODO: this eventually needs a proper model
class_name LargeBlockToken extends AbstractPhysicalToken

# Durability is only used when there aren't enough small tokens available to split a large token.
# If ruleset is set to STURDY, 
#	then, enough damage must be dealt to a large token to "break" it
#	within a single attack or damage event
#	(for attacks, durability is reset at the same time weak/vuln are removed)

# TODO LATER: there is a Louse Exploit where multiple players can attack the same 5-token at once

var durability = PhysicalTokenManager.LARGE_BLOCK_TOKEN_VALUE


func on_placement(destination:Variant):
	if(destination is AbstractCreature):
		destination.block += 5
