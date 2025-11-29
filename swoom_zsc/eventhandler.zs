//~===============~
// EVENT HANDLERS
//~===============~

class Sw_LevelEventHandler:EventHandler{
	int numplayers;
	Sw_Squadmate[8] squadmates;
	int squadsize;
	override void PlayerEntered(playerEvent e){
		console.printf("player entered: "..e.PlayerNumber);
		Sw_Player(players[e.PlayerNumber].mo).memberid = e.PlayerNumber;
		Sw_Player(players[e.PlayerNumber].mo).handler = self;
		numplayers++;
	}
	override void WorldLoaded(worldEvent e){
		squadsize = 4;
		
		console.printf("numplayers: "..numplayers);
		
		for(int i=numplayers;i<=squadsize;i++){
			console.printf("init squadmate "..i);
			Sw_Squadmate sss = Sw_Squadmate(Actor.Spawn("Sw_Squadmate",Level.PickPlayerStart(i)));
			sss.Initialize(i,floor(squadsize/2 + 1));
			sss.handler = self;
			squadmates[i-1] = sss;
		}
	}
}