if(box_type == BOX_TYPES.PHYSIC){
	draw_self()
}

if(box_type == BOX_TYPES.SPIRIT && global.WORLD_MODE = WORLD_MODES.SPIRIT){
	if(!can_toggle){
		draw_glow(c_red);		
		draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,0,c_red,image_alpha);
	}else{
		draw_self();
	}
}else
if(box_type == BOX_TYPES.SPIRIT && global.WORLD_MODE = WORLD_MODES.PHYSIC){
	if(can_toggle){
		draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,0,c_red,image_alpha);				
	}else{
		draw_self();
	}	
}