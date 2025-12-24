onGround = place_meeting(x, y + 1, oWall) || place_meeting(x, y + 1, oWall);

if (global.mushroomCurrentEffect == MUSH_EFFECTS.FLY)
{
	if (instance_exists(oSunFlower))
	{
		var sun = collision_line(x, y, x, y + 150, oSunFlower, false, true);
		if (sun != noone)
		{
			if (x >= sun.bbox_left && x <= sun.bbox_right && y <= sun.bbox_top && y >= sun.bbox_top - sun.distance)
			{
				inSun = true;
				if (keyJump)
				{
					applyFly = true;
					vspd += -0.4;
				}
			}
			else
			{
				inSun = false;
			}
		}
		else
		{
			inSun = false;
		}
	}
}

if (place_meeting(x, y, oFadeBG))
{
	global.fadeBGTime = true;
}
else
{
	global.fadeBGTime = false;
}

if (global.started)
{
	if (!global.playerLocked && !instance_exists(oMushText) && !instance_exists(oTransition))
	{
		keyRight = InputMulticheck("keyRight");
		keyLeft = InputMulticheck("keyLeft");
		keyDown = InputMulticheck("keyDown");
		keyJumpPressed = InputMulticheckPressed("keyJump");
		keyJump = InputMulticheck("keyJump");
		keyUse = InputMulticheckPressed("keyUse");

		stMachine.Update();
	}
	else
	{
		hspd = 0;
		vspd = 0;
		sprite_index = sPlayer3;
	}
}

if (sprite_index == sPlayerComendo)
{
	hspd = 0;
	
	if (image_index >= 3 && playEatSnd)
	{
		var snd = audio_play_sound(Eating_Mushroom, 0, false);
		audio_sound_gain(snd, audio_sound_get_gain(snd) * 1.5, 0);
		playEatSnd = false;
	}
}
else
{
	playEatSnd = true;
}

if (finallyDead)
{
	sprite_index = deadSprite;
}

if (!global.playerInvincible && !dead)
{
	if (place_meeting(x, y, oDeathBox) || place_meeting(x, y, oSpike) || place_meeting(x, y, pEnemy) || place_meeting(x, y, pBullet)) //Hit kill
	{
		KillPlayer();
	}
}

else if (stMachine.State == PLAYER_STATES.FREE)
{
	//On safe ground
	if (position_meeting(x, y + 1, oWall) && position_meeting(bbox_left, y + 1, oWall) && position_meeting(bbox_right, y + 1, oWall))
	{
		global.playerLastX = x;
		global.playerLastY = y;
	}
}

if (global.mushroomCurrentEffect == MUSH_EFFECTS.FLY)
{
	if (!instance_exists(oWings) && !dead && !instance_exists(oTransition))
	{
		wings = instance_create_depth(x - 2, y + 5, depth, oWings);
		wings.owner = id;
	}
}
else
{
	if (instance_exists(wings))
	{
		instance_destroy(wings);
	}
}

if (global.mushroomTimer > 0)
{
	global.mushroomTimer--;
}
else
{
	MushroomEffectReset();
}

if (global.playerInvincibleTimer > 0)
{
	global.playerInvincibleTimer--;
	global.playerInvincible = true;
}
else
{
	global.playerInvincible = false;
}

if (final)
{
	sprite_index = Player_caida;
	MushroomEffectReset();
	global.uiAlpha = 0;
}