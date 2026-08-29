class_name CardDisplayInfo

var bg_path = "512/bg_attack_red";
var img_path = "red/attack/whirlwind";
var frame_path = "512/frame_attack_uncommon";
var banner_path = "512/banner_uncommon";
var orb_path = "512/card_red_orb";
var card_title = "Whirlwind"
var card_type_name = "Attack"
var card_cost_text = "X"
var card_description = "Deal 5 damage to ALL enemies X times."
var frame_offset_x = 18
var frame_offset_y = 59
var orb_offset_x = -22
var orb_offset_y = -16

func set_to_card(card:AbstractCard):
	#TODO: rename AbstractCard to OldAbstractCard
	#	then immediately rename 'NewOldAbstractCard' to AbstractCard as the previous rename will mess up that name
	var color_str:String
	match(card.data.color):
		"BGRed":
			color_str="red"
			self.orb_offset_x=-22
			self.orb_offset_y=-16
		"BGGreen":
			color_str="green"
		"BGBlue":
			color_str="blue"
			self.orb_offset_x=-19
			self.orb_offset_y=-13
		"BGPurple":
			color_str="purple"
		"BGColorless","BGStatus":
			#TODO: 1024 files use "colorless" instead of "gray"
			color_str="gray"
			self.orb_offset_x=-19
			self.orb_offset_y=-13
		"BGCurse":
			color_str="black"
			self.orb_offset_x=-19
			self.orb_offset_y=-13		
	var orb_str
	match(color_str):
		"gray","black","status":
			orb_str="colorless"
			#curse orb appears to be the exact same color as colorless, no blending needed
		_:
			orb_str=color_str
	var type_str:String = card.data.type.to_lower()
	var frame_str:String = type_str
	match frame_str:
		"curse","status":
			frame_str="skill"
		"ticket":
			frame_str="power"
	var rarity_str:String = card.data.rarity.to_lower()
	match rarity_str:
		"starter","curse","status":
			rarity_str="common"
		"ticket":
			rarity_str="rare"
	self.bg_path = "512/bg_"+frame_str+"_"+color_str	
	self.img_path = card.data.imagepath
	self.frame_path = "512/frame_"+frame_str+"_"+rarity_str
	match frame_str:
		"attack":
			self.frame_offset_x = 18
			self.frame_offset_y = 59
		"skill":
			self.frame_offset_x = 18
			self.frame_offset_y = 58
		"power":
			self.frame_offset_x = 15
			self.frame_offset_y = 3
			
	self.banner_path = "512/banner_"+rarity_str
	self.orb_path = "512/card_"+orb_str+"_orb" if(card.data.cost!="NONE") else ""
	self.card_title = card.get_title()
	
	self.card_type_name = card.data.type.capitalize()
	self.card_cost_text = card.data.cost if(card.data.cost!="NONE") else ""
	#if(not card_2d.card_cost_text is String):
	#	card_2d.card_cost_text = String.num(card_2d.card_cost_text,0)
	#card_2d.card_description = card.data.text
	self.card_description = card.get_text()
