var _halfdist = sprite_width div 2;
var _xfrom = x - lengthdir_x(_halfdist, image_angle);
var _yfrom = y - lengthdir_y(_halfdist, image_angle);
var _xto = x + lengthdir_x(_halfdist, image_angle);
var _yto = y + lengthdir_y(_halfdist, image_angle);

if (!instance_exists(instance_from))
    instance_from = instance_nearest(_xfrom, _yfrom, obj_CartographNode);

if (!instance_exists(instance_to))
    instance_to = instance_nearest(_xto, _yto, obj_CartographNode);
