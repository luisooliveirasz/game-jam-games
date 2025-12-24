if (!done)
{
	nearby = distance_to_object(oPlayer) < distance && global.itemSelected == id;

	if (nearby)
	{
		var keyBuy = keyboard_check_pressed(vk_enter)    ||
					 keyboard_check_pressed(ord("Q"))    ||
					 keyboard_check_pressed(ord("E"))    ||
					 keyboard_check_pressed(ord("Z"))    ||
					 keyboard_check_pressed(ord("X"))    ||
					 keyboard_check_pressed(ord("C"))    ||
					 mouse_check_button_pressed(mb_left) ||
					 mouse_check_button_pressed(mb_right);
		
		var keyGamepad = false;
		if (gamepad_is_connected(global.device))
		{
			keyGamepad = gamepad_button_check_pressed(global.device, gp_shoulderl) ||
						 gamepad_button_check_pressed(global.device, gp_shoulderr) ||
						 gamepad_button_check_pressed(global.device, gp_shoulderlb) ||
						 gamepad_button_check_pressed(global.device, gp_shoulderrb);
		}
		
		if (keyBuy || keyGamepad)
		{
			if (type == ITEM.HEART)
			{
				if (global.coins >= cost)
				{
					if (global.playerLife == global.playerMaxLife)
					{
						{
							var txt = ["I don't do miracles.","Não faço milagres."]
							oSpeech.text = txt[global.lang];
							oSpeech.currentTextChars = 0;
							oSpeech.currentText = "";
						}
					}
					else
					{
						oSpeech.text = oSpeech.options[3][global.lang]
						done = true;
						global.coins -= cost;
						audio_play_sound(Buy, 0, false);
						
						global.currentItem = type;
						if (type == ITEM.HEART)
						{
							global.playerLife++;
							with (oHUD)
							{
								var i = 0;
								repeat (global.playerLife)
								{
									heartsScale[i] = 1;
									++i;
								}
							}
						}
					}
				}
				else
				{
					//var txt = ["I don't do it for free", "Não faço fiado."];
					var txt = ["I don't do it for free", "Não faço de graça."];
					oSpeech.text = txt[global.lang];
					oSpeech.currentTextChars = 0;
					oSpeech.currentText = "";
				}
			}
			else
			{
				if (global.coins >= cost)
				{
					done = true;
					oSpeech.text = oSpeech.options[3][global.lang];
					oSpeech.currentTextChars = 0;
					oSpeech.currentText = "";
					
					audio_play_sound(Buy, 0, false);
					
					global.coins -= cost;
					global.currentItem = type;
					if (type == ITEM.PURIFICATOR_RANGE)
					{
						global.purificatorRangeSkill = true;
					}
					else if (type == ITEM.PLASMA_BULLET)
					{
						global.ectoplasmSkill = true;
					}
				}
				else
				{
					var txt = ["I don't do it for free", "Não faço de graça."];
					oSpeech.text = txt[global.lang];
					oSpeech.currentTextChars = 0;
					oSpeech.currentText = "";
				}
			}
		}
	
		depth = oTable.depth - 2;
	}
	else
	{
		depth = oTable.depth - 1;
	}
}
else
{
	image_xscale = lerp(image_xscale, 0, 0.15);
	
	if (image_xscale <= 0.01)
	{
		instance_destroy();
	}
}
