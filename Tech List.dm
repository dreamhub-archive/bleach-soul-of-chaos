mob
 var
  ninja = 0

mob
 special
  verb
   Ninja_Activate()
   	set category = "Fighting"
    if(!usr.ninja)
     usr.ninja = 1
     usr << "<b>You have activated your Ninja Powers."
    else
     usr.ninja = 0
     usr << "<b>You have deactivated your Ninja Powers."
mob
 special
  verb
   Shuriken()
   	set category = "Fighting"
    if(usr.ninja)
     var/K = new/obj/shuriken(usr.loc)
     K:Gowner = usr
     walk(K,usr.dir)
//CHECK
mob
 proc
  shimastery(var/K)
   if(src.shikaidrain > 0&&src.inshikai)
    src.random = rand(1,100)
    if(src.random <= K)
     src << "<b><font color = green>You have gotten better at maintaining your shikai!"
     src.shikaidrain -= 0.1
     if(src.shikaidrain < 0)
      src.shikaidrain = 0
  banmastery(var/K)
   if(src.bankaidrain > 0&&src.inbankai)
    src.random = rand(1,100)
    if(src.random <= K)
     src << "<b><font color = green>You have gotten better at maintaining your bankai!"
     src.bankaidrain -= 0.1
     if(src.bankaidrain < 0)
      src.bankaidrain = 0

mob
 DblClick()
  ..()
  if(usr.see)
   return
  if(src.client)
   usr.see = 1
   usr << "<center><b><font color = lime>[src]"
   usr << "<center><b><font color = lime>Level [src.level]"
   usr << "<center><b><font color = lime>Race: [src.race]"
   usr << "<center><b><font color = lime>Experience: [src.exp]/[src.mexp]"
   usr << "<center><b><font color = lime>Kills: [src.kills]"
   sleep(30)
   if(usr)
    usr.see = 0
mob
 var
  tmp/see = 0
client
 Southwest()
  return
 Southeast()
  return
 Northwest()
  return
 Northeast()
  return

obj
 rukiadust
  zer = 1
  icon = 'icetrail.dmi'
  New()
   spawn(rand(5,10))
   del src
//CHECK
obj
 byakublade
  icon = 'byakuyabankai.dmi'
  density = 1
  layer = 300000
  New()
   spawn(600)
    if(src)
     src.density = 0
     src.icon_state = "deactivate"
mob/byaku
 verb
  Scene_of_Massacre()
   set category = "Fighting"
   if(!usr.senkei)
    for(var/mob/pedals/G in world)
     if(G.owner == usr)
      del G
    usr.senkei = 1
    usr.controlbug = 0
    usr.overlays -= 'byakuyashikaisword.dmi'
    usr.overlays -= 'byakuyashikaisword.dmi'
    usr.overlays -= 'byakuyashikaisword.dmi'
    usr.overlays += 'byakuyabankaisword.dmi'
    view(usr,8) << "<b>[usr]: Senkei...[usr.swordname] Kageyoshi!"
    var/A = new/obj/byakublade(locate(usr.x-7,usr.y-3,usr.z))
    var/A1 = new/obj/byakublade(locate(usr.x-7,usr.y-2,usr.z))
    var/A2 = new/obj/byakublade(locate(usr.x-7,usr.y-1,usr.z))
    var/A3 = new/obj/byakublade(locate(usr.x-7,usr.y,usr.z))
    var/A4 = new/obj/byakublade(locate(usr.x-7,usr.y+1,usr.z))
    var/A5 = new/obj/byakublade(locate(usr.x-7,usr.y+2,usr.z))
    var/A6 = new/obj/byakublade(locate(usr.x-7,usr.y+3,usr.z))
    var/A7 = new/obj/byakublade(locate(usr.x+7,usr.y-3,usr.z))
    var/A8 = new/obj/byakublade(locate(usr.x+7,usr.y-2,usr.z))
    var/A9 = new/obj/byakublade(locate(usr.x+7,usr.y-1,usr.z))
    var/B = new/obj/byakublade(locate(usr.x+7,usr.y,usr.z))
    var/B1 = new/obj/byakublade(locate(usr.x+7,usr.y+1,usr.z))
    var/B2 = new/obj/byakublade(locate(usr.x+7,usr.y+2,usr.z))
    var/B3 = new/obj/byakublade(locate(usr.x+7,usr.y+3,usr.z))
    var/B4 = new/obj/byakublade(locate(usr.x-3,usr.y+7,usr.z))
    var/B5 = new/obj/byakublade(locate(usr.x-2,usr.y+7,usr.z))
    var/B6 = new/obj/byakublade(locate(usr.x-1,usr.y+7,usr.z))
    var/B7 = new/obj/byakublade(locate(usr.x,usr.y+7,usr.z))
    var/B8 = new/obj/byakublade(locate(usr.x+1,usr.y+7,usr.z))
    var/B9 = new/obj/byakublade(locate(usr.x+2,usr.y+7,usr.z))
    var/C = new/obj/byakublade(locate(usr.x+3,usr.y+7,usr.z))
    var/C1 = new/obj/byakublade(locate(usr.x-3,usr.y-7,usr.z))
    var/C2 = new/obj/byakublade(locate(usr.x-2,usr.y-7,usr.z))
    var/C3 = new/obj/byakublade(locate(usr.x-1,usr.y-7,usr.z))
    var/C4 = new/obj/byakublade(locate(usr.x,usr.y-7,usr.z))
    var/C5 = new/obj/byakublade(locate(usr.x+1,usr.y-7,usr.z))
    var/C6 = new/obj/byakublade(locate(usr.x+2,usr.y-7,usr.z))
    var/C7 = new/obj/byakublade(locate(usr.x+3,usr.y-7,usr.z))
    var/C8 = new/obj/byakublade(locate(usr.x-7,usr.y-4,usr.z))
    var/C9 = new/obj/byakublade(locate(usr.x-7,usr.y-5,usr.z))
    var/D1 = new/obj/byakublade(locate(usr.x-7,usr.y-6,usr.z))
    var/D2 = new/obj/byakublade(locate(usr.x+7,usr.y+6,usr.z))
    var/D3 = new/obj/byakublade(locate(usr.x+7,usr.y+5,usr.z))
    var/D4 = new/obj/byakublade(locate(usr.x+7,usr.y+4,usr.z))
    var/D5 = new/obj/byakublade(locate(usr.x+6,usr.y+7,usr.z))
    var/D6 = new/obj/byakublade(locate(usr.x+5,usr.y+7,usr.z))
    var/D7 = new/obj/byakublade(locate(usr.x+4,usr.y+7,usr.z))
    var/D8 = new/obj/byakublade(locate(usr.x-4,usr.y-7,usr.z))
    var/D9 = new/obj/byakublade(locate(usr.x-5,usr.y-7,usr.z))
    var/D = new/obj/byakublade(locate(usr.x-6,usr.y-7,usr.z))
    var/E1 = new/obj/byakublade(locate(usr.x-7,usr.y+4,usr.z))
    var/E2 = new/obj/byakublade(locate(usr.x-7,usr.y+5,usr.z))
    var/E3 = new/obj/byakublade(locate(usr.x-7,usr.y+6,usr.z))
    var/E4 = new/obj/byakublade(locate(usr.x+7,usr.y-6,usr.z))
    var/E5 = new/obj/byakublade(locate(usr.x+7,usr.y-5,usr.z))
    var/E6 = new/obj/byakublade(locate(usr.x+7,usr.y-4,usr.z))
    var/E7 = new/obj/byakublade(locate(usr.x-6,usr.y+7,usr.z))
    var/E8 = new/obj/byakublade(locate(usr.x-5,usr.y+7,usr.z))
    var/E9 = new/obj/byakublade(locate(usr.x-4,usr.y+7,usr.z))
    var/E = new/obj/byakublade(locate(usr.x+4,usr.y-7,usr.z))
    var/F = new/obj/byakublade(locate(usr.x+5,usr.y-7,usr.z))
    var/F1 = new/obj/byakublade(locate(usr.x+6,usr.y-7,usr.z))
    var/F2 = new/obj/byakublade(locate(usr.x-7,usr.y+7,usr.z))
    var/F3 = new/obj/byakublade(locate(usr.x+7,usr.y-7,usr.z))
    var/F4 = new/obj/byakublade(locate(usr.x-7,usr.y-7,usr.z))
    var/F5 = new/obj/byakublade(locate(usr.x+7,usr.y+7,usr.z))
    A:owner = usr
    A1:owner = usr
    A2:owner = usr
    A3:owner = usr
    A4:owner = usr
    A5:owner = usr
    A6:owner = usr
    A7:owner = usr
    A8:owner = usr
    A9:owner = usr
    B:owner = usr
    B1:owner = usr
    B2:owner = usr
    B3:owner = usr
    B4:owner = usr
    B5:owner = usr
    B6:owner = usr
    B7:owner = usr
    B8:owner = usr
    B9:owner = usr
    C:owner = usr
    C1:owner = usr
    C2:owner = usr
    C3:owner = usr
    C4:owner = usr
    C5:owner = usr
    C6:owner = usr
    C7:owner = usr
    C8:owner = usr
    C9:owner = usr
    D:owner = usr
    D1:owner = usr
    D2:owner = usr
    D3:owner = usr
    D4:owner = usr
    D5:owner = usr
    D6:owner = usr
    D7:owner = usr
    D8:owner = usr
    D9:owner = usr
    E:owner = usr
    E1:owner = usr
    E2:owner = usr
    E3:owner = usr
    E4:owner = usr
    E5:owner = usr
    E6:owner = usr
    E7:owner = usr
    E8:owner = usr
    E9:owner = usr
    F:owner = usr
    F1:owner = usr
    F2:owner = usr
    F3:owner = usr
    F4:owner = usr
    F5:owner = usr
   else
    usr.controlbug = 1
    var/Q = new/mob/pedals(locate(usr.x+2,usr.y,usr.z))
	   var/W = new/mob/pedals(locate(usr.x+2,usr.y+1,usr.z))
	   var/E = new/mob/pedals(locate(usr.x+2,usr.y+2,usr.z))
		  var/R = new/mob/pedals(locate(usr.x+2,usr.y-1,usr.z))
 	  var/T = new/mob/pedals(locate(usr.x+2,usr.y-2,usr.z))
 	  var/S = new/mob/pedals(locate(usr.x-2,usr.y+2,usr.z))
 	  var/D = new/mob/pedals(locate(usr.x-2,usr.y+1,usr.z))
 	  var/F = new/mob/pedals(locate(usr.x-2,usr.y-1,usr.z))
 	  var/G = new/mob/pedals(locate(usr.x-2,usr.y-2,usr.z))
 	  var/H = new/mob/pedals(locate(usr.x-2,usr.y,usr.z))
 	  Q:owner = usr
 	  W:owner = usr
 	  E:owner = usr
 	  R:owner = usr
 	  T:owner = usr
 	  S:owner = usr
 	  D:owner = usr
 	  F:owner = usr
 	  G:owner = usr
 	  H:owner = usr
 	  var/T1 = new/mob/pedals(locate(usr.x+2,usr.y-2,usr.z))
 	  var/T2 = new/mob/pedals(locate(usr.x-2,usr.y+2,usr.z))
 	  var/T3 = new/mob/pedals(locate(usr.x-2,usr.y+1,usr.z))
 	  var/T4 = new/mob/pedals(locate(usr.x-2,usr.y-1,usr.z))
 	  var/T5 = new/mob/pedals(locate(usr.x-2,usr.y-2,usr.z))
 	  var/T6 = new/mob/pedals(locate(usr.x-2,usr.y,usr.z))
 	  T1:owner = usr
 	  T2:owner = usr
 	  T3:owner = usr
 	  T4:owner = usr
 	  T5:owner = usr
 	  T6:owner = usr
    usr.senkei = 0
    usr.overlays -= 'byakuyabankaisword.dmi'
    usr.overlays -= 'byakuyabankaisword.dmi'
    usr.overlays -= 'byakuyabankaisword.dmi'
    usr.overlays += 'byakuyashikaisword.dmi'
    for(var/obj/byakublade/M in world)
     if(M.owner == usr)
      del M
