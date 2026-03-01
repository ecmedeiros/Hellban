
var cnt = steps_counter;


if (cnt < 0) cnt = 0;
if (cnt > 9999) cnt = 9999;


var s = string(cnt);
repeat (4 - string_length(s)) s = "0" + s;


var fase_atual = string(current_level);
if (string_length(fase_atual) < 2) fase_atual = "0" + fase_atual;

var fase_total = string(total_levels);
if (string_length(fase_total) < 2) fase_total = "0" + fase_total;


var texto1// ="FASE " + current_level//+ fase_atual + "/" + fase_total ;//+ " - " ;//+ s;
var texto2 =  s;

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);


var _yy=0
if (room==rm_end)
{	
	_yy=64
	texto1 = "OBRIGADO POR JOGAR";

	draw_set_color(#990035)
	draw_rectangle(0,0,room_width/2,room_height, false)
	draw_set_color(#885DB9)
	draw_rectangle(room_width/2,0,room_width,room_height, false)

	draw_set_color(c_white);

	draw_set_font(fnt_creditos)
	draw_text(room_width/2, 20+_yy, texto1);
	draw_text(room_width/2, 228+ _yy/2,"FEEDBACKS E SUGESTÕES SÃO MUITO BEM VINDOS.")
	draw_text(room_width/2, 164+ _yy, "ESPERO QUE TENHA GOSTADO!" );
	draw_text(room_width/2, 284+ _yy, "PRESSIONE        PARA JOGAR NOVAMENTE");
	draw_set_color(c_black);
	draw_set_color(c_white);
	draw_set_font(fnt_creditos)
	//draw_text(room_width/2, 384,"CRÉDITOS:\n MÚSICA: Chiptune Adventure Music by Migfus20\nhttps://freesound.org/s/683267/ -- License: Attribution 4.0\n ARTE DOS TILES: KENNEY\nhttps://kenney-assets.itch.io/1-bit-platformer-pack ")
	draw_text(room_width/2, 434, "Desenvolvido por Mrb4y")
	draw_set_font(fnt_titulo)
	draw_text(room_width/2, 68+ _yy, "HellBan");
	
	if(keyboard_check_pressed(ord("P"))) {
		room_transition(rm_01,8,60)
	}
}

draw_set_font(fnt_gui)
draw_text(room_width/2, 20+_yy, current_level);


		
if(room != rm_end){
	draw_text(65, 358, "MOVER");
	draw_sprite_ext(spr_setas,0,160,358,1.5,1.5,0,c_white,1);

	if (room != rm_01) {
		draw_text(100, 408, "REINICIAR");
		draw_sprite_ext(spr_teclas,0,205,418,1.5,1.5,0,c_white,1);
	}


	if (room != rm_01 && room != rm_02) {
		draw_text(675, 408, "PROJEÇÃO");
		draw_sprite_ext(spr_space,0,560,418,1.5,1.5,0,c_white,1);
	}
}	


show_debug_message(room)

//if (room==rm_b01 || room==rm_b02)// || room==rm_b03)
//{	draw_text(112, 172, "PRESSIONE");
//	draw_text(112, 256, "PARA\nREINICIAR");
//}




















/*
// ----- Draw GUI (obj_control) -----
var cnt = steps_counter;

// limita opcionalmente a 0..9999
if (cnt < 0) cnt = 0;
if (cnt > 9999) cnt = 9999;

// converte e preenche com zeros à esquerda até 4 dígitos
var s = string(cnt);
repeat (4 - string_length(s)) s = "0" + s;

// desenha no canto superior direito da GUI
draw_set_halign(fa_right);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(display_get_gui_width() - 20, 20, s);
