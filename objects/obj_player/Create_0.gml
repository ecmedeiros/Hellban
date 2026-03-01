move_cooldown = 15;


scale_normal = 1;
scale_min = 0.8;
scale_in_frames = 6;    
scale_hold_frames = 2;  
scale_out_frames = 6;  

scale_state = 0;
scale_timer = 0;

image_xscale = scale_normal;
image_yscale = scale_normal;
can_move = true;
change_timer = 10;

background_c = #47100E;

lay_id = layer_get_id("Background");
back_id = layer_background_get_id(lay_id);