obj
 bountofiretrail
  zer = 1
  icon = 'bountofireman.dmi'
  icon_state = "Trail"
  New()
   spawn(rand(5,10))
   del src
//CHECK
mob
 yumichika
  verb
   Cyclone_Slash()
   	set category = "Fighting"
    if(!usr.firing)
     usr.firing = 1
     new/obj/hurricane(locate(usr.x-1,usr.y,usr.z))
     new/obj/hurricane(locate(usr.x+1,usr.y,usr.z))
     new/obj/hurricane(locate(usr.x+1,usr.y-1,usr.z))
     new/obj/hurricane(locate(usr.x-1,usr.y-1,usr.z))
     new/obj/hurricane(locate(usr.x,usr.y-1,usr.z))
     new/obj/hurricane(locate(usr.x+1,usr.y+1,usr.z))
     new/obj/hurricane(locate(usr.x-1,usr.y+1,usr.z))
     new/obj/hurricane(locate(usr.x,usr.y+1,usr.z))
     for(var/mob/G in oview(1))
		    var/damage = round(usr.attack/1.5)
		  	 damage+=rand(damage/2,damage/1.5)
		  	 damage+=usr.swordD
		  	 damage -= G.defence / 2
		  	 usr.health += damage
 	    G.health -= damage
 	    if(usr.health >= usr.mhealth)
 	     usr.health = usr.mhealth
	   	 if(damage <= 1)
	 	   	damage = 1
  	   if(G.enemy)
    		 usr.hollowprotection = 1
  	   view(usr,8) << "<b><font color = red>[usr] slashed [G] for [damage] damage!"
  	   G.Death(usr)
		 	 sleep(65)
		 	 usr.firing = 0
//CHECK
obj
 hurricane
  icon = 'yumichikamove.dmi'
  New()
   spawn(10)
   del src
mob
 hollow
  verb
   Dimention_Rift()
    set category = "Fighting"
    set name = "Garganta"
    if(usr.safe)
     return
    if(usr.health < usr.mhealth)
     usr << "<b>You must have more physical energy!"
    if(!usr.firing)
     if(usr.race != "Vaizard")
      switch(input("Where do you want to use Garganta to?", text) in list ("Earth","Hueco Mundo","Cancel"))
       if("Earth")
        usr.loc = locate(rand(1,151),rand(1,200),2)
        usr.safe = 0
       if("Hueco Mundo")
        usr.loc = locate(rand(50,150),rand(50,150),3)
        usr.safe = 0
     else
      switch(input("Where do you want to use Garganta to?", text) in list ("Earth","Hueco Mundo","Soul Society","Cancel"))
       if("Earth")
        usr.loc = locate(rand(1,151),rand(1,200),2)
        usr.safe = 0
       if("Hueco Mundo")
        usr.loc = locate(rand(50,150),rand(50,150),3)
        usr.safe = 0
       if("Soul Society")
        usr.loc = locate(rand(50,150),rand(50,150),4)
        usr.safe = 0
