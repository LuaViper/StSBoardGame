#TODO: this eventually needs a proper model + extends Node3D
class_name AbstractPhysicalToken


# Tokens can be placed on characters or in the token tray.
	# This would be a good time for interfaces. Alas.
var location:Variant

# Don't call place_on when replacing existing tokens with tokens of a different size.
func place_on(destination:Variant):
	self.location = destination
	self.on_placement(destination)

func on_placement(destination:Variant):
	pass

func on_removal():
	pass
