options = [
["Come, don't be afraid", "Venha, não tenha medo."],
["LOOK who's here again", "OLHA eu de novo."],
["Feel free to LOOK\nmy equipments", "Fique à vontade para\nOLHAR meus equipamentos."],
["It was an honor to do\nbusiness with you", "Foi uma honra fazer\nnegócios com você."]
	   ];

if (room == rShop01)
{
	text = options[0][global.lang];
}
else
{
	text = options[1][global.lang];
}

alarm[0] = room_speed * 1.5;

disappearTime = room_speed * 3;
disappearTimer = disappearTime;

font = fGame;
radius = 156;
depth = -9999;

currentText = "";
currentTextChars = 0;
