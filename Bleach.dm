

client
	script = "<STYLE>BODY {background: black; font-size: 1;color: white}</STYLE>"

world
 New()
  bountohealth()
  shiban()
mob
	Stat()
	 statpanel("Stats")
	 if(statpanel("Stats"))
		 stat("Name: [src]")
		 stat("-----------------------------------")
		 stat("Level: [level]")
		 stat("Race: [race]")
		 stat("Health: [health]/[mhealth]")
		 stat("Reiatsu: [rei]/[mrei]")
		 stat("Attack: [attack]")
		 stat("Defence: [defence]")
		 stat("Reiatsu Power: [reiatsu]")
		 stat("Fatigue: [fatigue]%")
		 stat("Experience: [exp]/[mexp]")
		 stat("-----------------------------------")
		 stat("Money: [money]")
		 stat("Kills: [kills]")
		 stat("Deaths: [deaths]")
		 stat("Location: [src.x],[src.y],[src.z]")
 	statpanel("Inventory")
  if(statpanel("Inventory"))
  	for(var/obj/O in contents)
   	stat(O)
  sleep(2)
var
 private = 0


var/list/profane = list("fuck","nigger","chink","bich","fuk","nigga","bitch","dick","penis","vagina","cunt","slut","www.","games.byond.com")
var/list/tags = list("<font")
var/Banned_Ip_list[0]
var/log = 0
mob/proc/filter_(T as text, var/list/L)
	for(var/O in L)
		if(findtext(T,O))
			return TRUE
mob/proc/spamcheck()
	if(src.spamcheck >= 5)
		return TRUE
	else
		src.spamcheck += 1
		spawn(10)
		src.spamcheck -= 1
proc/ipban(address)
	if(!Banned_Ip_list.Find(address) && address &&address!="localhost" &&address!="127.0.0.1")
		Banned_Ip_list.Add(address)
proc/scan(mob/M in world)
	var/mob/player
	for(player in world)
		if(player.client && player != M)
			return TRUE
			break
		else
			return
client
 mouse_pointer_icon = /obj/arrowcursor


obj/arrowcursor
 icon = 'cursor.dmi'

 name = ""
 layer = FLY_LAYER
 mouse_over_pointer = MOUSE_ACTIVE_POINTER
mob
	proc
		profane()
			src << "<b>Please don't use profanity in your sentences!"
		html()
			src << "<b>Please do not use html in your name!"







mob/var/GM=0




client
	North()
		if(usr.renjibankai)
		 if(usr.retract)
		  return
			for(var/mob/zabimaru/P in world)
			 if(P.owner == usr)
			 	if(!P.frozen)
			 		step(P,NORTH)
			 		usr.zabitimes += 1
			 		if(usr.zabitimes >= 35)
			 		 P.moving = 0
			 		 usr.retract = 1
			 		 loop
			 		  step_towards(P,usr)
			 		  for(var/obj/zabtrail/M in oview(P,1))
			 		   del M
			 		  for(var/mob/M in oview(P,1))
			 		   if(M == usr)
			 		    usr.zabitimes = 1
			 		  sleep(1)
			 		  if(P)
			 		   P.moving = 0
			 		   usr.zabitimes -= 1
			 		   if(usr.zabitimes == 0)
			 		    usr.retract = 0
			 		    for(var/obj/zabtrail/M in world)
			 		     if(M.owner == P)
			 		      del M
			  		  else
			  		   goto loop
			 		return
		if(!usr.moving)
			if(!usr.frozen)
				step(usr,NORTH)
			else
				..()

		else
			return 0
	South()
		if(usr.renjibankai)
		 if(usr.retract)
		  return
			for(var/mob/zabimaru/P in world)
			 if(P.owner == usr)
			 	if(!P.frozen)
			 		step(P,SOUTH)
			 		usr.zabitimes += 1
			 		if(usr.zabitimes >= 35)
			 		 P.moving = 0
			 		 usr.retract = 1
			 		 loop
			 		  step_towards(P,usr)
			 		  for(var/obj/zabtrail/M in oview(P,1))
			 		   del M
			 		  for(var/mob/M in oview(P,1))
			 		   if(M == usr)
			 		    usr.zabitimes = 1
			 		  sleep(1)
			 		  if(P)
			 		   P.moving = 0
			 		   usr.zabitimes -= 1
			 		   if(usr.zabitimes == 0)
			 		    usr.retract = 0
			 		    for(var/obj/zabtrail/M in world)
			 		     if(M.owner == P)
			 		      del M
			  		  else
			  		   goto loop
			 		return
		if(!usr.moving)
			if(!usr.frozen)
				step(usr,SOUTH)
		 else
				..()

		else
			return 0
	East()
		if(usr.renjibankai)
		 if(usr.retract)
		  return
			for(var/mob/zabimaru/P in world)
			 if(P.owner == usr)
			 	if(!P.frozen)
			 		step(P,EAST)
			 		usr.zabitimes += 1
			 		if(usr.zabitimes >= 35)
			 		 P.moving = 0
			 		 usr.retract = 1
			 		 loop
			 		  step_towards(P,usr)
			 		  for(var/obj/zabtrail/M in oview(P,1))
			 		   del M
			 		  for(var/mob/M in oview(P,1))
			 		   if(M == usr)
			 		    usr.zabitimes = 1
			 		  sleep(1)
			 		  if(P)
			 		   P.moving = 0
			 		   usr.zabitimes -= 1
			 		   if(usr.zabitimes == 0)
			 		    usr.retract = 0
			 		    for(var/obj/zabtrail/M in world)
			 		     if(M.owner == P)
			 		      del M
			  		  else
			  		   goto loop
			 		return
		if(!usr.moving)
			if(!usr.frozen)
				step(usr,EAST)
			else
				..()

		else
			return 0
	West()
		if(usr.renjibankai)
		 if(usr.retract)
		  return
			for(var/mob/zabimaru/P in world)
			 if(P.owner == usr)
			 	if(!P.frozen)
			 		step(P,WEST)
			 		usr.zabitimes += 1
			 		if(usr.zabitimes >= 35)
			 		 P.moving = 0
			 		 usr.retract = 1
			 		 loop
			 		  step_towards(P,usr)
			 		  for(var/obj/zabtrail/M in oview(P,1))
			 		   del M
			 		  for(var/mob/M in oview(P,1))
			 		   if(M == usr)
			 		    usr.zabitimes = 1
			 		  sleep(1)
			 		  if(P)
			 		   P.moving = 0
			 		   usr.zabitimes -= 1
			 		   if(usr.zabitimes == 0)
			 		    usr.retract = 0
			 		    for(var/obj/zabtrail/M in world)
			 		     if(M.owner == P)
			 		      del M
			  		  else
			  		   goto loop
			 		return
		if(!usr.moving)
			if(!usr.frozen)
				step(usr,WEST)
			else
				..()
		else
			return 0

