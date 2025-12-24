keyLeft = KBGPMulticheck("keyLeft");
keyRight = KBGPMulticheck("keyRight");
keyJumpPressed = KBGPMulticheckPressed("keyJump");
keyJump = KBGPMulticheck("keyJump");
onGround = place_meeting(x, y + 1, oWall);

if (!global.started)
{
	image_speed = 0;
}

if (!lost && !global.final)
{
	if (!locked)
	{
		#region Jump
	
		if (keyJumpPressed)
		{
			jumpBuffer = jumpBufferMax;
		}

		if (jumpBuffer > 0)
		{
			jumpBuffer--;
	
			if (onGround)
			{
				vspd = -jumpSpd;
				var snd = audio_play_sound(snJump, 0, 0);
				audio_sound_gain(snd, global.settings.volume * .7, 0);
			}
		}
	
		#endregion

		if (onGround)
		{
			if (global.started)
			{
				sprite_index = spriteWalk;
			}
			acc = groundAcc;
		}
		else
		{
			var oldSprite = sprite_index;
			if (vspd < 0)
			{
				sprite_index = spriteJump;
			}
			else
			{
				sprite_index = spriteFall;
			}
			if (oldSprite != sprite_index)
			{
				image_index = 0;
			}
		
			acc = airAcc;
			//Apply gravity
			vspd += grv;
		}

		//Apply fall multiply
		if (vspd < 0 && !keyJump)
		{
			grv = (maxGrv * lowJumpMultiply);	
		}
		else if (vspd > 0)
		{
			grv = maxGrv;
		}

		#region Animation

		if (hspd != 0)
		{
			image_speed = 1.5;
		}
		else
		{
			image_speed = 1;
		}

		#endregion

		var _hspd = (keyRight - keyLeft) * walkSpd;
		hspd = lerp(hspd, _hspd, acc);
	}
}
else
{
	hspd = 0;
	if (onGround)
	{
		vspd = 0;
	}
	else
	{
		vspd += grv;
	}
}

xScale = lerp(xScale, 1, .15);
yScale = lerp(yScale, 1, .15);