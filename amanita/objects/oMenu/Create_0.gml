menuList = undefined;

if (global.started)
{
	instance_destroy(id, false);
	exit;
}

function StartGame()
{
	applyBuff = true;
	audio_play_sound(snClickMenu, 0, 0); 
	with (oGame)
	{
		musicVolume = 0;
	}
	menuControl = 0;
}

audio_play_sound(menu_intro, 0, false);

played = false;
bah = false;

//Menu pages and actions
menuList[MENU_PAGE.MAIN] = CreateMenuPage(
["Start", MENU_TYPE.SCRIPT_EXECUTE, StartGame],
["Options", MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.OPTIONS, 3, snClickMenu],
["Controls", MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.HOW_TO_PLAY, 0, snClickMenu],
["Exit", MENU_TYPE.SCRIPT_EXECUTE, game_end]);

menuList[MENU_PAGE.OPTIONS] = CreateMenuPage(
["Music: ", MENU_TYPE.SLIDER, "Music"],
["Sound FX: ", MENU_TYPE.SLIDER, "SFX"],
["Fullscreen: ", MENU_TYPE.TOGGLE, "fullscreen"],
["Back", MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.MAIN, 1, snBackMenu]);

menuList[MENU_PAGE.HOW_TO_PLAY] = CreateMenuPage(
["Back", MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.MAIN, 2, snClickMenu],
["Arrows/WASD: Move", MENU_TYPE.SHOW_TEXT],
["X/Space: Jump", MENU_TYPE.SHOW_TEXT],
["Z/Enter: Confirm", MENU_TYPE.SHOW_TEXT],
["E/Z: Use item", MENU_TYPE.SHOW_TEXT],
["Up arrow: Change item", MENU_TYPE.SHOW_TEXT]);

page = 0;

width = DISP_WIDTH * 2.0;
height = DISP_HEIGHT * 2.0;
font = fSus12;

applyMarginBuff = 1;

//Menu colors
defaultColor = c_white;
selectedColor = c_white;
//meioGray = 

color1 = defaultColor;
color2 = defaultColor;

alpha = 1;

//Borders
leftBorderX = 48;
borderY = 32;

//Easing
menuXMarginMax = 15;
menuXMargin = applyMarginBuff ? menuXMarginMax : 0;

toggleBuffTotal = 10;
toggleBuffX = toggleBuffTotal;

sliderBuffTotal = 10;
sliderBuffX = sliderBuffTotal;

//Menu selection
currentSelection = 0;
finalSelection = -1;

create = 1;

buff = 0;
buffTotal = -300;
applyBuff = 0;
timer = 0;

buff[4] = 0;
outline = 2;
menuControl = 1;

mjAlpha = 1;