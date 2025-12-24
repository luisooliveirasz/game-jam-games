function ContinueGame()
{
	with (oGame)
	{
		event_user(0);
	}
	global.paused = false;
};

function RestartGame()
{
	with (instance_create_depth(0, 0, 0, oTransition))
	{
		timer = 30;
		roomTarget = global.checkpointRoom;
		OnChange = function()
		{
			GameRestart();
		}
	}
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
[["Continue", "Continuar"], MENU_TYPE.SCRIPT_EXECUTE, ContinueGame],
[["Restart", "Reiniciar"], MENU_TYPE.SCRIPT_EXECUTE, RestartGame],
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

width = DISPLAY_WIDTH * 1.5;
height = DISPLAY_HEIGHT * 1.5;
font = fGame;

//Menu colors
defaultColor = #6D85A5;
selectedColor = #6CEDED;

color1 = defaultColor;
color2 = defaultColor;

alpha = 1;

//Borders
leftBorderX = 32;
borderY = 32;

//Menu selection
currentSelection = 0;
finalSelection = -1;

create = 1;
siner = 0;
restarted = 0;
menuControl = 1;

currentSelectionYBuff = 0;

mouseDeltaXStart = 0;
draggingVolume = false;
