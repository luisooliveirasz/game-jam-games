waitTime = room_speed;
waitTimer = waitTime;
mode = 0;
spd = -0.35;

p = part_type_create();
part_type_life(p, 50, 95);
part_type_shape(p, pt_shape_pixel);
part_type_speed(p, 1, 1.5, 0, 0);
part_type_direction(p, 90, 90, 0, 0);

alarm[0] = 20;
