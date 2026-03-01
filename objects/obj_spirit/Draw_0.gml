var c = c_purple;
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