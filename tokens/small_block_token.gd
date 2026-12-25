#TODO: this eventually needs a proper model
class_name SmallBlockToken extends AbstractPhysicalToken



func on_placement(destination:Variant):
	if(destination is AbstractCreature):
		destination.block += 1
			
		
