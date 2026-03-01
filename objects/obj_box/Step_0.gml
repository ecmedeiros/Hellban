if(global.WORLD_MODE == WORLD_MODES.PHYSIC && box_type == BOX_TYPES.PHYSIC){
	image_alpha = 1
}else if (global.WORLD_MODE == WORLD_MODES.SPIRIT &&  box_type == BOX_TYPES.SPIRIT) {
	image_alpha = 1;			
}
if(global.WORLD_MODE == WORLD_MODES.PHYSIC && box_type == BOX_TYPES.SPIRIT){
	image_alpha = .2
}else if (global.WORLD_MODE == WORLD_MODES.SPIRIT &&  box_type == BOX_TYPES.PHYSIC) {
	image_alpha = .2;			
}


if(box_type == BOX_TYPES.PHYSIC){
	sprite_index = spr_box_;
	if(can_toggle){
		image_index = 1;
	}else{
		image_index = 0;	
	}	
}else{
	sprite_index = spr_box
}

