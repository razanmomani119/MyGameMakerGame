// Alarm 0 Event - obj_player

// انتهاء فترة الحماية بعد الاصطدام بالخطر
invincible = false;

// إذا انتهت جميع الأرواح
if (lives <= 0)
{
    show_message("Game Over");
    room_restart();
}