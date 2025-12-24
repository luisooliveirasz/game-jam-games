text = ["Game design: Ardock",
"Arte: Chester",
"Programação: Luis",
"Composição: MiranhaS2",
"Sound FX: Thameuszin",
"",
"Mixagem: Alex",
"Arte do menu: Felgard",
"",
"Fonte utilizada: Alagard",
"",
"Muito obrigado por jogar :)"
	   ];

font = fGame;

sep = 32;
textX = 84;
textY = -((font_get_size(font)) * array_length(text)) - 300;
yBuff = 0;

cam = view_camera[0];
camAccel = 0.015;
camSpeed = 0;
camMaxSpeed = 5.0;

startTimer = room_speed * 2;
endTimer = room_speed * 44;

textAccel = 0;

createTransition = true;

camera_set_view_pos(cam, x, room_height);
