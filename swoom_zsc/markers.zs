//~===================~
// MAP PLACED MARKERS
//~===================~
//markers to be placed in the map denoting specific features
//ie: doors, cover, pathways, etc

// DOOR MARKERS - to be placed in the center of the door's sector
class Sw_Door:MapSpot{}
// OPENING MARKERS - to be placed on each path of an intersection, facing the opening
class Sw_Opening:MapSpot{}
// CORNER MARKERS - to be placed exactly on each corner
class Sw_Corner:MapSpot{}
// LOW COVER MARKERS - to be placed in places where there is cover that can be ducked behind, facing into the cover
class SW_LowCover:MapSpot{}
// FULL COVER MARKERS - to be placed in places where there is cover that can be stood behind, facing the direction to peek from
class SW_FullCover:MapSpot{}