enum MENU_PAGE
{
	MAIN,
	OPTIONS,
	HOW_TO_PLAY,
	LANGUAGE_SELECTOR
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

//Menu pages and actions
menuList[MENU_PAGE.MAIN] = CreateMenuPage(
[["Começar", "Start", "Comienzo"], MENU_TYPE.SCRIPT_EXECUTE, StartGame],
[["Opções", "Options", "Opciones"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.OPTIONS, 3, snClickMenu],
[["Como jogar", "How to play", "Cómo jugar"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.HOW_TO_PLAY, 0, snClickMenu],
[["Sair", "Exit", "Salida"], MENU_TYPE.SCRIPT_EXECUTE, game_end]);

menuList[MENU_PAGE.OPTIONS] = CreateMenuPage(
[["Volume: ", "Volume: ", "Volumen: "], MENU_TYPE.SLIDER, "volume"],
[["Tela cheia: ", "Fullscreen: ", "Pantalla completa: "], MENU_TYPE.TOGGLE, "fullscreen"],
[["Idioma", "Language", "Idioma"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.LANGUAGE_SELECTOR, 3, snClickMenu],
[["Voltar", "Back", "Espalda"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.MAIN, 1, snBackMenu]);

menuList[MENU_PAGE.HOW_TO_PLAY] = CreateMenuPage(
[["Voltar", "Back", "Espalda"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.MAIN, 2, snBackMenu],
[["* Mantenha-se na sombra.\n* Desvie dos inimigos.\n* Salve o sorvete.", "*Hide in the shade.\n*Dodge the enemies.\n*Save the ice cream.", "*Mantente en la sombra.\n*Esquivar a los enemigos.\n*Guarda el helado."], MENU_TYPE.SHOW_TEXT]);

menuList[MENU_PAGE.LANGUAGE_SELECTOR] = CreateMenuPage(
[["Português", "Portuguese", "Portugués"], MENU_TYPE.CHANGE_LANGUAGE, ChangeLanguage, LANGUAGE.PORTUGUESE],
[["Inglês", "English", "Inglés"], MENU_TYPE.CHANGE_LANGUAGE, ChangeLanguage, LANGUAGE.ENGLISH],
[["Espanhol", "Spanish", "Español"], MENU_TYPE.CHANGE_LANGUAGE, ChangeLanguage, LANGUAGE.SPANISH],
[["Voltar", "Back", "Espalda"], MENU_TYPE.PAGE_TRANSFER, MENU_PAGE.OPTIONS, 2, snBackMenu]);

page = 0;

width = DISPLAY_WIDTH * 1.5;
height = DISPLAY_HEIGHT * 1.5;
font = f24;
gpPress = 1;

applyMarginBuff = 1;

//Menu colors
defaultColor = c_gray;
selectedColor = c_white;
//meioGray = 

color1 = defaultColor;
color2 = defaultColor;

alpha = 1;

//Borders
leftBorderX = 96;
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