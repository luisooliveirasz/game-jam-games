var magnitude = 0.75;
//var dir = random_range(180, 360);
var xx = x + (collided && waitTimer > 0 ? random_range(-magnitude, magnitude) : 0);
var yy = y + (collided && waitTimer > 0 ? random_range(-magnitude, magnitude) : 0);
draw_sprite_ext(sprite_index, image_index, xx, yy, xScale * image_xscale, yScale * image_yscale, image_angle, image_blend, image_alpha);