//CHECK
/*Yeah
I know this is a pain in the ass.
I changed renji, kira and someother guy i dunno.*/
mob
	verb
		Attack()
			set category = "Fighting"
			if(usr.safe)
		  usr << "<b>You are in safe zone!"
		  return
		 if(usr.inbankai&&!usr.senkei&&usr.stype == "Byakuya")
		  return
		 if(usr.inshikai&&usr.stype == "Byakuya")
		  return
		 if(!usr.canattack)
		  return
		 if(usr.resting == 1)
		  usr << "<b>You can't do this while resting."
		  return
			if(usr.canattack)
			 usr.canattack =0
			 if(usr.seele > 0&&usr.seele <= 5)
				 if(usr.race == "Quincy")
				  var/M = new/obj/seele(usr.loc)
			   M:Gowner = usr
			   M:dir = usr.dir
			   walk(M,usr.dir)
			   usr.seele -= 1
			   if(usr.seele == 4)
			    usr.overlays -= /obj/seele5
			    usr.overlays -= /obj/seele5
			   if(usr.seele == 3)
			    usr.overlays -= /obj/seele5
			    usr.overlays -= /obj/seele5
			    usr.overlays -= /obj/seele4
			    usr.overlays -= /obj/seele4
			   if(usr.seele == 2)
			    usr.overlays -= /obj/seele5
			    usr.overlays -= /obj/seele5
			    usr.overlays -= /obj/seele4
			    usr.overlays -= /obj/seele4
			    usr.overlays -= /obj/seele3
			    usr.overlays -= /obj/seele3
			   if(usr.seele == 1)
			    usr.overlays -= /obj/seele5
			    usr.overlays -= /obj/seele5
			    usr.overlays -= /obj/seele4
			    usr.overlays -= /obj/seele4
			    usr.overlays -= /obj/seele3
			    usr.overlays -= /obj/seele3
			    usr.overlays -= /obj/seele2
			    usr.overlays -= /obj/seele2
			   if(usr.seele == 0)
			    spawn(150)
        usr.seeleuse = 0
			    usr.overlays -= /obj/seele5
			    usr.overlays -= /obj/seele5
			    usr.overlays -= /obj/seele4
			    usr.overlays -= /obj/seele4
			    usr.overlays -= /obj/seele3
			    usr.overlays -= /obj/seele3
			    usr.overlays -= /obj/seele2
			    usr.overlays -= /obj/seele2
			    usr.overlays -= /obj/seele1
			    usr.overlays -= /obj/seele1
				  sleep(35)
				  usr.canattack = 1
				  return
				if(usr.bowon)
				 if(usr.rei <= 150)
				  usr << "<b>Your reiatsu is too low!"
				  return
				 if(usr.race == "Quincy")
				  if(!usr.inran)
				   usr.rei -= 150
				   var/M = new/obj/arrow(usr.loc)
				   M:Gowner = usr
				   M:attack = usr.reiatsu
				   walk(M,usr.dir)
				   if(usr.finalb)
				    M:attack = usr.reiatsu * 2.2
				    M:icon = 'quincyarrow2.dmi'
				    if(usr.gotfinal2)
				     M:attack = usr.reiatsu * 2.2
				     spawn(7)
				      var/F = new/obj/arrow(usr.loc)
				      F:Gowner = usr
				      F:attack = usr.reiatsu
				      walk(F,usr.dir)
				   sleep(14)
				   if(usr.sanrei)
				    usr.canattack = 1
				   else
				    sleep(14)
				    usr.canattack = 1
				   return
				  else
				   usr.rei -= 150
				   var/M = new/obj/arrow(usr.loc)
				   M:Gowner = usr
				   M:attack = usr.reiatsu
				   M:attack = usr.reiatsu * 2.2
				   M:icon = 'quincyarrow2.dmi'
				   if(usr.dir == NORTH)
	   	 		var/obj/arrow/B = new /obj/arrow/
	   	 		var/obj/arrow/C = new /obj/arrow/
	   	 		C.loc = locate(usr.x+1, usr.y, usr.z)
	   	 		B.loc = locate(usr.x-1, usr.y, usr.z)
  		 	 	B.dir = usr.dir
 		 	 		C.dir = usr.dir
 		 	 		B.attack = usr.reiatsu
 		 	 		C.attack = usr.reiatsu
 	 		 		B.Gowner = usr
 	 		 		C.Gowner = usr
		 	  		walk(C,NORTH)
		 		 		walk(B,NORTH)
 				  if(usr.dir == SOUTH)
 		  			var/obj/arrow/B = new /obj/arrow/
	  		 		var/obj/arrow/C = new /obj/arrow/
	 	 	 		C.loc = locate(usr.x+1, usr.y, usr.z)
	 	  			B.loc = locate(usr.x-1, usr.y, usr.z)
 	 		 		B.dir = usr.dir
 		 	 		C.dir = usr.dir
 		 	 		B.attack = usr.reiatsu
 		 	 		C.attack = usr.reiatsu
 		 	 		B.Gowner = usr
	 	 	 		C.Gowner = usr
	 	 	 		walk(C,SOUTH)
	 	  			walk(B,SOUTH)
	 	 	 	if(usr.dir == WEST)
	  			 	var/obj/arrow/B = new /obj/arrow/
	  		 		var/obj/arrow/C = new /obj/arrow/
 		  			C.loc = locate(usr.x, usr.y+1, usr.z)
 		 	 		B.loc = locate(usr.x, usr.y-1, usr.z)
 	 		 		B.Gowner = usr
  			 		C.Gowner = usr
  			 		B.attack = usr.reiatsu
 		 	 		C.attack = usr.reiatsu
 	 		 		B.dir = usr.dir
 		 	 		C.dir = usr.dir
 		  			walk(C,WEST)
 		 	 		walk(B,WEST)
 	 		 	if(usr.dir == EAST)
	 	  			var/obj/arrow/B = new /obj/arrow/
 		  			var/obj/arrow/C = new /obj/arrow/
 	 		 		C.loc = locate(usr.x, usr.y-1, usr.z)
 	 		 		B.loc = locate(usr.x, usr.y+1, usr.z)
  			 		B.Gowner = usr
 	 		 		C.Gowner = usr
 	 		 		B.attack = usr.reiatsu
 		 	 		C.attack = usr.reiatsu
 	 		 		B.dir = usr.dir
 		 	 		C.dir = usr.dir
 		 	 		walk(C,EAST)
 	 		 		walk(B,EAST)
	  		  walk(M,usr.dir)
  		   sleep(14)
  		   usr.canattack = 1
 			   return
				if(usr.inshikai)
				 if(usr.stype == "Wind"&&usr.inshikai&&usr.bankai)
				  if(usr.rei <= 450)
				   usr << "<b>Your reiatsu is too low!"
				   return
				  else
				   flick("attack",usr)
				   usr.rei -= 450
			  	 new/obj/elec(locate(usr.x+1,usr.y,usr.z))
			  	 new/obj/elec(locate(usr.x+1,usr.y-1,usr.z))
		   	 new/obj/elec(locate(usr.x+1,usr.y+1,usr.z))
		   	 new/obj/elec(locate(usr.x-1,usr.y-1,usr.z))
		   	 new/obj/elec(locate(usr.x-1,usr.y,usr.z))
		   	 new/obj/elec(locate(usr.x-1,usr.y+1,usr.z))
		   	 new/obj/elec(locate(usr.x,usr.y-1,usr.z))
		   	 new/obj/elec(locate(usr.x,usr.y+1,usr.z))
		   	 new/obj/elec(locate(usr.x,usr.y,usr.z))
		   	 for(var/mob/G in oview(1))
		      var/damage = round(usr.attack/2.25)
		    	 damage+=rand(damage/2,damage/1.5)
		    	 damage+=usr.swordD
	     	 if(damage <= 1)
	   	   	damage = 1
	   	   damage -= G.defence / 2
	   	   G.health -= damage
		  	   if(G.enemy)
		    		 usr.hollowprotection = 1
		  	   view(usr,8) << "<b><font color = red>[usr] attacked [G] for [damage] damage!"
		  	   G.Death(usr)
		  	  sleep(12)
	  	   usr.canattack = 1
		  	  return
		   if(usr.stype == "Kira")
				  flick("attack",usr)
	   	 for(var/mob/J in oview(1))
	      var/damage = round(usr.attack/1.5)
	    	 damage+=rand(damage/2,damage/1.5)
	    	 damage+=usr.swordD
     	 if(damage <= 1)
   	   	damage = 1
   	   damage -= J.defence / 2
   	   J.health -= damage
   	   if(usr.kirashi == 1)
			 	   usr.random = rand(1,2)
			 	   if(usr.random == 1)
			  	   J.rundelay += 1
	        usr.shimastery(20)
			      spawn(70)
			       if(J)
				       J.rundelay -= 1
		 	       if(J.rundelay <= 0)
		 	        J.rundelay = 0
 		   	if(usr.kirashi == 2)
 		  	  usr.random = rand(1,3)
 		  	  if(usr.random == 1)
		 	     J.rundelay += 2
		 	     spawn(130)
		 	      if(J)
		 	       J.rundelay -= 2
		 	      if(J.rundelay <= 0)
		 	       J.rundelay = 0
		 	    if(usr.random == 2)
		 	     J.rundelay += 1
		 	     spawn(130)
		 	      if(J)
		 	       J.rundelay -= 1
		 	       if(J.rundelay <= 0)
		 	        J.rundelay = 0
		 	    if(usr.random == 3)
		 	     J.rundelay += 0
		 	     spawn(130)
		 	      if(J)
		 	       J.rundelay -= 0
		 	       if(J.rundelay <= 0)
		 	        J.rundelay = 0
	  	   if(J.enemy)
	    		 usr.hollowprotection = 1
	  	   view(usr,8) << "<b><font color = red>[usr] attacked [J] for [damage] damage!"
	  	   J.Death(usr)
	  	  sleep(12)
	  	  usr.canattack = 1
	  	  return
				 if(usr.stype == "Hinamori")
			   if(usr.rei <= 180)
				   usr << "<b>Your reiatsu is too low!"
				   return
				  usr.rei -= 180
				  flick("attack",usr)
				  if(!usr.bankai)
				   var/M = new/obj/hina(usr.loc)
				   M:Gowner = usr
				   walk(M,usr.dir)
				   usr.shimastery(10)
				  else
				   var/M = new/obj/hina2(usr.loc)
				   M:Gowner = usr
				   walk(M,usr.dir)
				  sleep(7)
				  usr.canattack = 1
				  return
				if(usr.inshikai)
				 if(usr.stype == "Ichimaru")
				  usr.icon_state = "attack2"
			   usr.frozen = 1
			   var/M = new/obj/shinsou(usr.loc)
			   M:dir = usr.dir
			   M:Gowner = usr
			   walk(M,usr.dir)
			   if(usr.bankai)
			    usr.frozen = 0
			    var/obj/afterImage = new /obj()
		   	 afterImage.layer = MOB_LAYER + 5
	    	 afterImage.icon=usr.icon
    			afterImage.icon_state=usr.icon_state
    			afterImage.overlays=usr.overlays
 	  			afterImage.underlays = usr.underlays
		    	afterImage.dir=usr.dir
		    	afterImage.loc = usr.loc
		    	afterImage.zer = 1
		    	afterImage.owner = M
			   usr.shimastery(4)
 			  return
				var/damage = round(usr.attack/1.5)
				damage+=rand(damage/2,damage/1.5)
				damage+=usr.swordD
				if(damage <= 1)
					damage = 1
				if(usr.stype == "Mayuri"&&usr.inbankai)
				 if(usr.rei <= 180)
				  usr << "<b>Your reiatsu is too low!"
				  return
				 usr.rei -= 180
			  spawn(1)
			   var/K = new/obj/mayuripoison(usr.loc)
			   step(K,usr.dir)
			   for(var/mob/M in K:loc)
			    damage -= M.defence / 2
 		    if(damage <= 1)
 		     damage = 1
			    M.health -= damage
			    if(M.enemy)
		    	 usr.hollowprotection = 1
			    view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
			    M.Death(usr)
			    usr.random = rand(1,100)
				   if(usr.random <= 60&&usr.random > 40)
					   M.frozen = 1
			 	   spawn(35)
			 	   M.frozen = 0
			 	   usr.banmastery(35)
			 	  if(usr.random > 65)
			 	   M.rundelay += 5
			 	   spawn(35)
			 	   M.rundelay -= 5
			 	   usr.banmastery(35)
			   spawn(1)
			    del K
			    var/B = new/obj/mayuripoison(usr.loc)
		     step(B,usr.dir)
		     var/A = new/obj/mayuripoison(usr.loc)
		     step(A,usr.dir)
		     step(A,usr.dir)
		     for(var/mob/M in A:loc)
		      damage -= M.defence / 2
 		     if(damage < 1)
 		      damage = 1
		      M.health -= damage
		      if(M.enemy)
		    	  usr.hollowprotection = 1
		      view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
		      M.Death(usr)
		      usr.random = rand(1,100)
			     if(usr.random <= 60&&usr.random > 40)
				     M.frozen = 1
			 	    spawn(35)
			 	    M.frozen = 0
			 	    usr.banmastery(35)
			 	   if(usr.random > 65)
			 	    M.rundelay += 5
			 	    spawn(35)
			 	    M.rundelay -= 5
			 	    usr.banmastery(35)
		 	   spawn(1)
		      del A
		      var/As = new/obj/mayuripoison(usr.loc)
		      step(As,usr.dir)
		      step(As,usr.dir)
		      var/W = new/obj/mayuripoison(usr.loc)
		      step(W,usr.dir)
		      step(W,usr.dir)
 		     step(W,usr.dir)
 		     for(var/mob/M in W:loc)
 		      damage -= M.defence / 2
 		      if(damage < 1)
 		       damage = 1
 		      if(M.enemy)
		      	 usr.hollowprotection = 1
		       M.health -= damage
		       view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
		       M.Death(usr)
		       usr.random = rand(1,100)
				     if(usr.random <= 60&&usr.random > 40)
		  			   M.frozen = 1
		  	 	   spawn(35)
		  	 	   M.frozen = 0
		  	 	   usr.banmastery(35)
		  	 	  if(usr.random > 65)
		  	 	   M.rundelay += 5
		  	 	   spawn(35)
		  	 	   M.rundelay -= 5
		  	 	   usr.banmastery(35)
		      spawn(1)
		       del A
		       del As
		       del W
		       del B
			  sleep(6)
     usr.canattack = 1
     return
				if(usr.ikkakushikai)
				 usr.icon_state = "attack2"
				 usr.frozen = 1
			  spawn(1)
			   var/K = new/obj/ikkakus1(usr.loc)
			   step(K,usr.dir)
			   for(var/mob/M in K:loc)
			    damage -= M.defence / 2
 		    if(damage <= 1)
 		     damage = 1
			    M.health -= damage
			    var/far = M.dir
			    step(M,K:dir)
			    M.dir = far
			    view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
			    if(M.enemy)
		    	 usr.hollowprotection = 1
			    M.Death(usr)
			    if(usr.stype == "Ikkaku")
        if(usr.inshikai&&usr.shikaidrain > 0)
         usr.shimastery(15)
			   spawn(1)
			    del K
			    var/B = new/obj/ikkakus2(usr.loc)
		     step(B,usr.dir)
		     var/A = new/obj/ikkakus1(usr.loc)
		     step(A,usr.dir)
		     step(A,usr.dir)
		     for(var/mob/M in A:loc)
		      damage -= M.defence / 2
 		     if(damage < 1)
 		      damage = 1
		      M.health -= damage
		      view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
		      if(M.enemy)
		     	 usr.hollowprotection = 1
		      M.Death(usr)
		      if(M.stype == "Ikkaku")
	        if(usr.inshikai&&M.shikaidrain > 0)
	         usr.shimastery(15)
		 	   spawn(1)
		      spawn(2)
		       usr.frozen = 0
		       del A
		       del B
		       usr.icon_state = ""
			  sleep(12)
     usr.canattack = 1
     return
				if(!usr.renjishikai&&!usr.ikkakushikai)
				 flick("attack",usr)
		 	 for(var/mob/M in get_step(usr,usr.dir))
		 	  if(M.enemy)
			    usr.hollowprotection = 0
			   if(usr.inbankai&&usr.stype == "Byakuya"&&usr.senkei)
			    damage += usr.reiatsu / 1.25
				 	damage -= M.defence / 2
				 	if(M.stype == "Ikkaku")
	      if(M.inbankai&&M.bankaidrain > 0)
	       usr.banmastery(8)
				 	if(damage < 1)
				 	 damage = 1
				 	if(usr.stype == "Ichigo")
				 	 if(usr.shikai&&!usr.inbankai)
				 	  M.health -= damage * 1.5
				 	  view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage * 1.5] damage!"
				 	 else
				 	  M.health -= damage
				 	  view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
				 	else
				 	 M.health -= damage
			 	 	view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
			 	 if(usr.hitsugayabankai)
				   spawn(1)
  			   var/K = new/obj/hit1(usr.loc)
  			   step(K,usr.dir)
			     M.random = rand(1,5)
		      if(M.random == 1)
		       M.frozen = 1
	        M.overlays += /obj/icicle
	 	      M.overlays += /obj/icicle2
 		      usr.banmastery(15)
		       spawn(20)
		        M.frozen = 0
		        M.overlays -= /obj/icicle
		        M.overlays -= /obj/icicle2
			      M.Death(usr)
			     spawn(1)
		 	     del K
		 	     var/B = new/obj/hit2(usr.loc)
		       step(B,usr.dir)
		       var/A = new/obj/hit1(usr.loc)
		       step(A,usr.dir)
	  	     step(A,usr.dir)
  		     for(var/mob/M3 in A:loc)
  		      damage -= M3.defence / 2
   	 	    if(damage < 1)
   	 	     damage = 1
  		      M3.health -= damage
  		      view(usr,8) << "<b><font color = red>[usr] attacked [M3] for [damage] damage!"
  		      M3.random = rand(1,5)
  		      if(M3.enemy)
  		     	 usr.hollowprotection = 1
  		      if(M3.random == 1)
  		       M3.frozen = 1
	  	       M3.overlays += /obj/icicle
		         M3.overlays += /obj/icicle2
		         usr.banmastery(15)
		         spawn(20)
		          M3.frozen = 0
		          M3.overlays -= /obj/icicle
		          M3.overlays -= /obj/icicle2
		        M3.Death(usr)
		  	    spawn(1)
		        del A
		        var/As = new/obj/hit2(usr.loc)
		        step(As,usr.dir)
		        step(As,usr.dir)
		        var/W = new/obj/hit1(usr.loc)
		        step(W,usr.dir)
		        step(W,usr.dir)
 		       step(W,usr.dir)
 		       for(var/mob/M2 in W:loc)
 		        damage -= M2.defence / 2
 		        if(damage < 1)
 		         damage = 1
		         M2.health -= damage
		         view(usr,8) << "<b><font color = red>[usr] attacked [M2] for [damage] damage!"
		         if(M2.enemy)
		        	 usr.hollowprotection = 1
		         M2.random = rand(1,5)
		         if(M2.random == 1)
		          M2.frozen = 1
		          M2.overlays += /obj/icicle
		          M2.overlays += /obj/icicle2
		          usr.banmastery(15)
		          spawn(20)
		           M2.frozen = 0
		           M2.overlays -= /obj/icicle
		           M2.overlays -= /obj/icicle2
		         M2.Death(usr)
		        spawn(2)
		         del A
		         del As
		         del W
		         del B
			    sleep(12)
       usr.canattack = 1
       return
				 	if(usr.stype == "Yumichika")
				 	 if(usr.inshikai == 1)
				 	  if(usr.bankai)
				 	   usr.health += damage
				 	   if(usr.health >= usr.mhealth)
				 	    usr.health = usr.mhealth
				 	  else
				 	   usr.health += damage/ 2
				 	   usr.shimastery(20)
				 	   if(usr.health >= usr.mhealth)
				 	    usr.health = usr.mhealth
				 	if(usr.stype == "Rukia")
				 	 if(usr.inshikai == 1||usr.inbankai == 1)
				 	  usr.random = rand(1,100)
				 	  if(usr.random <= 35)
				 	   view(usr,8) << "<b>[usr]: Tsukishiro!"
				 	   M.frozen = 1
		       M.overlays += /obj/icicle
		       M.overlays += /obj/icicle2
		       usr.shimastery(40)
		       spawn(35)
		       if(M)
		        M.frozen = 0
		        M.overlays -= /obj/icicle
		        M.overlays -= /obj/icicle2
		    if(usr.stype == "Mayuri")
				 	 if(usr.inshikai == 1)
				 	  usr.random = rand(1,100)
				 	  if(usr.random <= 75&&usr.random > 50)
				 	   M.frozen = 1
				 	   spawn(35)
				 	   M.frozen = 0
				 	   usr.shimastery(33)
				 	  if(usr.random <= 100&&usr.random > 75)
				 	   M.rundelay += 5
				 	   spawn(35)
				 	   M.rundelay -= 5
				 	   usr.shimastery(33)
				 	M.Death(usr)
				 if(usr.inbankai)
				  if(usr.stype == "Ichigo")
				   sleep(6)
				   usr.canattack=1
				   usr.banmastery(5)
		 	   return
					sleep(12)
		 	 usr.canattack=1
			 if(usr.stype == "Renji"&&src.inshikai)
				 usr.frozen = 1
				 usr.icon_state = "attack2"
			  spawn(1)
			   var/K = new/obj/renji1(usr.loc)
			   step(K,usr.dir)
			   for(var/mob/M in K:loc)
			    damage -= M.defence / 2
 		    if(damage <= 1)
 		     damage = 1
			    M.health -= damage
			    view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
			    if(M.enemy)
		    	 usr.hollowprotection = 1
			    M.Death(usr)
			    usr.shimastery(15)
			   spawn(1)
	 		   del K
	 		   var/B = new/obj/renji2(usr.loc)
	 	    step(B,usr.dir)
	 	    var/A = new/obj/renji1(usr.loc)
	 	    step(A,usr.dir)
	 	    step(A,usr.dir)
	 	    for(var/mob/M in A:loc)
	 	     damage -= M.defence / 2
  		    if(damage < 1)
  		     damage = 1
	 	     M.health -= damage
	 	     view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
	 	     if(M.enemy)
		     	 usr.hollowprotection = 1
	 	     M.Death(usr)
	 	     usr.shimastery(15)
	 	 	  spawn(1)
	 	     del A
	 	     var/As = new/obj/renji2(usr.loc)
	 	     step(As,usr.dir)
	 	     step(As,usr.dir)
	 	     var/W = new/obj/renji1(usr.loc)
	 	     step(W,usr.dir)
	 	     step(W,usr.dir)
  		    step(W,usr.dir)
  		    for(var/mob/M in W:loc)
  		     damage -= M.defence / 2
  		     if(damage < 1)
  		      damage = 1
	 	      M.health -= damage
	        view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
	        if(M.enemy)
		      	 usr.hollowprotection = 1
	 	      M.Death(usr)
	 	      usr.shimastery(15)
	       spawn(1)
	        for(var/mob/M in W:loc)
  		      damage -= M.defence / 2
  		      if(damage < 1)
  		       damage = 1
	 	       M.health -= damage
	         view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
	         if(M.enemy)
		       	 usr.hollowprotection = 1
	 	       M.Death(usr)
	 	       usr.shimastery(15)
	 	      spawn(1)
	 	       del A
	 	       del As
	 	       var/Ge = new/obj/renji1(usr.loc)
	 	       step(Ge,usr.dir)
	 	       step(Ge,usr.dir)
	 	       del W
  		      for(var/mob/M in Ge:loc)
  		       damage -= M.defence / 2
  		       if(damage < 1)
  		        damage = 1
	 	        M.health -= damage
	          view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
	          if(M.enemy)
		        	 usr.hollowprotection = 1
	 	        M.Death(usr)
	 	        usr.shimastery(15)
	         spawn(1)
	 	        del B
	 	        del Ge
	 	        var/jue = new/obj/renji1(usr.loc)
	 	        step(jue,usr.dir)
	 	        del W
  		       for(var/mob/M in jue:loc)
  		        damage -= M.defence / 2
  		        if(damage < 1)
  		         damage = 1
	 	         M.health -= damage
	           view(usr,8) << "<b><font color = red>[usr] attacked [M] for [damage] damage!"
	           if(M.enemy)
		         	 usr.hollowprotection = 1
	 	         M.Death(usr)
	 	         usr.shimastery(15)
	          spawn(1)
	           del jue
	           usr.icon_state = ""
	           usr.frozen = 0
	           usr.canattack = 1

