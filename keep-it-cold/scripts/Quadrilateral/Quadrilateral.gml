function Quadrilateral(x1 = 0, y1 = 0, x2 = 0, y2 = 0, x3 = 0, y3 = 0, x4 = 0, y4 = 0, owner) constructor {
	X1 = x1;
	Y1 = y1;

	X2 = x2;
	Y2 = y2;
	
	X3 = x3;
	Y3 = y3;
	
	X4 = x4;
	Y4 = y4;
	
	Owner = owner;
	
	static Intersects = function(obj)
	{
		return rectangle_in_triangle(obj.bbox_left, obj.bbox_top, obj.bbox_right, obj.bbox_bottom, X1, Y1 - 1, X2, Y2 - 1, X3, Y3) != 0 ||
		rectangle_in_triangle(obj.bbox_left, obj.bbox_top, obj.bbox_right, obj.bbox_bottom, X2, Y2 - 1, X3, Y3, X4, Y4) != 0
	}
	
	static Draw = function(color, alpha, outline = 0)
	{
		draw_set_alpha(alpha);
		draw_triangle_color(X1, Y1 - 1, X2, Y2 - 1, X3, Y3, color, color, color, outline);
		draw_triangle_color(X2, Y2 - 1, X3, Y3, X4, Y4, color, color, color, outline);
		draw_set_alpha(1);
	}
}