//~==================~
// PLAYER SQUADMATES
//~==================~

class Sw_Squadmate:Actor{
	default{
		health 100;
		painchance 256;
		MONSTER;
		+FRIENDLY;
		
		radius 16;
		height 56;
		
		speed 1.5;
		
		painsound "player/male/pain100_1";
		deathsound "player/male/death1";
	}
	
	Sw_LevelEventHandler handler;
	
	int memberid; //what member of the squad am I? starts at zero
	int teamid; //0 = red, 1 = blue
	
	vector3 targetpos; //where am I headed?
	
	enum SquadOrders{
		ORDER_HOLD,
		ORDER_FOLLOW
	};
	int currentorder;
	
	void Initialize(int number,int perteam = 2){
		memberid = number;
		teamid = (number >= perteam?1:0);
		A_SetTranslation(number >= perteam?"bluesquad":"redsquad");
		
		currentorder = ORDER_FOLLOW;
		
		angle = players[0].mo.angle;
		
		target = players[0].mo;
	}
	
	
	//pathfinding and movement stuff
	double SwNewChaseDir(){
		double oldangle = angle;
		double targetangle = deltaangle(Atan2(pos.x - targetpos.x,pos.y - targetpos.y),-90);
		double chasedir = targetangle;
		
		int frienddist = 64;
		for(int i=0;i<handler.squadsize;i++){
			if(handler.squadmates[i]==self)continue;
			//are we too close to this squadmate? go around them!
			if(distance2d(handler.squadmates[i]) < frienddist){
				frienddist = distance2d(handler.squadmates[i]);
				double friendangle = abs(deltaangle(AngleTo(handler.squadmates[i]),targetangle));
				if(friendangle < 90){
					if(!friendangle)friendangle = 1;
					friendangle = abs(friendangle);
					chasedir = AngleTo(handler.squadmates[i]) + 85 * friendangle;
				}
			}
		}
		
		flinetracedata lll;
		flinetracedata llr;
		LineTrace(chasedir,32,0,TRF_THRUACTORS|TRF_THRUHITSCAN|TRF_BLOCKSELF,24,-12,-16,lll);
		LineTrace(chasedir,32,0,TRF_THRUACTORS|TRF_THRUHITSCAN|TRF_BLOCKSELF,24,-12,16,llr);
		
		if(lll.hittype == TRACE_HitWall){
			line hitl = lll.hitline;
			double lineangle = atan2(hitl.delta.y,hitl.delta.x);
			chasedir = lineangle;
			if(abs(deltaangle(targetangle,chasedir))>90)
				chasedir = chasedir - 180;
		}
		if(llr.hittype == TRACE_HitWall){
			line hitl = llr.hitline;
			double lineangle = atan2(hitl.delta.y,hitl.delta.x);
			chasedir = lineangle;
			if(abs(deltaangle(targetangle,chasedir))>180)
				chasedir = chasedir - 180;
		}
		
		angle = oldangle;
		return Normalize180(chasedir);
	}
	void SwChooseTargetPos(){
		switch(currentorder){
			default:
			case ORDER_HOLD:
				targetpos = pos;
				break;
			case ORDER_FOLLOW:
				targetpos = players[0].mo.pos;
				if(distance2d(players[0].mo) < 128)
					targetpos = pos;
				break;
		}
	}
	
	action void A_SwChase(double speedmult = 1.0){
		Sw_Squadmate(self).SwChooseTargetPos();
		if(sqrt( ((pos.x - Sw_Squadmate(self).targetpos.x) ** 2.0) + ((pos.y - Sw_Squadmate(self).targetpos.y) ** 2.0) ) < 10.0){
			frame = 4;
			if(!random(0,24))
				angle = frandom(-180.,180.);
			return;
		}
		angle = Sw_Squadmate(self).SwNewChaseDir();
		
		Thrust(speed * speedmult,angle);
	}
	
	states{
	spawn:
	walking:
		PLAY ABCD 4 A_SwChase();
		loop;
	
	death:
		PLAY G 4 A_Fall();
		PLAY H 4 A_Scream();
		PLAY IIJJKLMN 4;
		PLAY N -1;
		stop;
	pain:
		PLAY G 4;
		PLAY G 4 A_Pain();
		goto walking;
	}
}