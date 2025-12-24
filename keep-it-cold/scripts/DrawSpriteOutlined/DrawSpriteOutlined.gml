/// @description draw_sprite_outlined(sprite, subimg, x, y, xscale, yscale, )
/// @param sprite
/// @param subimg
/// @param x
/// @param y
/// @param xscale
/// @param yscale
/// @param width
function DrawSpriteOutlined(spr, img, xx, yy, xs, ys, w) {
	gpu_set_fog(1, c_black, 1, 0);
	draw_sprite_ext(spr, img, xx - w, yy, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx + w, yy, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx, yy - w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx, yy + w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx + w, yy + w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx - w, yy - w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx + w, yy - w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx - w, yy + w, xs, ys, 0, c_white, 1);
	gpu_set_fog(0, c_white, 0, 0);
	draw_sprite_ext(spr, img, xx, yy, xs, ys, 0, c_white, 1);
}
