if (global.started && !global.final)
{
	colliding = instance_place(x, y, oPlayer);

	if (colliding != noone)
	{
		var _lostType = lostType;
		if (!colliding.lost)
		{
			var _sound = sound;
			with (colliding)
			{
				audio_stop_all();
				if (_sound != noone)
				{
					audio_play_sound(_sound, 0, 0);
				}
				lost = 1;
				image_index = 0;
				switch (_lostType)
				{
					case LOST_TYPE.NORMAL:
					{
						sprite_index = spriteLost;
					}
					break;
		
					case LOST_TYPE.BEAT:
					{
						sprite_index = spriteLostBeat;
					}
					break;
		
					case LOST_TYPE.BIRD:
					{
						sprite_index = spriteLostBird;
						other.sprite_index = sBirdIceCream;
					}
					break;
				}
			}
		
			if (object_index == oBird)
			{
			}
		}
	}
}