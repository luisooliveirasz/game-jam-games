enum MENU_PAGE
{
	MAIN,
	OPTIONS,
	LANGUAGE,
	VOLUME
}

enum MENU_TYPE
{
	SCRIPT_EXECUTE,
	PAGE_TRANSFER,
	TOGGLE,
	SLIDER,
	SHOW_TEXT,
	CHANGE_LANGUAGE
}

startGame = function()
{
	started = true;
	menuControl = false;
	applyBuff = false;
}

exitGame = function()
{
	game_end();
}

ChangeLanguage = function(newLanguage)
{
	if (newLanguage == global.lang)
	{
		return;
	}
	
	audio_play_sound(UI_Click, 0, false);
	global.lang = newLanguage;
}

//Menu pages and actions
menuList[MENU_PAGE.MAIN] = CreateMenuPage(
[["Start", "Começar"], MENU_TYPE.SCRIPT_EXECUTE, startGame],
[["Options", "Opções"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.OPTIONS, 4, UI_Click],
[["Exit", "Sair"], MENU_TYPE.SCRIPT_EXECUTE, exitGame]);

menuList[MENU_PAGE.OPTIONS] = CreateMenuPage(
[["Speedrun mode: ", "Modo speedrun: "], MENU_TYPE.TOGGLE, "speedrunMode"],
[["Fullscreen: ", "Tela cheia: "], MENU_TYPE.TOGGLE, "fullscreen"],
[["Language", "Idioma"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.LANGUAGE, 2, UI_Click],
[["Volume", "Volume"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.VOLUME, 3, UI_Click],
[["Back", "Voltar"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.MAIN, 1, UI_Exit]);

menuList[MENU_PAGE.LANGUAGE] = CreateMenuPage(
[["Portuguese", "Português"], MENU_TYPE.CHANGE_LANGUAGE, "ChangeLanguage", LANGUAGES.PORTUGUESE],
[["English", "Inglês"], MENU_TYPE.CHANGE_LANGUAGE, "ChangeLanguage", LANGUAGES.ENGLISH],
[["Back", "Voltar"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.OPTIONS, 2, UI_Exit]);

menuList[MENU_PAGE.VOLUME] = CreateMenuPage(
[["Master: ", "Master: "], MENU_TYPE.SLIDER, "masterVolume"],
[["Music: ", "Música: "], MENU_TYPE.SLIDER, "musicVolume"],
[["Sound FX: ", "Efeitos sonoros: "], MENU_TYPE.SLIDER, "sfxVolume"],
[["Back", "Voltar"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.OPTIONS, 3, UI_Exit]);

page = 0;

width = DISPLAY_WIDTH * 1.25;
height = DISPLAY_HEIGHT * 1.25;
font = fGame;

applyMarginBuff = false;

//Menu colors
defaultColor = #6D85A5;
selectedColor = #6CEDED;

color1 = defaultColor;
color2 = defaultColor;

alpha = 1;

//Borders
leftBorderX = width * 0.5;
borderY = height * 0.35;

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
buffTotal = -200;
applyBuff = 0;
timer = 0;

buff[4] = 0;

yBuff[5] = 0;

outline = 1;
menuControl = 1;
recAlpha = .8;

started = false;
_end = false;

cam = view_camera[0];
camAccel = 0.015;
camSpeed = 0;
camMaxSpeed = 5.0;

endTime = room_speed * 4.0;
endTimer = -1;

createTransition = true;
menu2Volume = 0;

currentSelectionYBuff = 0;

mouseDeltaXStart = 0;
draggingVolume = false;
