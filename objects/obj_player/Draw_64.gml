// Score (كما هو في أعلى اليسار باللون الأبيض)
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(10, 10, "Score: " + string(score));

// Lives (أخضر فاقع في منتصف أعلى الشاشة)
draw_set_halign(fa_center);
draw_set_color(c_lime);
draw_text(display_get_gui_width() / 2, 10, "Lives: " + string(global.lives));

// Time (أحمر في أعلى اليمين)
draw_set_halign(fa_right);
draw_set_color(c_red);
draw_text(display_get_gui_width() - 10, 10, "Time: " + string(floor(global.game_time)));

// إعادة الإعدادات الافتراضية
draw_set_halign(fa_left);
draw_set_color(c_white);