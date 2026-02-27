if (has_flag) {
	//global.flag_follows = self
	//mp_potential_step(oPlayer.x, oPlayer.y, (1.5), true)
	
	gothisway = point_direction(oPlayer.x, oPlayer.y, x, y)
	runx = x + lengthdir_x(100, gothisway)
	runy = y + lengthdir_y(100, gothisway)
	mp_potential_step(runx, runy, (1.25), true)
}
else {
	//followthem = global.flag_follows
	if (instance_exists(global.flag_follows)) {
		mp_potential_step((global.flag_follows).x, (global.flag_follows).y, (0.25), true)
	}
	else {
		mp_potential_step(oPlayer.x, oPlayer.y, (0.15), true)
	}
}