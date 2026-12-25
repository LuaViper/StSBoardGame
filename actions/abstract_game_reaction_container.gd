class_name AbstractGameReactionContainer extends AbstractGameActionContainer

# To be initialized only in AbstractGameActionContainer.create_reaction_container.
# Reactions aren't considered to be part of ActionContainer's children list,
# but ActionContainer is considered Reaction's _parent_action.

# There are two sets of queues which are mutually exclusive.
# Which queue gets used depends on dungeon.ruleset.ReactionQueueType
# Reaction type can be changed during a game, but only if the action queue is completely idle.
# Type A - APNAP
var enemies := AbstractGameActionContainer.new()
var draw := AbstractGameActionContainer.new()
var player := AbstractGameActionContainer.new()
# Type B - VG style
var vg_order := AbstractGameActionContainer.new()



func _init():
	super()
	children.append(enemies)
	children.append(draw)
	children.append(player)
	children.append(vg_order)


func is_skipped_in_action_queue()->bool:
	if(!_parent_action.is_done()):
		return false
	return super.is_skipped_in_action_queue()
