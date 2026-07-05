if (!variable_global_exists("lives")) global.lives = 3;

// إعدادات الحركة
walk_speed = 7;
jump_speed = -18;
gravity = 0.5;

// متغيرات الحركة
hsp = 0;
vsp = 0;
canJump = false;

// نظام اللعبة
score = 0;
lives = 3;
global.game_time = 0;

// حفظ نقطة البداية
spawn_x = x;
spawn_y = y;

// نظام الحماية بعد الاصطدام بالخطر
invincible = false;