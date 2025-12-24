surface_resize(application_surface, SURFACE_WIDTH, SURFACE_HEIGHT);
display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);
audio_group_load(agSFX);

depth = -9999;

randomize();

// Cursor
window_set_cursor(cr_none);
cursor_sprite = sCursor;

// Input keys
InputAdd("keyRight", [vk_right, ord("D")], [gp_padr, GP_AXIS.LRIGHT]);
InputAdd("keyUp", [vk_up, ord("W")],       [gp_padu, GP_AXIS.LUP   ]);
InputAdd("keyLeft", [vk_left, ord("A")],   [gp_padl, GP_AXIS.LLEFT ]);
InputAdd("keyDown", [vk_down, ord("S")],   [gp_padd, GP_AXIS.LDOWN ]);
InputAdd("keyEnter", [vk_enter, ord("Z")], [gp_face1]);
InputAdd("keyPause", [vk_escape],          [gp_start]);

// Pubsub events
PubsubSubscribe("Player hurt", function()
{
	if (global.playerInvincible || global.playerDead)
	{
		return;
	}
	
	global.playerLife--;
	if (global.playerLife > 0) // Hurt
	{
		global.playerInvincibleTimer = global.playerInvincibleTime;
		ScreenShake(5, 20);
		oPlayer.flash = 3;
	}
});

PubsubSubscribe("Player die", function()
{
	
});

// Object variables
musicGain = 1;
musicVolume = 1;
pauseBackground = -1;
needToRestart = false;
restartTime = room_speed * 3;
restartTimer = 0;
loopBoss = false;
gameName = "Phantom Gun";
loopGameplay = false;

window_set_caption(gameName);

// Vertex format for gun attack
vertex_format_begin();
vertex_format_add_position_3d();
vertex_format_add_color();
global.vFormat = vertex_format_end();

global.gameFinished = false;

// Particle system
global.particleSystem = part_system_create();

global.debug = false;
global.debugToggleKey = vk_f1;

global.lang = LANGUAGES.ENGLISH;

global.paused = false;

global.inputMode = KEYBOARD;
global.inputDirection = 0;

global.lastMouseX = mouse_x;
global.lastMouseY = mouse_y;

global.maxEctoplasm = 3;
global.ectoplasm = 0;
global.purifiedEnemy = noone;

global.playerMaxLife = 3;
global.playerLife = global.playerMaxLife;
global.playerInvincible = false;
global.playerInvincibleTime = room_speed * 0.5;
global.playerInvincibleTimer = 0;
global.playerDead = false;
global.playerSpawnX = -1;
global.playerSpawnY = -1;

global.weaponSlot = 0;

global.purifyTime = room_speed * 1.5;

global.currentRoom = noone;

global.coins = 0;

global.itemSelected = noone;

global.purificatorRangeSkill = false;
global.ectoplasmSkill = false;

global.checkpointRoom = rLevel00;

global.shopSurface = -1;

global.speedrunTimerPaused = false;
global.speedrunTimerFrames = 0;
global.speedrunTimerSeconds = 0;
global.speedrunTimerMinutes = 0;

global.speedrunTimerAlpha = 0.0;
global.speedrunTimerXScale = 1.0;
global.speedrunTimerYScale = 1.0;

global.roomsDeadInstances = [];

global.saveData =
{
	masterVolume: 1.0,
	musicVolume: 1.0,
	sfxVolume: 1.0,
	fullscreen: true,
	speedrunMode: false,
	lang: LANGUAGES.ENGLISH
}

GameLoad();

global.lang = SAVE_DATA[$ "lang"];

window_set_fullscreen(SAVE_DATA[$ "fullscreen"]);

var roomStart;
if (!DEBUG)
{
	roomStart = ROOM_START;
}
else
{
	roomStart = rLevel09;
	audio_play_sound(mGameplay, 1, false);
}

room_goto(roomStart);
