// Inherit the parent event
event_inherited();

enum BOSS_STATES
{
	START,
	FREE,
	TRACK_PLAYER,
	ATTACK_01,
	ATTACK_02,
	ATTACK_03,
	DEAD,
	TOTAL
}

lerpAlpha = false;

maxLife = 1500;
life = maxLife;

shadowType = SHADOW_TYPES.BOSS;

walkSpeed = 1.0;
walkAccel = 0.15;

invincible = false;
invincibleTime = room_speed * 0.5;
invincibleTimer = 0;

barWidth = 142;
barHeight = 9;
barYBorder = 5;

barColor = c_black;
barAlpha = 0;

barValue = 0;

startTime = room_speed * 2;
startTimer = startTime;

purifyTime = global.purifyTime * 3;
purifyTimer = purifyTime;

maxBullets = 7;
bullets = 0;
bulletsArray = [];

attackTime = room_speed * 2;
attackTimer = attackTime;
nextState = 0;

canPurify = true;

rotBulletYOffset = -10;

attack01ShootDelay = room_speed * 0.5;

attack02IdleTimer = 0;
attack02MaxBullets = 3;
attack02Bullets = attack02MaxBullets;
attack02BulletsDir = -15;

attack03StartTime = room_speed * 0.5;
attack03StartTimer = 0;
attack03DashTime = room_speed * 0.25;
attack03DashTimer = 0;
attack03MaxDashes = 4;
attack03Dashes = attack03MaxDashes;

afterAttack03Time = room_speed;
afterAttack03Timer = 0;

attacks0102Num = 0;

dashing = false;
dashSpeed = 4.5;
dashDistance = 700;

beforeDashX = 0;
beforeDashY = 0;

stage = 0;

trackPlayerTime = room_speed * 2;
trackPlayerTimer = 0;

handsDis = 16.25;

hand1 = instance_create_depth(x - 13, y - 8, depth, oBossLeftHand);
hand2 = instance_create_depth(x + 13, y - 8, depth, oBossRightHand);

hand1.direction = 180;
hand1.dis = handsDis;
hand1.owner = id;

hand2.direction = 0;
hand2.dis = handsDis;
hand2.owner = id;

hat = noone;

shadow = instance_create_depth(x, y, depth, oShadow);
shadow.owner = id;
drawShadow = false;

alarm[6] = 1;

passingSound = noone;

Die = function()
{
	
}

EndStep = function()
{
	hand1.UpdatePosition();
	hand2.UpdatePosition();
	with (pBossBullet)
	{
		depth = -bbox_bottom;
	}
	shadow.UpdatePosition();
}

TrackPlayer = function(_speed)
{	
	direction = point_direction(x, y, oPlayer.x, oPlayer.y);
	
	xSpeed = Approach(xSpeed, lengthdir_x(_speed, direction), walkAccel);
	ySpeed = Approach(ySpeed, lengthdir_y(_speed, direction), walkAccel);
}

Animation = function()
{
	var face = sign(oPlayer.x - x);
	if (face != 0)
	{
		facing = -face;
	}
}

StartUpdate = function()
{
	oCamera.target = id;
	if (startTimer > 0)
	{
		startTimer--;
	}
	else
	{
		trackPlayerTimer = trackPlayerTime;
		return BOSS_STATES.TRACK_PLAYER;
	}
	
	// Health bar
	barAlpha = Approach(barAlpha, 1, 0.05);
	barValue = Approach(barValue, life, 13.5);
}

