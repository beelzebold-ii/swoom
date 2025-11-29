//~===============~
// THE PLAYERPAWN
//~===============~

class Sw_Player:DoomPlayer{
	default{
		player.DisplayName "SWoomGuy";
		player.ForwardMove 0.2,0.3;
		player.SideMove 0.2,0.27;
	}
	
	Sw_LevelEventHandler handler;
	
	int memberid;
}