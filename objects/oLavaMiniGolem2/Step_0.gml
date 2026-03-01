x += lava_golem_speed

// Pokud je moc daleko vpravo
if (x > lava_golem_start_x + lava_golem_walk_distance) 
{
    x = lava_golem_start_x + lava_golem_walk_distance; // Zarovnáme přesně na limit
    lava_golem_speed = -lava_golem_speed;                  // Otočíme směr na negativní
}

// Pokud je moc daleko vlevo
if (x < lava_golem_start_x)
{
    x = lava_golem_start_x  // Zarovnáme přesně na limit
    lava_golem_speed = -lava_golem_speed;                  // Otočíme směr na pozitivní
}

if(place_meeting(x, y, oPlayer))
{
	room_goto(Room5)
}