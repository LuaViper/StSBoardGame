class_name AbstractPower

var _stacks:int = 0
func get_stacks()->int:
	return _stacks


func modify_block(amount)->Array:
	# result[0] is the new amount
	# result[1] is whether amount has been modified
	return [amount,false]

func on_block_gained(context:AbstractGameAction,amount)->Array:
	# result[0] is the new amount
	# result[1] is whether amount has been modified
	return [amount,false]
