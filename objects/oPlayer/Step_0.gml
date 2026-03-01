// gravitace
ysp += 0.3

// ustanovení do klidu
xsp = 0

// ustanovení polohových proměn
global.y_player = y
global.x_player = x

if (keyboard_check(vk_right))
{
    xsp = 3
	player_facing = true
}

if (keyboard_check(vk_left))
{
    xsp = -3
	player_facing = false
}

// skákání
if (place_meeting(x, y + 1, oSolid))
{
    ysp = 0

    if (keyboard_check_pressed(vk_up))
    {
        ysp = -8
    }
}



// restart
if keyboard_check(ord("R"))
{
	room_restart()
	
}

// horizontální pohyb
x += xsp;
if (place_meeting(x, y, oSolid)) {
    while (place_meeting(x, y, oSolid)) {
        x -= sign(xsp);
    }
}
if (place_meeting(x, y, oBlock3)) {
    while (place_meeting(x, y, oBlock3)) {
        x -= sign(xsp);
    }
}
// vertikální pohyb
y += ysp;
if (place_meeting(x, y, oSolid)) {
    while (place_meeting(x, y, oSolid)) {
        y -= sign(ysp);
    }
}
if (place_meeting(x, y, oBlock3)) {
    while (place_meeting(x, y, oBlock3)) {
        y -= sign(ysp);
    }
}
if (xsp == 0)
{
	if (player_facing == true)
	{
		sprite_index = sPlayer_idle_right
	}
	else
	{
		sprite_index = sPlayer_idle_left
	}
}
if (xsp > 0) sprite_index = sPlayer_run_right
if (xsp < 0) sprite_index = sPlayer_run_left

if(place_meeting(x, y, oPlayer)){
	room_goto(Room5)
}
