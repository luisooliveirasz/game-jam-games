//Ice cream bar
var posX = 16;
var posY = 16;
var value = global.heatLevel * iceCreamBarWidth
var timeToPercentage = global.houseTimer / 81.0;
var housePercentage = timeToPercentage;
//TODO: Test if this var decay fps
var percentageRatio = 1.333333333333;
var charX = ceil(charXStart + (housePercentage / percentageRatio));
var xx = room_width * .5;
var yy = 167;

//IceCreamBar
draw_set_alpha(alpha);
draw_set_color(iceCreamBarColor);
posX++;
posY++;
draw_rectangle(posX, posY, (posX - 1) + value, posY + iceCreamBarHeight, 0);
draw_set_color(c_white);
draw_sprite(sIceCreamBar, 0, posX, posY);
//House bar
draw_sprite(sHouseBar, 0, xx, yy);
draw_sprite(sChar, 0, charX, yy); 
draw_set_alpha(1);