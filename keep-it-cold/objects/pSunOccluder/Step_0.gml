x += layer_get_hspeed("Ground");


var dir = point_direction(room_width * .5, room_height * .5, oSun.x, oSun.y) - 180;
var zz = 150;
var xx = x + lengthdir_x(zz, dir);
var yy = y + lengthdir_y(zz, dir);

//shadowQuad = new Quadrilateral(, , , , , , , );

shadowQuad.X1 = x - offsetL;
shadowQuad.Y1 = y;

shadowQuad.X2 = x + offsetR;
shadowQuad.Y2 = y;

shadowQuad.X3 = xx - (offsetL * 1.2);
shadowQuad.Y3 = yy;

shadowQuad.X4 = xx + (offsetR * 1.2);
shadowQuad.Y4 = yy;