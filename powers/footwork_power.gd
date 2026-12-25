class_name FootworkPower extends AbstractPower



func modify_block(amount)->Array:
	if(get_stacks()):
		return [amount+get_stacks(),true]
	return [amount,false]
