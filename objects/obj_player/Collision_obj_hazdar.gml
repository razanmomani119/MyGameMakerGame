// إنقاص الأرواح
global.lives -= 1;

// إذا انتهت الأرواح انتقل إلى شاشة الخسارة
if (global.lives <= 0)
{
    room_goto(Losescreen);
    exit;
}

// إعادة اللاعب إلى نقطة البداية
x = spawn_x;
y = spawn_y - 10;   // فوق الأرض بقليل

// تصفير الحركة
hsp = 0;
vsp = 0;

// منع تلقي ضرر متكرر لمدة ثانية
invincible = true;
alarm[0] = room_speed;