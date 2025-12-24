if (other.collected)
{
	exit;
}

other.collected = true;
global.coins++;
audio_play_sound(Coin_, 0, false);
