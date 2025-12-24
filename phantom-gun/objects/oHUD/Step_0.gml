if (room != rMenu && !global.playerDead && room != rFinal && room != rControls)
{
	hudAlpha = Approach(hudAlpha, 1, 0.02);
}
else
{
	hudAlpha = Approach(hudAlpha, 0, 0.02);
}

if (room == rFinal)
{
	hudAlpha = 0.0;
}

if (global.playerLife < 0)
{
	global.playerLife = 0;
}
heartsScale[global.playerLife] = lerp(heartsScale[global.playerLife], 0, 0.15);

ectoplasmValue = lerp(ectoplasmValue, global.ectoplasm * ectoplasmPixelsHeight, 0.15);

if (global.weaponSlot == 1)
{
	slot1X = lerp(slot1X, slotsXStart, .15);
	slot2X = lerp(slot2X, slotsXStart + slotsXOffset, .15);
	gunX = lerp(gunX, gunXStart + weaponsXOffset, .15);
	weaponX = lerp(weaponX, weaponXStart, .15);
}
else
{
	slot2X = lerp(slot2X, slotsXStart, .15);
	slot1X = lerp(slot1X, slotsXStart + slotsXOffset, .15);
	gunX = lerp(gunX, gunXStart, .15);
	weaponX = lerp(weaponX, weaponXStart + weaponsXOffset, .15);
}

gunXScale = lerp(gunXScale, 1.0, .15);
gunYScale = lerp(gunYScale, 1.0, .15);
gunAngleApproach = lerp(gunAngleApproach, gunAngleStart, .15);

weaponXScale = lerp(weaponXScale, 1, 0.15);
weaponYScale = lerp(weaponYScale, 1, 0.15);
weaponAngleApproach = lerp(weaponAngleApproach, weaponAngleStart, .15);

if (!instance_exists(oBoss))
{
	barValue = 0;
}