mob
 kido
  verb
   Sai(mob/M in oview(1))
    set category = "Fighting"
    if(usr.rei < 150)
     usr << "<b>Your reiatsu is too low!"
     return
    if(M.enemy)
     return
    if(usr.safe)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: Binding Spell No.1! Sai!"
     usr.firing = 1
     M.frozen = 1
     usr.rei -= 150
     sleep(30)
     M.frozen = 0
     sleep(50)
     usr.firing = 0
   Rikujoukourou(mob/M in oview(3))
    set category = "Fighting"
    if(usr.rei < 2000)
     usr << "<b>Your reiatsu is too low!"
     return
    if(M.enemy)
     return
    if(usr.safe)
     return
    if(M.rundelay >= 3)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: Binding Spell No.61! Rikujoukourou!"
     usr.firing = 1
     usr.rei -= 2000
     M.overlays += 'rikujoukourou.dmi'
     M.rundelay += 2
     spawn(50)
     usr.firing = 0
     sleep(70 - M.level + usr.level)
     M.overlays -= 'rikujoukourou.dmi'
     M.overlays -= 'rikujoukourou.dmi'
     M.rundelay -= 2

   Byakurai()
    set category = "Fighting"
    if(usr.rei < 550)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.safe)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: Destruction Spell No.4! Byakurai!"
     usr.firing = 1
     usr.rei -= 550
     var/K = new/obj/byaku(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(50)
     usr.firing = 0
   Power_Burst()
    set category = "Fighting"
    if(usr.safe)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: [usr.swordname]! Snap!"
     usr.firing = 1
     var/K = new/obj/pinkbyaku(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     step(K,usr.dir)
     step(K,usr.dir)
     step(K,usr.dir)
     step(K,usr.dir)
     step(K,usr.dir)
     step(K,usr.dir)
     step(K,usr.dir)
     step(K,usr.dir)
     step(K,usr.dir)
     step(K,usr.dir)
     step(K,usr.dir)
     sleep(50)
     usr.firing = 0
   Shakkahou()
    set category = "Fighting"
    if(usr.rei < 1050)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.safe)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: Destruction Spell No.31! Shakkahou!"
     usr.firing = 1
     usr.rei -= 1050
     var/K = new/obj/shakkahou(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(50)
     usr.firing = 0
   Soukatsui()
    set category = "Fighting"
    if(usr.rei < 1700)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.safe)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: Destruction Spell No.33! Soukatsui!"
     usr.firing = 1
     usr.rei -= 1700
     var/K = new/obj/soukatsui(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(50)
     usr.firing = 0
   Raikouhou()
    set category = "Fighting"
    if(usr.rei < 3400)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.safe)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: Destruction Spell No.63! Raikouhou!"
     usr.firing = 1
     usr.rei -= 3400
     var/K = new/obj/raikouhou(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(50)
     usr.firing = 0
mob
 silver
  verb
   Haizen()
    set category = "Fighting"
    if(usr.rei < 650)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.safe)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: Feel the wrath of battle and accept this sacred chalice - Sacred Bite!"
     usr.firing = 1
     usr.rei -= 650
     var/K = new/obj/haizen(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(2)
     var/K2 = new/obj/haizen(usr.loc)
     K2:Gowner = usr
     K2:dir = usr.dir
     walk(K2,usr.dir)
     sleep(2)
     var/K1 = new/obj/haizen(usr.loc)
     K1:Gowner = usr
     K1:dir = usr.dir
     walk(K1,usr.dir)
     sleep(60)
     usr.firing = 0
   Ransoutengai()
    set category = "Fighting"
    if(usr.rei < usr.mrei / 1.5)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.usedran)
     return
    if(usr.safe)
     return
    if(usr.seeleuse)
     return
    if(!usr.firing)
     usr.usedran = 1
     usr.inran = 1
     usr.underlays += 'quincyfinalmove.dmi'
     usr.rundelay = 0
     view(8) << "<b>[usr]: Heavenly Wild Puppet Suit!"
     sleep(600)
     usr.rundelay = 5
     usr.underlays = 0
     usr.rei = 0
     usr.inran = 0
     sleep(200)
     usr.rundelay = 2
     sleep(1000)
     usr.usedran = 0
   Gritz(mob/M in oview(6))
    set category = "Fighting"
    if(usr.rei < 950)
     usr << "<b>Your reiatsu is too low!"
     return
    if(M.enemy)
     return
    if(usr.safe)
     return
    if(usr.seeleuse)
     return
    if(M.rundelay >= 3)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: A silver rod strikes the five-fingered stone bed - Quintuple Restraining Frames!"
     usr.firing = 1
     usr.rei -= 950
     M.overlays += 'silvergritz.dmi'
     M.rundelay += 7
     sleep(60 - M.level + usr.level)
     if(M)
      M.overlays -= 'silvergritz.dmi'
      M.overlays -= 'silvergritz.dmi'
      M.rundelay -= 7
     sleep(50)
     usr.firing = 0
   Volcore()
    set category = "Fighting"
    if(usr.rei < 1050)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.safe)
     return
    if(usr.seeleuse)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: Tilt the goblet to the west - Emerald Grail!"
     usr.firing = 1
     usr.rei -= 1050
     var/K = new/obj/volcore(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(50)
     usr.firing = 0
   Sprenger()
    set category = "Fighting"
    if(usr.rei < usr.mrei / 1.5)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.safe)
     return
    if(usr.seele > 0)
     return
    if(usr.seeleuse)
     return
    if(usr.bowon)
     usr << "<b>Please remove your bow."
     return
    if(!usr.firing)
     usr.seeleuse = 1
     view(8) << "<b>[usr]: Seele Schneider! Activate, Sprenger!"
     usr.rei -= usr.mrei / 1.5
     usr.overlays +=/obj/seele1
     usr.overlays +=/obj/seele2
     usr.overlays +=/obj/seele3
     usr.overlays +=/obj/seele4
     usr.overlays +=/obj/seele5
     usr.seele = 5

