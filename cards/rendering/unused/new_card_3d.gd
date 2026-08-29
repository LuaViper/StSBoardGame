class_name NewCard3D extends StaticBody3D

## We are giving up on using DrawableTexture2D for the moment
## as the current blit_rect function doesn't take a source rect
## and the easiest workaround we've found would involve drawing to a viewport
##  then converting the viewport to a texture, which is too slow to do every frame.

#var card:AbstractCard
#
#var VIEWPORT = preload("res://cards/rendering/card_2d_rendering_viewport.tscn")
#
#var image = Image.new()
#var test_texture:ImageTexture = ImageTexture.new()
#var card_display_info:CardDisplayInfo = CardDisplayInfo.new()
#
#func _ready() -> void:
	#card = Globals.card_library.card_list["BGWhirlwind"].make_copy()
	#card_display_info.set_to_card(card)
#
#func draw() -> void:
	##TODO: draw function is creating new resources each call. reuse old resources if possible
	#
	#var img := Image.create(256, 256, false, Image.FORMAT_RGBA8)
	#img.fill(Color(1, 1, 0, 1))
	#var test_tex := ImageTexture.create_from_image(img)
	#
	#var mat := StandardMaterial3D.new()
	##mat.albedo_color = Color(1,0,0)
	#
	#mat.albedo_texture = test_tex
	##mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	#
	#var mesh_instance := %Card3DModel.get_node("Card")
	#mesh_instance.set_surface_override_material(1,mat)
	##mesh_instance.set_surface_override_material(1,mat)
	#
	##if(true):return
	#
	#var material_front
	#var material_back
	#
	#
	#var tex:DrawableTexture2D = DrawableTexture2D.new()
	#tex.setup(256,256,DrawableTexture2D.DRAWABLE_FORMAT_RGBA8,Color(0,0,0,0))
	#tex.blit_rect(Rect2i(64,64,64,64),test_tex,Color(1,0,0,1))
	#
	#var c2rvp:Card2DRenderingViewport=VIEWPORT.instantiate()
	#c2rvp.set_card(card);
	#Globals.main.add_child(c2rvp)
	#await c2rvp.drawn
	#print("!")
	#
	#var viewport_texture:ViewportTexture = c2rvp.get_texture()
	##tex.blit_rect(Rect2i(0,0,395,525),test_tex,Color(0,1,0,1))
	##tex.blit_rect(Rect2i(0,0,395,525),viewport_texture)
	#var vp_img:Image = viewport_texture.get_image()
	#var img_tex:ImageTexture = ImageTexture.create_from_image(vp_img)
	##tex.blit_rect(Rect2i(0,0,395,525),img_tex)
	#
#
	#
	##var card_2d:Card2D = preload("res://cards/rendering/card_2d.tscn").instantiate()	
	##print("instantiated card2d...?")	
	##card_2d.card_display_info=self.card_display_info
	##Globals.main.add_child(card_2d)
	##print("added card2d to scene tree...?")
	##card_2d.queue_redraw()
	##print("called queue_redraw, awaiting \"drawn\" signal")	
	##await card_2d.drawn	
	##print("got \"drawn\" signal, continuing")
	###card_2d.queue_free()
	#
	##TODO NEXT: need two material_back textures:
	##			one with an empty (alpha=0) space corresponding to the front of the card
	##			and a black (alpha=1) space for when the card is Obscured from the player
	#
	##var tex:Texture2D = Texture2D.new()
##
	##image.create(1024,1024,false,Image.FORMAT_RGBA8)
	##image.fill(Color.RED)		
	##test_texture.create_from_image(image)
	##
#
	##
	###var img:Image = tex.get_image()
	###print(img.get_pixel(90,90))
	##var mesh_instance_node = %Card3DModel.get_node("Card")
	##
##
	##
	##Card front
	#material_front = StandardMaterial3D.new()
	###never use ALPHA -- cards will overlap in hand to obscure energy cost
	##material_front.set_transparency(StandardMaterial3D.TRANSPARENCY_ALPHA)
	###TODO: option to choose between SCISSOR and DEPTH_PRE_PASS
	#material_front.set_transparency(StandardMaterial3D.TRANSPARENCY_ALPHA_SCISSOR)
	#material_front.alpha_scissor_threshold = 0.5
	##material_front.set_transparency(StandardMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS)	
	##material_front.albedo_texture = tex #!!!
	#material_front.albedo_texture = tex
	#mesh_instance.set_surface_override_material(1,material_front)	
		##
	###Card back/edge
	##material_back = StandardMaterial3D.new()
	##material_back.set_transparency(StandardMaterial3D.TRANSPARENCY_ALPHA_SCISSOR)
	###material_back.albedo_texture = card_albedo_texture
	##mesh_instance.set_surface_override_material(0,material_back)	
	###self.card2dviewport = viewport
	###self.card = viewport.card
	##print("!")
		#
	#pass
