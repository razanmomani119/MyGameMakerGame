if (vspeed > 0)
{
    while (place_meeting(x, y, obj_ground))
    {
        y -= 1;
    }

    vspeed = 0;
}
