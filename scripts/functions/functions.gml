// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function draw_glow(c = c_purple){
	//var c = c_purple;
	var a = 0.3;

	// Glow
	gpu_set_blendmode(bm_add);
	draw_set_color(c);

	draw_sprite_ext(sprite_index, image_index, x-1, y, 1, 1, 0, c, a);
	draw_sprite_ext(sprite_index, image_index, x+1, y, 1, 1, 0, c, a);
	draw_sprite_ext(sprite_index, image_index, x, y-1, 1, 1, 0, c, a);
	draw_sprite_ext(sprite_index, image_index, x, y+1, 1, 1, 0, c, a);

	// Diagonais (mais forte)
	draw_sprite_ext(sprite_index, image_index, x-1, y-1, 1, 1, 0, c, a);
	draw_sprite_ext(sprite_index, image_index, x+1, y-1, 1, 1, 0, c, a);
	draw_sprite_ext(sprite_index, image_index, x-1, y+1, 1, 1, 0, c, a);
	draw_sprite_ext(sprite_index, image_index, x+1, y+1, 1, 1, 0, c, a);

	gpu_set_blendmode(bm_normal);

	// Sprite normal
	draw_self();
}