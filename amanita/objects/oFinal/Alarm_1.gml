sprite = sprite == spriteSleep ? spriteWakeUp : spriteSleep;
if (count > 6)
{
	sprite = spriteWakeUp;
	exit;
}
if (count % 2 == 0)
{
	alarm[1] = 20;
}
else
{
	alarm[1] = room_speed;
}