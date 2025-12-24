function Macros(){
	#macro DEBUG false
	#macro Dev:DEBUG true
	#macro ROOM_START rLevel01
	#macro Dev:ROOM_START rLevel01
	#macro SAVEFILE "savefile.sav"
	#macro WIDTH 320
	#macro HEIGHT 180
	#macro DISPLAY_WIDTH WIDTH * 2
	#macro DISPLAY_HEIGHT HEIGHT * 2
	#macro UP 1
	#macro DOWN 3
	#macro GRAVITY .375
	#macro SCENERY_SPEED -1.4
	#macro SECONDS * room_speed
	#macro MINUTES * room_speed * room_speed
	enum LOST_TYPE
	{
		NORMAL,
		BEAT,
		BIRD
	}
	enum LANGUAGE
	{
		PORTUGUESE,
		ENGLISH,
		SPANISH
	}
}