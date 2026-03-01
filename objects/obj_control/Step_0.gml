 /*var win = true;


with (obj_target) {
    var block = instance_position(x, y, obj_player);
    if (block == noone || block.value != value) {
        win = false;
    }
}

if (win) {
    with (obj_transition) {
        transition_mode = 1;    
        transition_progress = 1; 
        next_room = rm_02;       
    }
}





if (keyboard_check_pressed(ord("R"))) {
    room_restart();
}
*/

if(keyboard_check_pressed(vk_backspace))
{
	x_trans-=5;	
}

var win = true; 
if room==rm_menu win=false;

with (obj_target) 
{
    var block = instance_position(x, y, obj_player);
	show_debug_message(block);
    if (block == noone || global.WORLD_MODE == WORLD_MODES.SPIRIT)
	{
        win = false; 
    }
}

if (win) 
{
	switch(room) 
		{
			case rm_01: room_transition(rm_02,8,60); break;
			case rm_02: room_transition(rm_03,8,60); break;
			case rm_03: room_transition(rm_04,8,60); break;
			case rm_04: room_transition(rm_05,8,60); break;
			case rm_05: room_transition(rm_06,8,60); break;
			case rm_06: room_transition(rm_07,8,60); break;
			case rm_07: room_transition(rm_end,8,60); break;
			//case rm_08: next_room = rm_09; break;
			//case rm_09: next_room = rm_10; break;
			//case rm_10: next_room = rm_menu; break;
			//case rm_b01: next_room = rm_b02 break;
			//case rm_b02: next_room = rm_b03 break;
			//case rm_b03: next_room = rm_menu; break;
			//case rm_b04: next_room = rm_b05; break;
			//case rm_b05: next_room = rm_menu; break;
		}
    
}




if (keyboard_check_pressed(ord("R"))) {
	room_transition(room,8,40)
	global.WORLD_MODE = WORLD_MODES.PHYSIC
}
	if (keyboard_check_pressed(ord("M"))) 
	{
		if(audio_sound_get_gain(snd_track) <= 0) {
			audio_sound_gain(snd_track,1,0);
		}else{
		audio_sound_gain(snd_track,0,0);
	}
}

	//if (keyboard_check_pressed(ord("B"))) 
	//{
	//	if (room_previous(room) != -1) 
	//	{
    //    room_goto(room_previous(room));
	//	}
	//}

//if (room==rm_menu)
//{
//	if (keyboard_check_pressed(ord("Q"))) 
//	{
//		room_goto(rm_01);
//	}

//	if (keyboard_check_pressed(ord("E"))) 
//	{
//		room_goto(rm_b01);
//	}
//}
//else if (room==rm_b01 || room==rm_b02 || room==rm_b03)
//{
//		if (keyboard_check_pressed(ord("Q"))) 
//	{
//		room_goto(rm_menu);
//	}
//}


