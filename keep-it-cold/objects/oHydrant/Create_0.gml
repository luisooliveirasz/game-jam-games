event_inherited();

lostType = LOST_TYPE.BEAT;
sound = snBeatHydrant;

if (instance_exists(oPlayer))
{
	depth = oPlayer.depth - 1;
}