var ix = round(x);
var iy = ceil(y);

draw_set_alpha(shadowAlpha);
draw_sprite(sShadows, shadowType, ix, iy);
draw_set_alpha(1);
draw_sprite_ext(sprite_index, image_index, ix, iy, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
