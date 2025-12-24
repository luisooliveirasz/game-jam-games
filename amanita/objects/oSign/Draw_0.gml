if (!colliding)
{
	draw_self();
}
else
{
	DrawSpriteOutlined(sprite_index, image_index, x, y, image_xscale, image_yscale, c_white);
}