mob
 var
  tmp/inran = 0
  tmp/usedran = 0
  tmp/seele = 0
  tmp/seeleuse
obj
 seele1
  icon = 'silverseele.dmi'
  pixel_y = 32
obj
 seele2
  icon = 'silverseele.dmi'
  pixel_x =32
  pixel_y = 10
obj
 seele3
  icon = 'silverseele.dmi'
  pixel_x =-32
  pixel_y = 10
obj
 seele4
  icon = 'silverseele.dmi'
  pixel_y =-32
  pixel_x =-16
obj
 seele5
  icon = 'silverseele.dmi'
  pixel_y =-32
  pixel_x =16
mob
 yoshi
  verb
   Life_Shaver()
    set category = "Fighting"
    if(usr.safe)
     return
    if(usr.rei <= 1600)
			  usr << "<b>Your reiatsu is too low!"
			  return
    if(!usr.firing)
     usr.rei -= 1600
     usr.firing = 1
     var/count = 0
     ser
      if(count <= 5)
       var/K = new/obj/yoshisword(usr.loc)
       K:Gowner = usr
       K:dir = usr.dir
       walk(K,usr.dir)
       count += 1
       sleep(1)
       goto ser
     sleep(50)
     usr.firing = 0
mob
 fire
  verb
   Fire_Ball()
    set category = "Fighting"
    if(usr.safe)
     return
    if(usr.rei <= 300)
			  usr << "<b>Your reiatsu is too low!"
			  return
    if(!usr.firing)
     usr.rei -= 300
     usr.firing = 1
     var/K = new/obj/fireb(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(30)
     usr.firing = 0
mob
 metal
  verb
   Metal_Ball()
    set category = "Fighting"
    if(usr.safe)
     return
    if(!usr.firing)
     usr.firing = 1
     view(usr,8) << "<b>[usr.swordname] is charging up an Metal Ball!"
     sleep(10)
     var/K = new/obj/metalb(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(50)
     usr.firing = 0
mob
 flash
  verb
   Shunpo()
    set category = "Fighting"
    if(usr.flashstep)
     usr.flashstep = 0
     usr << "<b>You are not using Shunpo anymore."
    else
     usr.flashstep = 1
     usr << "<b>You start using Shunpo!"
mob
 flash
  verb
   Hirenhyaku()
    set category = "Fighting"
    if(usr.flashstep)
     usr.flashstep = 0
     usr << "<b>You are not using Hirenhyaku anymore."
    else
     usr.flashstep = 1
     usr << "<b>You start using Hirenhyaku!"
   Sonido()
    set category = "Fighting"
    if(usr.flashstep)
     usr.flashstep = 0
     usr << "<b>You are not using Sonido anymore."
    else
     usr.flashstep = 1
     usr << "<b>You start using Sonido!"
obj
 afterimage
  icon = 'flashstep2.dmi'
  zer = 1
  New()
   spawn(5)
   del src
obj
 afterimage1
  icon = 'flashstep.dmi'
  zer = 1
  New()
   spawn(5)
   del src
obj
 afterimage2
  icon = 'flashstep3.dmi'
  zer = 1
  New()
   spawn(5)
   del src
mob
 var
  notarara = 0


mob
 getsuga
  verb
   getsuga2()
    set name = "Wind Licht Schneide"
    set category = "Fighting"
    if(usr.safe)
		   usr << "<b>You are in safe zone!"
		   return
		  if(usr.rei <= 2000)
			  usr << "<b>Your reiatsu is too low!"
			  return
    if(!usr.firing)
     usr.rei -= 2000
     usr.firing = 1
     if(usr.dir == NORTH)
		 			var/obj/yaiba/A = new /obj/yaiba4/
		 			var/obj/yaiba2/B = new /obj/yaiba5/
		 			var/obj/yaiba1/C = new /obj/yaiba3/
		 			A.loc = locate(usr.x, usr.y, usr.z)
		 			C.loc = locate(usr.x+1, usr.y, usr.z)
		 			B.loc = locate(usr.x-1, usr.y, usr.z)
		 			A.dir = NORTH
		 			B.dir = NORTH
			 		C.dir = NORTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,NORTH)
			 		walk(C,NORTH)
			 		walk(B,NORTH)
				 if(usr.dir == SOUTH)
			 		var/obj/yaiba/A = new /obj/yaiba4/
			 		var/obj/yaiba1/B = new /obj/yaiba3/
			 		var/obj/yaiba2/C = new /obj/yaiba5/
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x+1, usr.y, usr.z)
			 		B.loc = locate(usr.x-1, usr.y, usr.z)
			 		A.dir = SOUTH
			 		B.dir = SOUTH
			 		C.dir = SOUTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,SOUTH)
			 		walk(C,SOUTH)
			 		walk(B,SOUTH)
			 	if(usr.dir == WEST)
			 		var/obj/yaiba1/A = new /obj/yaiba4/
			 		var/obj/yaiba2/B = new /obj/yaiba5/
			 		var/obj/yaiba/C = new /obj/yaiba3/
			 		A.loc = locate(usr.x, usr.y+1, usr.z)
			 		C.loc = locate(usr.x, usr.y, usr.z)
			 		B.loc = locate(usr.x, usr.y-1, usr.z)
			 		A.dir = WEST
			 		B.dir = WEST
			 		C.dir = WEST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,WEST)
			 		walk(C,WEST)
			 		walk(B,WEST)
			 	if(usr.dir == EAST)
			 		var/obj/yaiba1/A = new /obj/yaiba4/
			 		var/obj/yaiba2/B = new /obj/yaiba5/
			 		var/obj/yaiba/C = new /obj/yaiba3/
			 		A.loc = locate(usr.x, usr.y-1, usr.z)
			 		C.loc = locate(usr.x, usr.y, usr.z)
			 		B.loc = locate(usr.x, usr.y+1, usr.z)
			 		A.dir = EAST
			 		B.dir = EAST
			 		C.dir = EAST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,EAST)
			 		walk(C,EAST)
			 		walk(B,EAST)
			 	sleep(60)
			 	usr.firing = 0
