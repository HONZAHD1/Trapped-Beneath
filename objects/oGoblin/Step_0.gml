x += goblin_speed

y_goblin = y
x_goblin = x

// Pokud je moc daleko vlevo
if (x < goblin_start_x - goblin_walk_distance) 
{
    x = goblin_start_x - goblin_walk_distance; // Zarovnáme přesně na limit
    goblin_speed = 1                  // Otočíme směr na negativní
	sprite_index = sGoblin_run_right
}

// Pokud je moc daleko vpravo
if (x > goblin_start_x)
{
    x = goblin_start_x  // Zarovnáme přesně na limit
    goblin_speed = -1;                  // Otočíme směr na pozitivní
	sprite_index = sGoblin_run_left
}

/////////////////////////////////////

if (((abs(global.y_player - y) < 80) and abs(global.y_player - y) > 60 ) and ((global.x_player >= goblin_start_x - goblin_walk_distance) and (global.x_player <= goblin_start_x)))
{	
	global.x_goblin = x
	global.y_goblin = y
	if global.x_player < global.x_goblin
	{
		goblin_speed = -2
		sprite_index = sGoblin_attack_left
		if (x < goblin_start_x - goblin_walk_distance)
		{
			sprite_index = sGoblin_run_left
			goblin_speed = -1
		}
	}
	
	/////////////////////////////////////////////////////////
	
	if global.x_player > global.x_goblin
	{
		goblin_speed = 2
		sprite_index = sGoblin_attack_right
		if (x > goblin_start_x)
		{
			sprite_index = sGoblin_run_right
			goblin_speed = 1
		}
	}
	x += goblin_speed
}

if(place_meeting(x, y, oPlayer))
{
	room_goto(Room5)
}