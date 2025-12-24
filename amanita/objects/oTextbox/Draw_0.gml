var xx = round(x);
var yy = round(y);
var pointerH = sprite_get_height(sPointer2);
DrawSetText(font, fa_center, fa_bottom);

var yscale = (textCurrent != "" ? ((string_height(textCurrent) + 4) * scale) : ((string_height("A") + 4) * scale));
//draw_sprite_ext(sSpeechBubble, 0, xx, yy - pointerH, (((string_width(textCurrent) + 18) * scale) / sprite_get_width(sSpeechBubble)), yscale / sprite_get_height(sSpeechBubble), 0, c_white, alpha);
//draw_sprite_ext(sPointer2, 0, xx, yy - 1 - pointerH, pointerScale, 1, 0, c_white, alpha);

draw_text_transformed(xx, yy + 2 - pointerH, textCurrent, scale, scale, 0);

DrawSetText(-1, -1, -1);