mob
 getsuga
  verb
   getsuga()
    set name = "Getsuga Tenshou"
    set category = "Fighting"
    if(usr.safe)
		   usr << "<b>You are in safe zone!"
		   return
		  if(usr.rei <= 2000)
			  usr << "<b>Your reiatsu is too low!"
			  return
    if(!usr.firing)
     usr.rei -= 2000
     usr.firing = 1
     if(usr.dir == NORTH)
		 			var/obj/yaiba/A = new /obj/yaiba/
		 			var/obj/yaiba2/B = new /obj/yaiba2/
		 			var/obj/yaiba1/C = new /obj/yaiba1/
		 			if(usr.inbankai)
		 			 A.icon = 'getsugablack.dmi'
		 			 B.icon = 'getsugablack.dmi'
		 			 C.icon = 'getsugablack.dmi'
		 			A.loc = locate(usr.x, usr.y, usr.z)
		 			C.loc = locate(usr.x+1, usr.y, usr.z)
		 			B.loc = locate(usr.x-1, usr.y, usr.z)
		 			A.dir = NORTH
		 			B.dir = NORTH
			 		C.dir = NORTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,NORTH)
			 		walk(C,NORTH)
			 		walk(B,NORTH)
				 if(usr.dir == SOUTH)
			 		var/obj/yaiba/A = new /obj/yaiba/
			 		var/obj/yaiba1/B = new /obj/yaiba1/
			 		var/obj/yaiba2/C = new /obj/yaiba2/
			 		if(usr.inbankai)
			 		 A.icon = 'getsugablack.dmi'
			 		 B.icon = 'getsugablack.dmi'
			 		 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x+1, usr.y, usr.z)
			 		B.loc = locate(usr.x-1, usr.y, usr.z)
			 		A.dir = SOUTH
			 		B.dir = SOUTH
			 		C.dir = SOUTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,SOUTH)
			 		walk(C,SOUTH)
			 		walk(B,SOUTH)
			 	if(usr.dir == WEST)
			 		var/obj/yaiba1/A = new /obj/yaiba1/
			 		var/obj/yaiba2/B = new /obj/yaiba2/
			 		var/obj/yaiba/C = new /obj/yaiba/
			 		if(usr.inbankai)
			 		 A.icon = 'getsugablack.dmi'
			 		 B.icon = 'getsugablack.dmi'
			 		 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(usr.x, usr.y+1, usr.z)
			 		C.loc = locate(usr.x, usr.y, usr.z)
			 		B.loc = locate(usr.x, usr.y-1, usr.z)
			 		A.dir = WEST
			 		B.dir = WEST
			 		C.dir = WEST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,WEST)
			 		walk(C,WEST)
			 		walk(B,WEST)
			 	if(usr.dir == EAST)
			 		var/obj/yaiba1/A = new /obj/yaiba1/
			 		var/obj/yaiba2/B = new /obj/yaiba2/
			 		var/obj/yaiba/C = new /obj/yaiba/
			 		if(usr.inbankai)
			 		 A.icon = 'getsugablack.dmi'
			 		 B.icon = 'getsugablack.dmi'
			 		 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(usr.x, usr.y-1, usr.z)
			 		C.loc = locate(usr.x, usr.y, usr.z)
			 		B.loc = locate(usr.x, usr.y+1, usr.z)
			 		A.dir = EAST
			 		B.dir = EAST
			 		C.dir = EAST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,EAST)
			 		walk(C,EAST)
			 		walk(B,EAST)
			 	sleep(60)
			 	usr.firing = 0

