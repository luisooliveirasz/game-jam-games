if (sprite == spriteSleep)
{
	sprite = spriteWakeUp;
	alarm[0] = room_speed * 2.5;
}
else
{
	sprite = spriteSleep;
	alarm[0] = 5;
}