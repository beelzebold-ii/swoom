//~===================~
// MAP PLACED MARKERS
//~===================~
//markers to be placed in the map denoting specific features
//ie: doors, cover, pathways, etc

// DOOR MARKERS - to be placed in the center of the door's sector
class Sw_Door:MapSpot{
	default{
		//$Title "Door Marker"
		//$Category "Swoom Markers"
		radius 8;
	}
}
// OPENING MARKERS - to be placed on each path of an intersection, facing the opening
class Sw_Opening:MapSpot{
	default{
		//$Title "Opening Marker"
		//$Category "Swoom Markers"
		radius 10;
	}
}
// CORNER MARKERS - to be placed exactly on each corner
class Sw_Corner:MapSpot{
	default{
		//$Title "Corner Marker"
		//$Category "Swoom Markers"
		radius 4;
	}
}
// LOW COVER MARKERS - to be placed in places where there is cover that can be ducked behind, facing into the cover
class SW_LowCover:MapSpot{
	default{
		//$Title "Low Cover Marker"
		//$Category "Swoom Markers"
	}
}
// FULL COVER MARKERS - to be placed in places where there is cover that can be stood behind, facing the direction to peek from
class SW_FullCover:MapSpot{
	default{
		//$Title "Full Cover Marker"
		//$Category "Swoom Markers"
	}
}