FreeUpdate = function()
{
	if (life <= 0)
	{
		return BOSS_STATES.DEAD;
	}
	
	hand1.open = false;
	hand2.open = false;
	hand1.direction = 180;
	hand2.direction = 0;
	
	//TrackPlayer(walkSpeed);
	maxXScale = 1;
	xSpeed = 0;
	ySpeed = 0;
	
	if (stage == 0)
	{
		if (attackTimer > 0)
		{
			attackTimer--;
		}
		else
		{
			attacks0102Num++;
			
			var chance = random(1);
			var newState;
			
			if (!global.playerDead)
			{
				if (life <= maxLife * 0.4)
				{
					if (chance >= 0.8)
					{
						newState = BOSS_STATES.ATTACK_03;
					}
					else if (chance >= 0.55)
					{
						newState = BOSS_STATES.TRACK_PLAYER;
					}
					else if (chance >= 0.275)
					{
						newState = BOSS_STATES.ATTACK_02;
					}
					else
					{
						newState = BOSS_STATES.ATTACK_01;
					}
			
					if (newState == BOSS_STATES.TRACK_PLAYER)
					{
						trackPlayerTimer = trackPlayerTime;
					}
				}
				else
				{
					var chance = random(1);
					if (chance >= 0.6)
					{
						newState = BOSS_STATES.TRACK_PLAYER;
					}
					else if (chance >= 0.30)
					{
						newState = BOSS_STATES.ATTACK_02;
					}
					else
					{
						newState = BOSS_STATES.ATTACK_01;
					}
			
					if (newState == BOSS_STATES.TRACK_PLAYER)
					{
						trackPlayerTimer = trackPlayerTime;
					}
				}
			
				return newState;
			}
		}
	}
}

DeadBegin = function()
{
	with (oGame)
	{
		musicGain = 0;
	}
	
	ScreenShake(10, 30);
	hat = instance_create_depth(x, y, depth, oBossHat);
}

DeadUpdate = function()
{
	xSpeed = 0;
	ySpeed = 0;
	
	lerpAlpha = true;
	
	if (image_alpha <= 0)
	{
		if (global.purifiedEnemy == id)
		{
			global.purifiedEnemy = noone;
		}
		
		instance_destroy(hand1);
		instance_destroy();
		instance_destroy(hand2);
	}
}

Attack01Begin = function()
{
	audio_play_sound(Boss_Orb_Charge, 0, false);
	
	bullets = maxBullets;
	var angleIncrease = 360 / bullets;
	var i = 0;
	repeat (bullets)
	{
		var blt = instance_create_depth(x, y + rotBulletYOffset, depth, oBossRotatingBullets);
		blt.direction = angleIncrease * i;
		blt.dis = 32;
		blt.owner = id;
		blt.pos = i;
		++i;
	}
}

Attack01Update = function()
{
	if (life <= 0)
	{
		return BOSS_STATES.DEAD;
	}
	
	xSpeed = 0;
	ySpeed = 0;
	
	if (bullets <= 0)
	{
		attackTimer = attackTime;
		nextState++;
		return BOSS_STATES.FREE;
	}
	
	if (alarm_get(1) == -1)
	{
		alarm[1] = attack01ShootDelay;
	}
	
	var i = 0;
	var len = array_length(bulletsArray);
	var angIncrease = 360 / len;
	hand1.direction = direction - 180;
	hand1.open = true;
	hand2.direction = direction;
	hand2.open = true;
	repeat (len)
	{
		bulletsArray[i].direction = angIncrease * i + direction;
		++i;
	}
}

Attack02Begin = function()
{
	audio_play_sound(Boss_Orb_Charge, 0, false);
	attack02BulletsDir = -15;
}

Attack02Update = function()
{
	if (life <= 0)
	{
		return BOSS_STATES.DEAD;
	}
	if (attack02Bullets <= 0)
	{
		attack02Bullets = attack02MaxBullets;
		attackTimer = attackTime;
		return BOSS_STATES.FREE;
	}
	
	xSpeed = 0;
	ySpeed = 0;
	
	if (attack02IdleTimer > 0)
	{
		attack02IdleTimer--;
	}
	else
	{
		if (attack02Bullets > 0)
		{
			if (alarm_get(3) == -1)
			{
				var dir = point_direction(x, y, oPlayer.x, oPlayer.y) + attack02BulletsDir;
				hand1.open = true;
				hand2.open = true;
				hand1.direction = dir;
				hand2.direction = dir;
				alarm[3] = 40;
			}
		}
	}
}

