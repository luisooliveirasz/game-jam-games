// Ectoplasm bar
// Icons
draw_set_alpha(hudAlpha);
draw_sprite(sHUDBG, 0, 0, 0);
draw_sprite(sCoinsBG, 0, DISPLAY_WIDTH, 0);
draw_sprite(sSlot, 0, gunX, 29)
draw_sprite(sSlot, 1, weaponX + 2, 44.5);

var i = 0;
repeat (global.ectoplasm + 1)
{
	if (i == global.ectoplasm)
	{
		ectoplasmScaleArray[i] = lerp(ectoplasmScaleArray[i], 0, 0.2);
	}
	else
	{
		ectoplasmScaleArray[i] = lerp(ectoplasmScaleArray[i], 1, 0.15);
	}
	
	gpu_set_fog(true, #0D001A, 1, 0);
	draw_sprite_ext(sEctoplasm, 0, gunX + 1 + 22 + (i * 12), 29 + 1, ectoplasmScaleArray[i], ectoplasmScaleArray[i], 0, c_white, hudAlpha);
	draw_sprite_ext(sEctoplasm, 0, gunX + 1 + 22 + (i * 12), 29 - 1, ectoplasmScaleArray[i], ectoplasmScaleArray[i], 0, c_white, hudAlpha);
	draw_sprite_ext(sEctoplasm, 0, gunX - 1 + 22 + (i * 12), 29 + 1, ectoplasmScaleArray[i], ectoplasmScaleArray[i], 0, c_white, hudAlpha);
	draw_sprite_ext(sEctoplasm, 0, gunX - 1 + 22 + (i * 12), 29 - 1, ectoplasmScaleArray[i], ectoplasmScaleArray[i], 0, c_white, hudAlpha);
	gpu_set_fog(false, c_black, 0, 0);						  
	draw_sprite_ext(sEctoplasm, 0, gunX +     22 + (i * 12), 29, ectoplasmScaleArray[i], ectoplasmScaleArray[i], 0, c_white, hudAlpha);
	++i;
}

// Hearts
var _x = heartsXPos;
var _y = heartsYPos;
var i = 0;
repeat (global.playerLife + 1)
{
	{
		gpu_set_fog(true, #0D001A, 1, 0);
		draw_sprite_ext(sHeart, 0, _x - 1, _y + 1, heartsScale[i], heartsScale[i], 0, c_white, hudAlpha);
		draw_sprite_ext(sHeart, 0, _x - 1, _y - 1, heartsScale[i], heartsScale[i], 0, c_white, hudAlpha);
		draw_sprite_ext(sHeart, 0, _x + 1, _y + 1, heartsScale[i], heartsScale[i], 0, c_white, hudAlpha);
		draw_sprite_ext(sHeart, 0, _x + 1, _y - 1, heartsScale[i], heartsScale[i], 0, c_white, hudAlpha);
		gpu_set_fog(false, c_black, 0, 0);
	}
	draw_sprite_ext(sHeart, 0, _x, _y, heartsScale[i], heartsScale[i], 0, c_white, hudAlpha);
	_x += heartsSeparation;
	++i;
}

var color1, color2;

if (global.weaponSlot == 0)
{
	color1 = #6CB9C9;
	color2 = #0D001A;
}
else
{
	color1 = #0D001A;
	color2 = #6CB9C9;
}

gpu_set_fog(true, color1, 1, 0);
draw_sprite_ext(sGun, 0, gunX - 1, 37 + 1 + yBuff, gunXScale, gunYScale, 0, c_white, hudAlpha);
draw_sprite_ext(sGun, 0, gunX - 1, 37 - 1 + yBuff, gunXScale, gunYScale, 0, c_white, hudAlpha);
draw_sprite_ext(sGun, 0, gunX + 1, 37 + 1 + yBuff, gunXScale, gunYScale, 0, c_white, hudAlpha);
draw_sprite_ext(sGun, 0, gunX + 1, 37 - 1 + yBuff, gunXScale, gunYScale, 0, c_white, hudAlpha);
gpu_set_fog(false, c_black, 0, 0);
draw_sprite_ext(sGun, 0, gunX, 37 + yBuff, gunXScale, gunYScale, 0, c_white, hudAlpha);

gpu_set_fog(true, color2, 1, 0);
draw_sprite_ext(sWeapon, 0, weaponX - 1, 50 - 1 + yBuff, -weaponXScale, weaponYScale, -90, c_white, hudAlpha);
draw_sprite_ext(sWeapon, 0, weaponX - 1, 50 + 1 + yBuff, -weaponXScale, weaponYScale, -90, c_white, hudAlpha);
draw_sprite_ext(sWeapon, 0, weaponX + 1, 50 - 1 + yBuff, -weaponXScale, weaponYScale, -90, c_white, hudAlpha);
draw_sprite_ext(sWeapon, 0, weaponX + 1, 50 + 1 + yBuff, -weaponXScale, weaponYScale, -90, c_white, hudAlpha);
gpu_set_fog(false, c_black, 0, 0);
draw_sprite_ext(sWeapon, 0, weaponX,     50 + yBuff, -weaponXScale, weaponYScale, -90, c_white, hudAlpha);

var b = 16;

draw_sprite_ext(sNewMoeda, 0, DISPLAY_WIDTH - b * 0.4 - 2, b, 1, 1, 0, c_white, hudAlpha);

draw_set_halign(fa_right);
draw_set_valign(fa_middle);
draw_set_font(fGame);

var str = string(global.coins);
if (string_length(str) == 1)
{
	str = string_insert("0", str, 1);
}

DrawTextOutlined(DISPLAY_WIDTH - b * 0.8 - 2, b - 4, str, #6CB9C9, #0D001A, 1);

draw_set_font(-1);
draw_set_halign(-1);
draw_set_valign(-1);

draw_set_alpha(1);

// Boss bar
if (instance_exists(oBoss))
{
	drawBossBar = true;
}

//var str = "kiasdiaosji\nasoi";
//for (var i = 1; i < string_length(str); i++)
//{
//	if (string_char_at(str, i) == "\n")
//	{
//		show_message(i);
//	}
//}

if (room != rBoss)
{
	drawBossBar = false;
}

if (drawBossBar)
{
	
	
	var _x = DISPLAY_WIDTH * 0.5;
	var _y = DISPLAY_HEIGHT - barYBorder;
		
	draw_set_alpha(barAlpha);
	draw_sprite(Hud_Vida_boss, 0, _x, _y);

	draw_set_color(barColor);
	draw_rectangle(_x + (barWidth * 0.5) + 1, _y - barHeight, (_x + (barWidth * 0.5)) - ((barWidth / maxLife) * (maxLife - barValue)) - (2 * ((maxLife - life) / maxLife)), _y - 1, false);
	draw_set_color(c_white);
	draw_set_alpha(1);
}

var minutes = ZerosFill(global.speedrunTimerMinutes, 2);
var seconds = ZerosFill(global.speedrunTimerSeconds, 2);
var time = minutes + ":" + seconds + ":";
var frames = ZerosFill(global.speedrunTimerFrames, 2);

var _x = 2;
var _y = DISPLAY_HEIGHT + 3;

draw_set_valign(fa_bottom);
draw_set_font(fGame);
draw_set_alpha(global.speedrunTimerAlpha);

display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);

draw_set_color(#0D001A);
draw_rectangle(0, _y - 7, 35, _y - string_height(time) + 2, false);
draw_rectangle(0, _y - 7, 47, _y - (string_height(time) * 0.75), false);
draw_set_color(c_white);

DrawTextOutlinedScaled(_x,                       _y, time, #6CB9C9, #0D001A, 1, global.speedrunTimerXScale, global.speedrunTimerYScale);
DrawTextOutlinedScaled(_x + string_width(time) * global.speedrunTimerXScale, (_y - 1.5) + string_height(time) * global.speedrunTimerYScale * 0.5 - string_height(frames) * 0.5 * global.speedrunTimerYScale, frames, #6CB9C9, #0D001A, 0.75 , global.speedrunTimerXScale * 0.75, global.speedrunTimerYScale * 0.75);

display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);

draw_set_alpha(1);
draw_set_font(-1);
draw_set_valign(-1);
