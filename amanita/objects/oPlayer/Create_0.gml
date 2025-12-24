event_inherited();

maxVspd = 5;

runAccel = 0.25;
maxRunSpeed = 1.5;
runSpeed = maxRunSpeed;

smallerSpeed = 0.5;
smallerScale = 0.5;
smallerJumpSpeed = -3.0;
smallerVarJumpTime = 4;
smallerEnded = false;

jumpGraceTime = 8;
jumpGraceTimer = 0;

varJumpTime = 12;
varJumpTimer = 0;
varJumpSpeed = 0;

jumpSpeed = -3.0;
jumpHBoost = 0.5;

superJumpSpeed = -8.5;

moveX = 0;

dead = false;
deadTime = 60;
deadTimer = 0;
deadSpeed = -3.5;
deadDecay = 0.9;
deadSprite = sHat;

ducking = false;

inControl = true;

hurted = false;
hurtedBy = noone;

hurtedTime = room_speed * .5;
hurtedTimer = 0;
hurtSpeed = -2.5;

respawnX = -1;
respawnY = -1;

mushXScale = 1;
mushYScale = 1;

hold = false;

jumpRememberTime = 12;
jumpRememberTimer = 0;

canUseEffect = true;

inSun = false;

applyFly = false;

flash = 0;

canJump = true;

wings = noone;

eating = false;

finallyDead = false;

hTime = 0; //Time after the smaller effect
test = false; //Same

strengthColor = c_red;
strengthCL = 0;
color = c_white;

finalTime = room_speed * 1.0;
finalTimer = finalTime;

final = false;

playFinalLand = true;
playEatSnd = true;

sprite_index = sPlayer3;

function PlayerJump(playsfx = true, playpart = true)
{
	var finalSpeed = jumpSpeed;

	jumpGraceTimer = 0;
	jumpRememberTimer = 0;
	varJumpTimer = varJumpTime;
	hspd += jumpHBoost * moveX;
	vspd = finalSpeed;
	varJumpSpeed = vspd;
	
	xScale = 0.8;
	yScale = 1.2;
	
	if (playsfx)
	{
		var snd = choose(Jump_1, Jump_2, Jump_3, Jump_4, Jump_5, Jump_6);
		var s = audio_play_sound(snd, 0, false);
		var gain = choose(1.0, 0.8, 0.6);
		audio_sound_gain(s, audio_sound_get_gain(s) * gain, 0);
	}
	
	if (playpart)
		part_particles_create(global.partSys, x, y, part, 3);
}

function PlayerMovement()
{
	var inputH = (keyRight - keyLeft);
	
	var mult = !hold ? 1 : .17;
	
	var finalSpeed = runSpeed;
	
	moveX = inputH * finalSpeed;
	
	if (abs(hspd) > runSpeed && sign(hspd) == inputH)
	{
	    hspd = Approach(hspd, moveX, runAccel * .75);
	}
	else
	{
	    hspd = Approach(hspd, moveX, runAccel);
	}
}

