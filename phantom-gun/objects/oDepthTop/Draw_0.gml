//if (instance_exists(oGun))
//{
//	if (!surface_exists(surf))
//	{
//		surf = surface_create(room_width, room_height);
//	}
	
//	surface_set_target(surf);
//	draw_clear_alpha(c_black, 0.0);
	
//	var _attackColor = oGun.attackColor;
//	var _x0, _y0, _x1, _y1, _x2, _y2, _x3, _y3;
	
//	_x0 = oGun.x0;
//	_y0 = oGun.y0;
//	_x1 = oGun.x1;
//	_y1 = oGun.y1;
//	_x2 = oGun.x2;
//	_y2 = oGun.y2;
//	_x3 = oGun.x3;
//	_y3 = oGun.y3;

//	var _depth = depth;
		
//	var attackVertexBuffer = vertex_create_buffer();
	
//	vertex_begin(attackVertexBuffer, global.vFormat);
		
//	vertex_position_3d(attackVertexBuffer, _x0, _y0, oPlayer.depth);
//	vertex_color(attackVertexBuffer, _attackColor, 1);
//	vertex_position_3d(attackVertexBuffer, _x1, _y1, oPlayer.depth);
//	vertex_color(attackVertexBuffer, _attackColor, 1);
//	vertex_position_3d(attackVertexBuffer, _x2, _y2, oPlayer.depth);
//	vertex_color(attackVertexBuffer, _attackColor, 0);
	
//	vertex_position_3d(attackVertexBuffer, _x1, _y1, _depth);
//	vertex_color(attackVertexBuffer, _attackColor, 1);
//	vertex_position_3d(attackVertexBuffer, _x2, _y2, _depth);
//	vertex_color(attackVertexBuffer, _attackColor, 0);
//	vertex_position_3d(attackVertexBuffer, _x3, _y3, _depth);
//	vertex_color(attackVertexBuffer, _attackColor, 0);
	
//	vertex_end(attackVertexBuffer);

//	draw_set_color(c_blue);
//	draw_sprite_pos(sAttackEffect, 0, _x0, _y0, _x2, _y2, _x1, _y1, _x3, _y3, 0.5);
//	draw_set_color(c_white);
		
//	vertex_submit(attackVertexBuffer, pr_trianglelist, -1);
//	vertex_delete_buffer(attackVertexBuffer);
	
//	gpu_set_blendmode(bm_subtract);
//	with (oPlayer)
//	{
//		draw_sprite_ext(sprite_index, image_index, round(x), ceil(y), xScale * facing, yScale, image_angle, image_blend, image_alpha);
//	}
//	with (oGun)
//	{
//		var xx = x - lengthdir_x(currentRecoil, global.inputDirection);
//		var yy = y - lengthdir_y(currentRecoil, global.inputDirection);
//		draw_sprite_ext(sprite_index, image_index, xx, yy, image_xscale * xScale, image_yscale * yScale, image_angle, image_blend, image_alpha);
//	}
//	gpu_set_blendmode(bm_normal);

//	surface_reset_target();
	
//	draw_surface(surf, 0, 0)
//}