attack03Begin = function()
{
	shadow.fade = true;
	global.purifiedEnemy = noone;
	lerpAlpha = true;
	hat = instance_create_depth(x, y, depth, oBossHat);
	beforeDashX = x;
	beforeDashY = y;
	attack03Dashes = attack03MaxDashes;
	attack03StartTimer = attack03StartTime;
}

Attack03Update = function()
{	
	if (life <= 0)
	{
		if (instance_exists(hat))
		{
			instance_destroy(hat);
		}
		
		return BOSS_STATES.DEAD;
	}
	
	if (attack03Dashes <= 0)
	{
		var step = 0.1;
			
		dashing = false;
		if (afterAttack03Timer > 0)
		{
			afterAttack03Timer--;
			maxXScale = 0;
		}
		else
		{
			x = beforeDashX;
			y = beforeDashY;
			lerpScale = true;
			attackTimer = attackTime;
			if (instance_exists(hat))
			{
				instance_destroy(hat);
			}
			return BOSS_STATES.FREE;
		}
	}
	else
	{
		if (dashing)
		{
			shadow.fade = false;
			if (alarm_get(4) == -1)
			{
				alarm[4] = 10;
			}
			
			var step = 0.1;
			lerpAlpha = false;
			if (point_distance(x, y, oPlayer.x, oPlayer.y) >= dashDistance)
			{
				attack03Dashes--;
				dashing = false;
			}
		
			xSpeed = lengthdir_x(dashSpeed, direction);
			ySpeed = lengthdir_y(dashSpeed, direction);
		}
		else
		{
			shadow.fading = true;
			var step = 0.1;
			lerpAlpha = true;
			xSpeed = 0;
			ySpeed = 0;
			if (attack03StartTimer > 0)
			{
				
				attack03StartTimer--;
			}
			else
			{
				if (attack03DashTimer > 0)
				{
					attack03DashTimer--;
					xSpeed = 0;
					ySpeed = 0;
				}
				else
				{
					// Dash
					dashing = true;
				
					var centerX = oPlayer.x;
					var centerY = oPlayer.y;
					var diff = 45;
					var dir = choose(random_range(180 - diff, 180 + diff), random_range(-diff, diff));
				
					direction = dir - 180;
				
					var d = 350;
					x = centerX + lengthdir_x(d, dir);
					y = centerY + lengthdir_y(d, dir);
				
					xstart = x;
					ystart = y;
				
					afterAttack03Timer = afterAttack03Time;
					attack03DashTimer = attack03DashTime;
					
					passingSound = choose(Boss_Passing_001, Boss_Passing_002, Boss_Passing_003, Boss_Passing_004, Boss_Passing_005);
					
					audio_play_sound(passingSound, 0, false);
				}
			}
		}
	}
}

Attack03End = function()
{
	shadow.fade = false;
}

TrackPlayerUpdate = function()
{
	oCamera.target = oPlayer;
	
	if (trackPlayerTimer > 0)
	{
		trackPlayerTimer--;
		TrackPlayer(walkSpeed);
	}
	else
	{
		return BOSS_STATES.FREE;
	}
}

stMachine = new StateMachine(BOSS_STATES.TOTAL, BOSS_STATES.START);
stMachine.AddState(BOSS_STATES.START, StartUpdate);

stMachine.AddState(BOSS_STATES.FREE, FreeUpdate);

stMachine.AddState(BOSS_STATES.TRACK_PLAYER, TrackPlayerUpdate);
stMachine.AddState(BOSS_STATES.ATTACK_01, Attack01Update, Attack01Begin);
stMachine.AddState(BOSS_STATES.ATTACK_02, Attack02Update, Attack02Begin);
stMachine.AddState(BOSS_STATES.ATTACK_03, Attack03Update, attack03Begin, Attack03End);

stMachine.AddState(BOSS_STATES.DEAD, DeadUpdate, DeadBegin);

with (oHUD)
{
	CreateBossLifeBar(other.barYBorder, other.barWidth, other.barHeight, other.life, other.maxLife, other.barAlpha, other.barColor);
}
