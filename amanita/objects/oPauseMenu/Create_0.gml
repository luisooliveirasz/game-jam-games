function ContinueGame()
{
	with (oGame)
	{
		event_user(0);
	}
	global.paused = false;
};

//Menu pages and actions
menuList[MENU_PAGE.MAIN] = CreateMenuPage(
["Continue", MENU_TYPE.SCRIPT_EXECUTE, ContinueGame],
//[["Reiniciar", "Restart", "Reiniciar"], MENU_TYPE.SCRIPT_EXECUTE, RestartGamePause],
["Options", MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.OPTIONS, 3, snClickMenu],
["Controls", MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.HOW_TO_PLAY, 0, snClickMenu],
["Exit", MENU_TYPE.SCRIPT_EXECUTE, game_end]);

menuList[MENU_PAGE.OPTIONS] = CreateMenuPage(
["Music: ", MENU_TYPE.SLIDER, "Music"],
["Sound FX: ", MENU_TYPE.SLIDER, "SFX"],
["Fullscreen: ", MENU_TYPE.TOGGLE, "fullscreen"],
["Back", MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.MAIN, 1, snBackMenu]);

menuList[MENU_PAGE.HOW_TO_PLAY] = CreateMenuPage(
["Back", MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.MAIN, 2, snBackMenu],
["Arrows/WASD: Move", MENU_TYPE.SHOW_TEXT],
["X/Space: Jump", MENU_TYPE.SHOW_TEXT],
["Z/Enter: Confirm", MENU_TYPE.SHOW_TEXT],
["E/Z: Use item", MENU_TYPE.SHOW_TEXT],
["Up arrow: Change item", MENU_TYPE.SHOW_TEXT]);


//menuList[MENU_PAGE.HOW_TO_PLAY] = CreateMenuPage(
//[["Voltar", "Back", "Espalda"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.MAIN, 3, snBackMenu],
//[["* Mantenha-se na sombra.\n* Desvie dos inimigos.\n* Salve o sorvete.", "*Hide in the shade.\n*Dodge the enemies.\n*Save the ice cream.", "*Mantente en la sombra.\n*Esquivar a los enemigos.\n*Guarda el helado."], MENU_TYPE.SHOW_TEXT]);

//menuList[MENU_PAGE.LANGUAGE_SELECTOR] = CreateMenuPage(
//[["Português", "Portuguese", "Portugués"], MENU_TYPE.CHANGE_LANGUAGE, ChangeLanguage, LANGUAGE.PORTUGUESE],
//[["Inglês", "English", "Inglés"], MENU_TYPE.CHANGE_LANGUAGE, ChangeLanguage, LANGUAGE.ENGLISH],
//[["Espanhol", "Spanish", "Español"], MENU_TYPE.CHANGE_LANGUAGE, ChangeLanguage, LANGUAGE.SPANISH],
//[["Voltar", "Back", "Espalda"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.OPTIONS, 2, snBackMenu]);

page = 0;

width = DISP_WIDTH * 1.5;
height = DISP_HEIGHT * 1.5;
font = fSus12;

//Menu colors
defaultColor = c_white;
selectedColor = c_white;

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