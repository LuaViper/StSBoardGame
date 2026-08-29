class_name Card2D
extends Area2D

signal drawn

var card_display_info:CardDisplayInfo = CardDisplayInfo.new()
#var bg_path = "512/bg_attack_red";
#var img_path = "red/attack/whirlwind";
#var frame_path = "512/frame_attack_uncommon";
#var banner_path = "512/banner_uncommon";
#var orb_path = "512/card_red_orb";
#var card_title = "Whirlwind"
#var card_type_name = "Attack"
#var card_cost_text = "X"
#var card_description = "Deal 5 damage to ALL enemies X times."
#var frame_offset_x = 18
#var frame_offset_y = 59
#var orb_offset_x = -22
#var orb_offset_y = -16

var textures={}

const FOO = 5


var card = null

func _draw():
	#TODO: there's a "renderHoverShadow" function in AbstractCard.java that we haven't done anything with
	
	#TODO: card bgs are not all the same size -- 
	
	#TODO: can skip all of this if card front is hidden
	CardRenderHelper.draw_to_canvas_item(self,card_display_info)
	
	%NameLabel.clear()
	%NameLabel.push_font(FontHelper.KREON_REGULAR_CARDNAME,23)	
	%NameLabel.add_text(card_display_info.card_title)
	%NameLabel.pop_all()
	%CostLabel.clear()	
	%CostLabel.push_font(FontHelper.KREON_BOLD,36)	
	%CostLabel.add_text(card_display_info.card_cost_text)
	%CostLabel.pop_all()		
	%DescriptionLabel.clear()
	%DescriptionLabel.push_font(FontHelper.KREON_REGULAR_CARDDESCRIPTION,24)	
	#card_description = CardAutotextHelper.parse(card_description)
	%DescriptionLabel.append_text(card_display_info.card_description)
	%DescriptionLabel.pop_all()
	%TypeLabel.clear()
	%TypeLabel.push_font(FontHelper.KREON_REGULAR,17)	
	%TypeLabel.add_text(card_display_info.card_type_name)
	%TypeLabel.pop_all()	
		
	emit_signal("drawn")
