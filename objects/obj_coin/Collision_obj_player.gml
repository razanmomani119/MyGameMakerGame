
global.score += 1;
instance_destroy();

// عند جمع 3 نجوم، أنشئ بوابة الخروج
if (global.score >= 3)
{
    instance_create_layer(1200, 500, "Instances", obj_exit);
}