if (!used) {
    used = true;
	audio_play_sound(sfx_fireup,0,0)
    with (obj_box) {
        if (can_toggle) {
            if (box_type == BOX_TYPES.SPIRIT) {
                box_type = BOX_TYPES.PHYSIC;
            } else if (box_type == BOX_TYPES.PHYSIC) {
                box_type = BOX_TYPES.SPIRIT;
            }
        }
    }
}
image_index = 1;

