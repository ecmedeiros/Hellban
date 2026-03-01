if(global.WORLD_MODE = WORLD_MODES.PHYSIC){
	background_c = #990D35;
	sprite_index = spr_player
}else{
	background_c = #885DB9;
	sprite_index = spr_player_sleeping
}
layer_background_blend(back_id,background_c)

var up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
var down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
var left = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
var right = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));

var prev_x = x;
var prev_y = y;

var dx = 0;
var dy = 0;
if(right){
	dx = 1;
}
if(left){
	dx = -1;
}
if(down){
	dy = 1;
}
if(up){
	dy = -1;
}



if(dx != 0 || dy != 0){
	var new_x = x + dx * GRID_SIZE;
	var new_y = y + dy * GRID_SIZE;	
	audio_play_sound(sfx_push,0,0);
	if(!instance_position(new_x,new_y,obj_wall) && global.WORLD_MODE == WORLD_MODES.PHYSIC){
		var box = instance_position(new_x,new_y,obj_box);
		var esp_box = instance_position(new_x,new_y,obj_espiritual);
		var candle = instance_position(new_x,new_y, obj_button)
		
		
		if(box && box.object_index == obj_box && box.box_type == BOX_TYPES.PHYSIC || esp_box && esp_box.object_index == obj_espiritual && esp_box.box_type == BOX_TYPES.PHYSIC){
			var box_new_x = box.x + dx * GRID_SIZE;
			var box_new_y = box.y + dy * GRID_SIZE;
			
			var box_in_new_positon = instance_position(box_new_x,box_new_y, obj_box)
			
			if (!instance_position(box_new_x, box_new_y, obj_wall) &&
				!instance_position(box_new_x, box_new_y, obj_target) &&
				!instance_position(box_new_x,box_new_y, obj_button) &&
				(!box_in_new_positon || (box_in_new_positon && box_in_new_positon.box_type == WORLD_MODES.SPIRIT))
				)
			{
				box.x = box_new_x; box.y = box_new_y;
				x = new_x; y = new_y;
				audio_play_sound(snd_walk, 1, false,2);
				audio_sound_pitch(snd_walk, random_range(0.95, 1.05));
			}
		}else if(candle){
			
		}else{
			x = new_x;
			y = new_y;	
		}
	}
}

if(change_timer >= 0){
	change_timer--
}

if(keyboard_check(vk_space) && change_timer <= 0){
	
	if(global.WORLD_MODE == WORLD_MODES.PHYSIC){
		
		var new_x_right = x + 1 * GRID_SIZE;
		var new_y_up = y + -1 * GRID_SIZE;
		var new_x_left = x + -1 * GRID_SIZE;
		var new_y_down = y + 1 * GRID_SIZE;
		
		if(instance_place(x,y,obj_box)) return;
		audio_play_sound(sfx_change, 1, false,0.8);

		if(!instance_place(new_x_right,y,obj_wall) && !instance_place(new_x_right,y,obj_box))
		{
			instance_create_layer(new_x_right,y,"Spirit",obj_spirit);	
		}else
		if(!instance_place(x,new_y_up,obj_wall) && !instance_place(x,new_y_up,obj_box))
		{
			instance_create_layer(x,new_y_up,"Spirit",obj_spirit);	
		}else
		if(!instance_place(new_x_left,y,obj_wall) && !instance_place(new_x_left,y,obj_box))
		{
			instance_create_layer(new_x_left,y,"Spirit",obj_spirit);	
		}else
		if(!instance_place(x,new_y_down,obj_wall) && !instance_place(x,new_y_down,obj_box))
		{
			instance_create_layer(x,new_y_down,"Spirit",obj_spirit);	
		}

		if(instance_exists(obj_spirit)) global.WORLD_MODE = WORLD_MODES.SPIRIT
	}
	
	change_timer = 20;
				
}


#region efeitos
if (x != prev_x || y != prev_y) 
{
    scale_state = 1;
    scale_timer = 0;
    image_xscale = scale_normal;
    image_yscale = scale_normal;
}


if (scale_state == 1) 
{
    scale_timer += 1;
    var p = clamp(scale_timer / scale_in_frames, 0, 1);
    image_xscale = lerp(scale_normal, scale_min, p);
    image_yscale = lerp(scale_normal, scale_min, p);

    if (p >= 1) 
	{
        scale_state = 2;
        scale_timer = 0;
    }
}
else if (scale_state == 2) 
{
    scale_timer += 1;
    if (scale_timer >= scale_hold_frames) 
	{
        scale_state = 3;
        scale_timer = 0;
    }
}
else if 
(scale_state == 3) 
{
    scale_timer += 1;
    var p2 = clamp(scale_timer / scale_out_frames, 0, 1);
    image_xscale = lerp(scale_min, scale_normal, p2);
    image_yscale = lerp(scale_min, scale_normal, p2);

    if (p2 >= 1) 
	{
        scale_state = 0;
        scale_timer = 0;
        image_xscale = scale_normal;
        image_yscale = scale_normal;
    }
}


if (dx > 0) 
{
    target_angle = 10;
} 
else if (dx < 0) 
{
    target_angle = -10;
} 
else if (dy != 0) 
{
    target_angle = 0;
} 
else 
{
    target_angle = 0;
}


image_angle = lerp(image_angle, target_angle, 0.5);


if (dx != 0 || dy != 0) 
{
    image_xscale = lerp(image_xscale, 0.9, 0.3);
    image_yscale = lerp(image_yscale, 1.1, 0.3);
} 
else 
{
    image_xscale = lerp(image_xscale, 1, 0.2);
    image_yscale = lerp(image_yscale, 1, 0.2);
}


#endregion