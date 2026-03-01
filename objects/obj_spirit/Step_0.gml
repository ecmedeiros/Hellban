var up = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));
var down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
var left = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
var right = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));

var prev_x = x;
var prev_y = y;

var dx = 0;
var dy = 0;

image_alpha = 0.7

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
	
	if(!instance_position(new_x,new_y,obj_wall) && global.WORLD_MODE == WORLD_MODES.SPIRIT){
		
		var box = instance_position(new_x,new_y,obj_box);
		var esp_box = instance_position(new_x,new_y,obj_espiritual);
		var candle = instance_position(new_x,new_y, obj_button)
		
		if(!esp_box && !box || box && box.box_type == BOX_TYPES.PHYSIC || esp_box && esp_box.box_type == BOX_TYPES.PHYSIC){
			x = new_x;
			y = new_y;		
		}
		
	}
}

if(change_timer >= 0){
	change_timer--
}

if(place_meeting(x,y,obj_player)) {	
	if(global.WORLD_MODE == WORLD_MODES.SPIRIT && change_timer <= 0){
		global.WORLD_MODE = WORLD_MODES.PHYSIC
		instance_destroy()
		audio_play_sound(sfx_voltar,0,0);
	}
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