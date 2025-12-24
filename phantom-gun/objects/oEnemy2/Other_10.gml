var dir = point_direction(x, y, oPlayer.x, oPlayer.y);
var blt = instance_create_depth(x + (4 * facing), spriteY - 9, depth - 1, oEnemy2Bullet);
blt.direction = dir;
blt.image_angle = dir;
blt.speed = 3.0;
blt.owner = id;

shootAnim = false;
shootTimer = shootTime;
