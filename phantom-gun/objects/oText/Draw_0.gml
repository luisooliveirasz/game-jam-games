draw_set_font(fGame);
draw_set_halign(halign);
draw_set_valign(fa_middle);
DrawTextOutlined(x, y, global.lang == LANGUAGES.ENGLISH ? englishText : portugueseText, #6CB9C9, #0D001A, 1);
draw_set_valign(-1);
draw_set_halign(-1);
draw_set_font(-1);
