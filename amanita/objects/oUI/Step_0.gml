var i = 0;
var step = .3;

repeat (3)
{
	if (i == global.itemSelected)
	{
		slotsBuff[i] = lerp(slotsBuff[i], slotBuffMax, step);
	}
	else
	{
		slotsBuff[i] = lerp(slotsBuff[i], 0, step);
	}
	i++;
}

var oldItem = global.itemSelected;

var k1 = keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"));

if (k1)
{
	global.itemSelected++;
	if (global.itemSelected >= ds_list_size(global.inventory))
	{
		global.itemSelected = 0;
	}
}

if (gamepad_is_connected(global.device))
{
	var k4 = gamepad_button_check_pressed(global.device, gp_shoulderl) || gamepad_button_check_pressed(global.device, gp_shoulderlb);
	var k5 = gamepad_button_check_pressed(global.device, gp_shoulderr) || gamepad_button_check_pressed(global.device, gp_shoulderrb);
	global.itemSelected += k5 - k4;
}

var size;
if (!ds_list_empty(global.inventory))
{
	size = ds_list_size(global.inventory) - 1;
}
else
{
	size = 0;
}

global.itemSelected = clamp(global.itemSelected, 0, size);

if (oldItem != global.itemSelected)
{
	audio_play_sound(snSwitchMenu, 0, false);
}

global.itemSelected = clamp(global.itemSelected, 0, 2);

alpha = Approach(alpha, global.uiAlpha, .05);

if (global.mushroomTimer > 0)
{
	barAlphaTarget = 1;
}
else
{
	barAlphaTarget = 0;
}

barAlpha = Approach(barAlpha, barAlphaTarget, .05);