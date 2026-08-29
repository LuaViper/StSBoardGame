class_name CardRenderHelper

static func draw_to_texture(target:DrawableTexture2D,card_display_info:CardDisplayInfo):
	if(card_display_info.img_path):
		#%Card2D.draw_circle(Vector2(0,0),50,Color.ORANGE_RED)
		#%Card2D.draw_circle(Vector2(200,200),50,Color.ORANGE_RED)
		#draw_circle(Vector2(100,100),50,Color.ORANGE_RED)
		#var path:String = "C:\\Program Files (x86)\\Steam\\steamapps\\common\\SlayTheSpire\\desktop-1.0.jar"	
		@warning_ignore("integer_division")
		#TODO: draw centered or not? cards are not uniform size, but some render ops appear to treat everything as uniform
		#AtlasHelper.CARDUI.draw_to_canvas_centered(bg_path,self,Vector2i(0,0))
		AtlasHelper.CARDUI.draw_to_texture(card_display_info.bg_path,target,Vector2i(-308/2,-419/2))
		if(card_display_info.img_path!="SPECIAL"):		
			@warning_ignore("integer_division")
			AtlasHelper.CARDS.draw_to_texture(card_display_info.img_path,target,Vector2i(-304/2+26,-419/2+45))				
		else:
			#TODO: handle SPECIAL (golden ticket)
			pass
		@warning_ignore("integer_division")
		AtlasHelper.CARDUI.draw_to_texture(card_display_info.frame_path,target,Vector2i(-304/2+card_display_info.frame_offset_x,-419/2+card_display_info.frame_offset_y))
		@warning_ignore("integer_division")
		AtlasHelper.CARDUI.draw_to_texture(card_display_info.banner_path,target,Vector2i(-304/2-13,-419/2+16))
		if(card_display_info.orb_path):
			@warning_ignore("integer_division")
			AtlasHelper.CARDUI.draw_to_texture(card_display_info.orb_path,target,Vector2i(-304/2+card_display_info.orb_offset_x,-419/2+card_display_info.orb_offset_y))
		##%Card2D.queue_redraw()
		#draw_texture_rect_region(src,Rect2(dest_xy.x,dest_xy.y,wid,hgt),Rect2(x,y,wid,hgt))		

	

	
static func draw_to_canvas_item(target:CanvasItem,card_display_info:CardDisplayInfo):
	if(card_display_info.img_path):
		#%Card2D.draw_circle(Vector2(0,0),50,Color.ORANGE_RED)
		#%Card2D.draw_circle(Vector2(200,200),50,Color.ORANGE_RED)
		#draw_circle(Vector2(100,100),50,Color.ORANGE_RED)
		#var path:String = "C:\\Program Files (x86)\\Steam\\steamapps\\common\\SlayTheSpire\\desktop-1.0.jar"	
		@warning_ignore("integer_division")
		#TODO: draw centered or not? cards are not uniform size, but some render ops appear to treat everything as uniform
		#AtlasHelper.CARDUI.draw_to_canvas_centered(bg_path,self,Vector2i(0,0))
		AtlasHelper.CARDUI.draw_to_canvas(card_display_info.bg_path,target,Vector2i(-308/2,-419/2))
		if(card_display_info.img_path!="SPECIAL"):		
			@warning_ignore("integer_division")
			AtlasHelper.CARDS.draw_to_canvas(card_display_info.img_path,target,Vector2i(-304/2+26,-419/2+45))				
		else:
			#TODO: handle SPECIAL (golden ticket)
			pass
		@warning_ignore("integer_division")
		AtlasHelper.CARDUI.draw_to_canvas(card_display_info.frame_path,target,Vector2i(-304/2+card_display_info.frame_offset_x,-419/2+card_display_info.frame_offset_y))
		@warning_ignore("integer_division")
		AtlasHelper.CARDUI.draw_to_canvas(card_display_info.banner_path,target,Vector2i(-304/2-13,-419/2+16))
		if(card_display_info.orb_path):
			@warning_ignore("integer_division")
			AtlasHelper.CARDUI.draw_to_canvas(card_display_info.orb_path,target,Vector2i(-304/2+card_display_info.orb_offset_x,-419/2+card_display_info.orb_offset_y))
		##%Card2D.queue_redraw()
		#draw_texture_rect_region(src,Rect2(dest_xy.x,dest_xy.y,wid,hgt),Rect2(x,y,wid,hgt))		

	
		
	#%NameLabel.clear()
	#%NameLabel.push_font(FontHelper.KREON_REGULAR_CARDNAME,23)	
	#%NameLabel.add_text(card_display_info.card_title)
	#%NameLabel.pop_all()
	#%CostLabel.clear()	
	#%CostLabel.push_font(FontHelper.KREON_BOLD,36)	
	#%CostLabel.add_text(card_display_info.card_cost_text)
	#%CostLabel.pop_all()		
	#%DescriptionLabel.clear()
	#%DescriptionLabel.push_font(FontHelper.KREON_REGULAR_CARDDESCRIPTION,24)	
	##card_description = CardAutotextHelper.parse(card_description)
	#%DescriptionLabel.append_text(card_display_info.card_description)
	#%DescriptionLabel.pop_all()
	#%TypeLabel.clear()
	#%TypeLabel.push_font(FontHelper.KREON_REGULAR,17)	
	#%TypeLabel.add_text(card_display_info.card_type_name)
	#%TypeLabel.pop_all()	
