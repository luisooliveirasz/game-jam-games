hspd = 0;
vspd = 0;

liftSpeedX = 0;
liftSpeedY = 0;

facing = FACING_RIGHT;

xScale = 1;
yScale = 1;
xScaleMax = 1;
yScaleMax = 1;

onGround = false;

enum GUMBA_STATES
{
	FREE,
	DEAD,
	TOTAL
}

walkSpeed = 0.5;

deadTime = 15;
deadTimer = 0;

blah = false; //Killed the player

kicking = false;

var freeUpdate = function()
{
	var bboxSide;
	if (hspd > 0)
	{
		bboxSide = bbox_right;
	}
	else
	{
		bboxSide = bbox_left;
	}
	
	if (!position_meeting(bboxSide, y + 1, oWall) || place_meeting(x + hspd, y, oWall))
	{
		if (facing == 1)
		{
			facing = -1;
		}
		else
		{
			facing = 1;
		}
	}
	hspd = walkSpeed * facing;
	
	if (instance_exists(oPlayer))
	{
		if (!blah)
		{
			var oldMask = mask_index;
			mask_index = sGumbaMask;
			if (place_meeting(x, y - 1, oPlayer) && oPlayer.bbox_bottom <= bbox_bottom && !kicking)
			{
				kicking = true;
				alarm[0] = 10;
				//Die
				with (oPlayer)
				{
					PlayerJump(false, false);
					var snd = choose(Jump_in_enemy_head_1, Jump_in_enemy_head_2);
					audio_play_sound(snd, 0, false);
				}
				if (global.mushroomCurrentEffect != MUSH_EFFECTS.SMALLER)
				{
					deadTimer = deadTime;
					return GUMBA_STATES.DEAD;
				}
			}
			mask_index = oldMask;
			if (!kicking)
			{
				if (global.playerInvincibleTimer <= 0)
				{
					if (place_meeting(x, y, oPlayer))
					{
						KillPlayer();
						blah = true;
					}
				}
			}
		}
	}
}

var deadBegin = function()
{
	xScale = 1.6;
	yScale = 0.4;	
}

var deadUpdate = function()
{
	if (deadTimer > 0)
	{
		deadTimer--;
	}
	else
	{
		instance_destroy();
	}
}

stMachine = new StateMachine(GUMBA_STATES.TOTAL, GUMBA_STATES.FREE);
stMachine.AddState(GUMBA_STATES.FREE, freeUpdate);
stMachine.AddState(GUMBA_STATES.DEAD, deadUpdate, deadBegin);