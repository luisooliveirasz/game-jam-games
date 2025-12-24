spr = Hud1;
w = sprite_get_width(spr);
h = sprite_get_height(spr);

slotsBuff[2] = 0;
slotBuffMax = sprite_get_width(spr) * 0.125;

value = 0;
alpha = 0.0;

c = make_color_rgb(212, 30, 60);

barAlpha = 0.0;
barAlphaTarget = 0;