///@desc Global Setup
randomize();
display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);

global.axisVector = new Vector2(,);
global.debug = 0;
global.gpDeadzone = .2;
global.heatLevel = 0;

global.settings =
{
	volume : 1,
	fullscreen : 0,
	lang : LANGUAGE.ENGLISH,
	input :
	{
		keyboard : new KeyboardInput(),
		gamepad : new GamepadInput()
	}
}

ini_open(SAVEFILE);
if (file_exists(SAVEFILE))
{
	//global.settings[$ "musicVolume"] = ini_read_real("Settings", "music vol", 1);
	global.settings[$ "volume"] = ini_read_real("Settings", "volume", 1);
	global.settings[$ "fullscreen"] = ini_read_real("Settings", "fullscreen", 0);
	global.settings[$ "lang"] = ini_read_real("Settings", "language", 0);
}
ini_close();

//Apply settings
//audio_group_set_gain(agMusic, global.settings.musicVolume, 0);
//audio_group_set_gain(agSfx, global.settings.sfxVolume, 0);
audio_group_set_gain(audiogroup_default, global.settings.volume, 0);
window_set_fullscreen(global.settings.fullscreen);

global.debugText[0] = 0;
global.occluders = ds_list_create();
global.started = 0;
global.restarted = 0;
global.final = 0;
global.paused = 0;
global.scenerySpeed = SCENERY_SPEED;
global.layerHspd = global.scenerySpeed;
global.shadowsAlpha = .375;
global.shadowsSurface = surface_create(WIDTH, HEIGHT);
global.sunAngle = 65;
global.houseTimer = 0;
global.totalTime = 2.25 MINUTES;

decayMenuMusicVolume = 0;
menuMusicVolume = 1;
gain = 1;

createHouse = 1;
pauseBackground = -1;

room_goto(ROOM_START);
musga = audio_play_sound(mMenu, 1, 1);
