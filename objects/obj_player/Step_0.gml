// Step Event - obj_player

// التحقق إذا كان اللاعب على الأرض
canJump = place_meeting(x, y + 1, obj_ground);

// الحركة يمين ويسار (مثل Unity Input.GetAxisRaw)
var move = 0;

if (keyboard_check(vk_right) || keyboard_check(ord("D")))
{
    move = 1;
}

if (keyboard_check(vk_left) || keyboard_check(ord("A")))
{
    move = -1;
}

// تطبيق الحركة الأفقية فوراً
hsp = move * walk_speed;

// القفز عند الضغط على Space أو W أو السهم للأعلى
if ((keyboard_check_pressed(vk_space) ||
     keyboard_check_pressed(vk_up) ||
     keyboard_check_pressed(ord("W"))) && canJump)
{
    vsp = jump_speed;
	audio_play_sound(jumbsound, 1, false);
    canJump = false;
}

// تطبيق الجاذبية
vsp += gravity;

// الحركة الأفقية
x += hsp;

// منع الدخول داخل الأرض أفقياً
while (place_meeting(x, y, obj_ground))
{
    x -= sign(hsp);
}

// الحركة العمودية
y += vsp;

// منع الدخول داخل الأرض عمودياً
while (place_meeting(x, y, obj_ground))
{
    y -= sign(vsp);
    vsp = 0;
}
if (place_meeting(x, y, obj_coin))
{
    var star = instance_place(x, y, obj_coin);

    if (star != noone)
    {
		audio_play_sound(starsound, 1, false);
        instance_destroy(star);
        score += 1;
    }
}
// الاصطدام بالـ Hazdar
if (place_meeting(x, y, obj_hazdar) && !invincible)
{
    // إنقاص حياة واحدة
    global.lives -= 1;

    // إعادة اللاعب إلى نقطة البداية
    x = spawn_x;
    y = spawn_y - 5;

    // تصفير السرعات
    hsp = 0;
    vsp = 0;

    // حماية لمدة ثانية حتى لا يخسر أكثر من حياة مباشرة
    invincible = true;
    alarm[0] = room_speed;
}
global.game_time += 1 / room_speed;