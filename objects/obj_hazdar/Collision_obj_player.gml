audio_play_sound(hazdarsound, 1, false);
if (!other.invincible)
{
    // خصم حياة واحدة
    global.lives -= 1;
    
    // تفعيل حماية مؤقتة حتى لا يتكرر الاصطدام مباشرة
    other.invincible = true;
    other.alarm[0] = 60;   // ثانية واحدة تقريباً
    
    // إبعاد اللاعب عن الحجر
    other.x = 50;
    other.y = 500;
    other.hspeed = 0;
    other.vspeed = 0;
    
    // إذا انتهت الأرواح
    if (global.lives <= 0)
    {
        room_goto(Losescreen);
    }
}