freeUpdate = function()
{
	if (global.final)
	{
		return PLAYER_STATES.FINAL;
	}
	
	if (dead)
	{
		return PLAYER_STATES.DEAD;
	}
	
	if (!eating)
	{
		if (global.mushroomCurrentEffect == MUSH_EFFECTS.STRENGTH)
		{
			strengthCL = Approach(strengthCL, .70, .02);
		}
		else
		{
			strengthCL = Approach(strengthCL, 0, .02);
		}
		
	if (global.mushroomCurrentEffect != MUSH_EFFECTS.FLY)
	{
		applyFly = false;
	}
	else
	{
		applyFly = true;
	}
	
	image_blend = merge_color(c_white, strengthColor, strengthCL);
	
	PlayerMovement();
	
	if (global.mushroomCurrentEffect == MUSH_EFFECTS.STRENGTH)
	{
		if (onGround)
		{
			var inst = instance_place(x + (hspd), y, oRock);
			if (inst != noone)
			{
				hold = true;
				inst.hspd = hspd * .75;
			}
			else
			{
				hold = false;
			}
		}
		else
		{
			hold = false;
		}
	}
	else
	{
		hold = false;
	}
	
	if (onGround && keyDown && !ducking)
	{
		ducking = true;
		xScale = 1.4;
		yScale = 0.6;
	}
	
	if (ducking && !keyDown)
	{
		ducking = false;
	}
	
	if (hspd != 0)
	{
		image_speed = 1;
		sprite_index = sPlayerWalk;
		
		var to = sign(hspd);
	    if (to != facing && ducking)
		{
			xScale = 0.8;
			yScale = 1.2;
		}
		facing = to;
	}
	else
	{
		sprite_index = sPlayer3;
	}
	
	if (vspd > 0)
	{
		sprite_index = sPlayerFall;
	}
	else if (vspd < 0)
	{
		sprite_index = sPlayerJump;
	}
	
	if (ducking)
	{
		sprite_index = Player_agachada;
	}
	
	//Using the mushroom effect
	if (keyUse && canUseEffect && onGround)
	{
		if (global.mushroomCurrentEffect == -1)
		{
			if (!is_undefined(global.inventory[| global.itemSelected]))
			{
				sprite_index = sPlayerComendo;
				eating = true;
			}
		}
		else
		{
			MushroomEffectReset();
		}
	}
	
	if (ducking)
	{
		hspd = 0;
		vspd = 0;
	}
	
	if (!onGround)
	{
		ducking = false;
	}
	
	if (varJumpTimer > 0)
	{
		varJumpTimer--;
	}
	
	if (onGround)
	{
		jumpGraceTimer = jumpGraceTime;
	}
	else if (jumpGraceTimer > 0)
	{
		jumpGraceTimer--;
	}
	
	if (jumpRememberTimer > 0)
	{
		jumpRememberTimer--;
	}
	
	//Jump
	{
		if (keyJumpPressed)
		{
			jumpRememberTimer = jumpRememberTime;
			
		}
		
		if (jumpRememberTimer > 0 && jumpGraceTimer > 0)
		{
			if (global.mushroomCurrentEffect == MUSH_EFFECTS.FLY)
			{
				if (!inSun)
				{
					PlayerJump();
				}
			}
			else
			{
				PlayerJump();
			}
		}
	}
	}
	
	if (!onGround)
    {
		if (varJumpTimer > 0)
		{
			if (keyJump)
			{
			    vspd = min(vspd, varJumpSpeed);
			}
			else
			{
			    varJumpTimer = 0;
			}
		}
		
		if (!applyFly)
		{
			var mult = (abs(vspd) < .2 && keyJump ? 0.5 : 1.0);

			vspd = Approach(vspd, maxVspd, .375 * mult);
		}
		else
		{
			if (!keyJump)
			{
				var mult = (abs(vspd) < .2 && keyJump ? 0.5 : 1.0);

				vspd = Approach(vspd, maxVspd, .375 * mult);
			}
			else
			{
				vspd = Approach(vspd, maxVspd * .125, .375);
			}
		}
	}
	
	if (global.mushroomCurrentEffect != MUSH_EFFECTS.SMALLER)
	{
		mushXScale = lerp(mushXScale, 1, 0.05);
		mushYScale = lerp(mushYScale, 1, 0.05);
		if (smallerEnded)
		{
			audio_play_sound(Shrink_Sound, 0, false);
			smallerEnded = false;
		}
		
		if (mushXScale >= 1 - .01 && test)
		{
			if (collision_line(x, y - 1, x, bbox_top, oWall, false, true))
			{
				dead = true;
				return;
			}
			if (place_meeting(x + 2, y, oWall))
			{
				while (place_meeting(x + 1, y, oWall))
				{
					x--;
				}
			}
			else
			{
				while (place_meeting(x - 1, y, oWall))
				{
					x++;
				}
			}
			if (place_meeting(x, y + 1, oWall))
			{
				while (place_meeting(x, y + 1, oWall))
				{
					y--;
				}
			}
			
			hTime = true;
			test = false;
		}
	}
	else
	{
		if (!smallerEnded)
		{
			audio_play_sound(Shrink_Sound, 0, false);
			hTime = false;
		}
		smallerEnded = true;
		test = true;
		mushXScale = lerp(mushXScale, smallerScale, 0.05);
		mushYScale = lerp(mushYScale, smallerScale, 0.05);
	}
	
	image_xscale = mushXScale;
	image_yscale = mushYScale;
	
	if (!ducking)
	{
		mask_index = sPlayerMask;
	}
	else
	{
		mask_index = sPlayerMaskDucking;
	}
	
	var oldMask = mask_index;
	mask_index = sPlayerDeathMask;
	if ((place_meeting(x, y, oWall) || place_meeting(x, y, oRock)) && !test)
	{
		dead = true;
	}
	mask_index = oldMask;
}

var deadBegin = function()
{
	PubsubPublish("Player died");
	deadTimer = deadTime;
}

var deadUpdate = function()
{
	sprite_index = deadSprite;
	depth = DEPTH_TOP;
	var t = get_timer() * 0.0001
	image_angle = sin(t * .06) * 5;
	hspd = 0;
	vspd = deadSpeed;
	deadSpeed *= deadDecay;
	
	if (instance_exists(wings))
	{
		instance_destroy(wings);
	}
	
	if (deadTimer > 0)
	{
		deadTimer--;
	}
	else
	{
		dead = false;
		return PLAYER_STATES.FREE;
	}
}

var deadEnd = function()
{
	var t = CreateTransition(room);
	t.onChange = function()
	{
		global.playerLife = global.playerMaxLife;
	}
	finallyDead = true;
}

var finalBegin = function()
{
	
}

var finalUpdate = function()
{
	strengthCL = Approach(strengthCL, 0, .02);
	
	image_blend = merge_color(c_white, strengthColor, strengthCL);

	hspd = 0;
	vspd = Approach(vspd, maxVspd, .375);
	if (!place_meeting(x, y + 1, oWall))
	{
		sprite_index = sPlayerFall;
	}
	else
	{
		if (playFinalLand)
		{
			audio_play_sound(Last_fall, 0, false);
			playFinalLand = false;
		}
		sprite_index = Player_caida;
		
		if (finalTimer > 0)
		{
			finalTimer--;
		}
		else
		{
			if (audio_is_playing(mCave))
			{
				audio_stop_sound(mCave);
			}
			
			with (oGame)
			{
				musicVolume = 1;
			}
			
			CreateTransition(rFinal);
			audio_play_sound(mAmbience, 0, true);
			final = true;
		}
	}
}

var finalEnd = function()
{
	
}

stMachine = new StateMachine(PLAYER_STATES.TOTAL, PLAYER_STATES.FREE);
stMachine.AddState(PLAYER_STATES.FREE, freeUpdate);
stMachine.AddState(PLAYER_STATES.DEAD, deadUpdate, deadBegin, deadEnd);
stMachine.AddState(PLAYER_STATES.FINAL, finalUpdate, finalBegin, finalEnd);

alarm[0] = 1;

//Particles
part = part_type_create();
part_type_life(part, 10, 30);
part_type_sprite(part, sSmoke, true, false, false);
part_type_direction(part, 202.5, 338.5, 0, 0);
part_type_speed(part, .05, .1, .01, 0);
part_type_alpha1(part, .5);