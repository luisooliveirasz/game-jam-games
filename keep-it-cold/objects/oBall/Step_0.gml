// Inherit the parent event
event_inherited();

onGround = place_meeting(x, y + 1, oWall);

if (!onGround)
{
	vspd += GRAVITY * mass;
}

if (place_meeting(x, y + vspd, oWall))
{
	while (!place_meeting(x, y + sign(vspd), oWall))
	{
		y += sign(vspd);
	}
	
	vspd *= jumps > 0 ? -bounceDecay : -1.0;
	if (!instance_exists(oTransition))
	{
		var snd = audio_play_sound(snBall, 0, 0);
		audio_sound_gain(snd, (sndLevel * global.settings.volume) * 1.75, 0);
	}
	sndLevel *= (bounceDecay - .1);
	jumpSpd *= bounceDecay;
	jumps++;
}

x += hspd;

if (onGround && (abs(0 - vspd) < bounceDecay))
{
	vspd = 0;
}

y += vspd;

angle += 3.0 + (jumpSpd * .2);