mob
 hitsu
  verb
   shoot()
    set name = "Shoot Dragon"
    set category = "Fighting"
    if(usr.safe)
     return
    if(usr.rei <= 1400)
			  usr << "<b>Your reiatsu is too low!"
			  return
    if(usr.firing == 0)
     usr.firing = 1
     usr.rei -= 1400
     var/K = new/obj/ice(usr.loc)
     K:Gowner = usr
     walk(K,usr.dir)
     if(usr.stype == "Hitsugaya")
	     usr.shimastery(15)
     sleep(50)
     usr.firing = 0
mob
 rukia
  verb
   shoot()
    set name = "Hakuren"
    set category = "Fighting"
    if(usr.safe)
     return
    if(usr.rei <= 1800)
			  usr << "<b>Your reiatsu is too low!"
			  return
    if(usr.firing == 0)
     usr.firing = 1
     usr.rei -= 1800
     view(usr,8) << "<b>[usr]: Hakuren!"
     var/K = new/obj/rukiaban(usr.loc)
     K:Gowner = usr
     walk(K,usr.dir)
     usr.banmastery(10)
     sleep(50)
     usr.firing = 0

mob
 hollow
  verb
   Cero()
    set category = "Fighting"
    if(usr.safe)
     return
    if(usr.rei <= 500)
			  usr << "<b>Your reiatsu is too low!"
			  return
    if(usr.firing == 0)
     usr.firing = 1
     usr.rei -= 500
     var/K = new/obj/cero(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(45)
     usr.firing = 0
   Cero2()
    set name = "Gran Rey Cero"
    set category = "Fighting"
    if(usr.safe)
     return
    if(usr.rei <= 2000)
			  usr << "<b>Your reiatsu is too low!"
			  return
    if(usr.firing == 0)
     usr.firing = 1
     usr.rei -= 2000
     var/K2 = new/obj/charge(usr.loc)
     new/obj/ceroc(locate(usr.x-5,usr.y,usr.z))
     new/obj/ceroc(locate(usr.x+5,usr.y,usr.z))
     new/obj/ceroc(locate(usr.x+5,usr.y-5,usr.z))
     new/obj/ceroc(locate(usr.x-5,usr.y-5,usr.z))
     new/obj/ceroc(locate(usr.x,usr.y-5,usr.z))
     new/obj/ceroc(locate(usr.x,usr.y+5,usr.z))
     new/obj/ceroc(locate(usr.x+5,usr.y+5,usr.z))
     new/obj/ceroc(locate(usr.x-5,usr.y+5,usr.z))
     for(var/obj/ceroc/DF in oview(6))
      walk_towards(DF,usr,0)
     K2:icon = 'ceroc2.dmi'
     sleep(5)
     if(usr.dir == NORTH)
	  			var/obj/ccero/A = new /obj/ccero/
	  			var/obj/ccero/B = new /obj/ccero/
	  			var/obj/ccero/C = new /obj/ccero/
	  			A.loc = locate(usr.x, usr.y, usr.z)
	  			C.loc = locate(usr.x+1, usr.y, usr.z)
	  			B.loc = locate(usr.x-1, usr.y, usr.z)
	  			B.icon_state = "1"
	  			C.icon_state = "2"
	  			A.dir = usr.dir
 		 		B.dir = usr.dir
 		 		C.dir = usr.dir
		  		A.Gowner = usr
 		 		B.Gowner = usr
 		 		C.Gowner = usr
		  		walk(A,NORTH)
		  		walk(C,NORTH)
			 		walk(B,NORTH)
			  if(usr.dir == SOUTH)
		  		var/obj/ccero/A = new /obj/ccero/
	  			var/obj/ccero/B = new /obj/ccero/
	  			var/obj/ccero/C = new /obj/ccero/
	 	 		A.loc = locate(usr.x, usr.y, usr.z)
	 	 		C.loc = locate(usr.x+1, usr.y, usr.z)
	 	 		B.loc = locate(usr.x-1, usr.y, usr.z)
	 	 		C.icon_state = "1"
	 	 		B.icon_state = "2"
	 	 		A.dir = usr.dir
 		 		B.dir = usr.dir
 		 		C.dir = usr.dir
	 	 		A.Gowner = usr
	 	 		B.Gowner = usr
	 	 		C.Gowner = usr
	 	 		walk(A,SOUTH)
	 	 		walk(C,SOUTH)
	 	 		walk(B,SOUTH)
	 	 	if(usr.dir == WEST)
		 		 var/obj/ccero/A = new /obj/ccero/
	  			var/obj/ccero/B = new /obj/ccero/
	  			var/obj/ccero/C = new /obj/ccero/
 		 		A.loc = locate(usr.x, usr.y+1, usr.z)
 		 		C.loc = locate(usr.x, usr.y, usr.z)
 		 		B.loc = locate(usr.x, usr.y-1, usr.z)
 		 		A.Gowner = usr
 		 		B.Gowner = usr
 		 		C.Gowner = usr
 		 		A.dir = usr.dir
 		 		B.dir = usr.dir
 		 		C.dir = usr.dir
 		 		B.icon_state = "1"
 		 		A.icon_state = "2"
 		 		walk(A,WEST)
 		 		walk(C,WEST)
 		 		walk(B,WEST)
 		 	if(usr.dir == EAST)
		 		 var/obj/ccero/A = new /obj/ccero/
	  			var/obj/ccero/B = new /obj/ccero/
	  			var/obj/ccero/C = new /obj/ccero/
 		 		A.loc = locate(usr.x, usr.y-1, usr.z)
 		 		C.loc = locate(usr.x, usr.y, usr.z)
 		 		B.loc = locate(usr.x, usr.y+1, usr.z)
 		 		A.Gowner = usr
 		 		B.Gowner = usr
 		 		C.Gowner = usr
 		 		A.dir = usr.dir
 		 		B.dir = usr.dir
 		 		C.dir = usr.dir
 		 		A.icon_state = "2"
 		 		B.icon_state = "1"
 		 		walk(A,EAST)
 		 		walk(C,EAST)
 		 		walk(B,EAST)
    sleep(80)
    usr.firing = 0

obj
 elec
  icon = 'electricity.dmi'
  layer =100
  New()
   spawn(20)
   del src
mob
 inoue
  verb
   Koten_Zanshun()
    set category = "Fighting"
    if(usr.safe)
     return
    if(!usr.inouezip)
     view(8) << "<b>[usr]: Koten Zanshun! I reject!"
     usr.inouezip = 1
     usr.rei -= 500
     var/K = new/obj/inouezip(usr.loc)
     K:Gowner = usr
     K:dir = usr.dir
     walk(K,usr.dir)
     sleep(50)
     usr.inouezip = 0