mob
	var
		tele = 0

mob/GM1
 verb
  Fix(mob/M as mob in world)
   set category = "GM"
   if(usr.lock)
    return
   M << "<b>[usr] has fixed you!"
   usr << "<b>[M] has been fixed by you!"
   M.overlays = 0
   if(M.race == "Human"||M.race == "Bounto"||M.race == "Vaizard"||M.race == "Shinigami"||M.race == "Sado"||M.race == "Inoue"||M.race == "Quincy"||M.race == "Arrancar")
    M.icon = 'base.dmi'
   if(M.race == "Hollow")
    if(M.level < 30)
     M.icon = 'hollow.dmi'
    if(M.level < 80).
     M.icon = 'hollowstrong.dmi'
     M.overlays += /obj/strong1
     M.overlays += /obj/strong2
     M.overlays += /obj/strong3
     M.overlays += /obj/strong4
     M.overlays += /obj/strong5
    if(M.level < 120)
     M.icon = 'meno.dmi'
     M.overlays += /obj/menos2
     M.overlays += /obj/menos3
   M.sight = 0
   M.loc = usr.loc
   M.frozen = 0
   M.invisibility = 0
   M.safe = 0
   M.resting = 0
   M.underlays = 0
   M.firing = 0

		Boot(mob/M in world)
		 set name = "Boot"
		 set category = "GM"
		 if(usr.lock)
    return
		 if(src.client)
		 	if(M == src)
		 		return
		 	if(M.GM >= usr.GM)
     world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to boot level [M.GM] GM [M]!"
     return
		 	if(M:key == "Reyout"||M.key=="CoolJon31")
		 	 if(M == usr)
		 	  return
		 	 else
		 	  world << "<b><font color = red>GM Info: [M] has booted [usr] for trying to boot him."
		 	 	del(usr.client)
		 	 return
		 	else
		 		if(M != null)
		 			var/R = input("Why are you booting [M:name]?","Boot") as text|null
		 			if(R == "" ||R == null)
		 				world << "<b><font color = red>GM Info: [src] has booted [M]"
		 			else
		 				world << "<b><font color = red>GM Info: [src] has booted [M] ([R])"
		 			del(M.client)
		 			if(M)
			    del(M)
		GMOOC(msg as text)
		 set category = "GM"
		 set name = "GM Talk"
		 if(usr.lock)
    return
		 for(var/mob/M in world)
		 	if(M.GM)
		 		M<<"<b><font color = red>(GM Talk)([usr]: [msg])"
		Black_Screen_Clothing_Fix(mob/M in world)
		 set category = "GM"
		 usr << "<b>This verb is for people that suffered black screen bug. If you use this for your own benefits you WILL get punished."
		 if(M.race == "Shinigami")
		  var/K = new/obj/shini
		  K:loc = M
		  var/S = new/obj/sword
		  S:loc = M
		 if(M.race == "Vaizard")
		  var/S = new/obj/sword
		  S:loc = M
		 if(M.race == "Arrancar")
		  var/S = new/obj/sword
		  S:loc = M
		  var/D = new/obj/arrancarsuit
		  D:loc = M
		 if(M.race == "Quincy")
		  var/S = new/obj/quincy
		  S:loc = M
mob/GM2
 verb
  Mute(mob/M as mob in world)
	 	set category = "GM"
	 	if(usr.lock)
    return
   if(M.GM >= usr.GM)
    world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to mute level [M.GM] GM [M]!"
    return
   switch(alert("Are you sure you want to mute [M]?","Mute [M]","Yes","No"))
				if("Yes")
					goto Yes
				if("No")
					return
			return
			Yes
				var/Reason=input("Why are you muting him?.")as null|text
				var/Time=input({"How long do you want to mute him for?)"})as num
				if(Time>=1)
					Time*=10
				if(Time<=0)
					return
				if(Reason)
					if(Time)
						world<<"<b><font size = 1><font color = red>[M] has been muted by [src]. ([Reason])([Time/10] Seconds)"
					else
						world<<"<b><font size = 1><font color = red>[M] has been muted by [src]. ([Reason])"
				else
					if(Time)
						world<<"<b><font size = 1><font color = red>[M] has been muted by [src]. ([Time/10] Seconds)"
					else
						world<<"<b><font size = 1><font color = red>[M] has been muted by [src]."
				M.muted=1
				if(Time<=0)
					return
				sleep(Time)
				if(!M)return
				M.muted=0
				world<<"<b><font size = 1>[M] has been <font color=red>Unmuted."
				return	 	text2file("[time2text(world.realtime)]: [M] was muted by [usr]<BR>","GMlog.html")
 	Unmute(mob/M as mob in world)
  	set category = "GM"
 		if(usr.lock)
    return
 		if(M.muted)
 		 M.muted = 0
 		 world << "<b><font size=1><font color = red>GM Info: [src] unmutes [M]"
 		 text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
  GM_House()
   set category = "GM"
   usr.loc = locate(48,48,1)
   usr.safe = 0
  Delete(M as obj in view(8))
	 	set name = "Delete"
	 	set category = "GM"
	 	if(usr.lock)
    return
	 	del(M)
  Summon(mob/M in world)
	 	set name = "Summon"
	 	set category = "GM"
	 	if(usr.lock)
    return
   if(M.enemy||M.vailast)
    return
   if(M.npc)
    return
	 	if(M != src)
	 		M.loc = locate(usr.x,usr.y,usr.z)
	 		M.safe = 0
		Teleport(mob/M in world)
			set category = "GM"
			if(usr.lock)
				return
			if(M.enemy||M.vailast)
				return
			if(M.tele == 1)
				return
			else
				usr.loc = locate(M.x,M.y,M.z)
				usr.safe = 0

 	Announce(txt as text)
			set name = "Announce"
			set category = "GM"
			world << "<font size=3><font color = red><b><center>[usr] would like to announce:<center><br>[txt]"
mob/GM3
 verb
  Rename(mob/M as mob in world)
		 set category="GM"
		 if(usr.lock)
    return
		 if(M.key == "Reyout")
		  if(M != usr)
		   return
		 var/ID=input("What do you wish to rename [M]'s name to?")as text
		 if(ID == "")
		  return
		 world<<"<b><font color = yellow>Info: [usr] has changed [M]'s name to [ID]!"
		 M.name=ID

  Create()
	 	set name = "Create"
	 	set category = "GM"
	 	if(usr.lock)
    return
	 	var/varItem
	 	var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
	 	if(varType == "Cancel")
	 		return
	 	if(varType == "Object")
	 		varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
	 	if(varType == "Mob")
	 		varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
	 	if(varType == "Turf")
	 		varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
	 	if(varItem == "Cancel")
	 		return
	 	new varItem(locate(src.x,src.y,src.z))

		Reboot()
		 set name = "Reboot"
		 set category = "GM"
		 if(usr.lock)
    return
		 world << "<b><font color = red>World Rebooting in 30 seconds. Save! This was triggered by [usr]!"
		 sleep(100)
		 world << "<b><font color = red>World Rebooting in 20 seconds. Save!"
		 sleep(100)
		 world << "<b><font color = red>World Rebooting in 10 seconds. Save!"
		 sleep(100)
		 world.Reboot()
		World_Mute_Toggle()
	 	set category = "GM"
	 	if(usr.lock)
    return
	 	if(worldC == 1)
	 	 world << "<b><font color = red>GM Info: [src] mutes the world!"
	 	 worldC=0
	 	else
	 	 world << "<b><font color = red>GM Info: [src] unmutes the world!"
	 	 worldC=1

mob/GM4
	verb
	 Key_Ban(mob/M in world)
			set category = "GM"
			set name = "Ban(key)"
			if(usr.lock)
    return
   if(M.GM >= usr.GM)
    world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to key ban level [M.GM] GM [M]!"
    return
			if(!M) return
			if(M==usr)
				return
			if(M.key=="Reyout"||M.key=="CoolJon31")
				world<<"<b><font size=1><font color = red>Abuse Info: [usr] tried to ban the owner of game!"
				return
 		Bans:Add(M.key)
 		if(M.key != null)
			 Bans[M.key]="[M.client.address]"
			world<<"<b><font size=1><font color = red>GM Info: [M] has been banned by [usr].(Key)"
			del(M.client)
			if(M)
			 del(M)
		Manual_Ban(mkey as text)
			set category = "GM"
			if(usr.lock)
    return
			if(!mkey) return
			if(mkey == "Reyout"||mkey=="CoolJon31")
			 world<<"<b><font size=1><font color = red>Abuse Info: [usr] tried to ban the owner of game!"
			 return
			if(mkey in Bans)
				usr<<"<b>They are already banned!"
				return
			if(mkey==usr.key)
				usr<<"<font color = red><b>You cant ban yourself!</font>"
				return
			Bans:Add(mkey)
			world<<"<b><font size=1><font color = red>GM Info: [mkey] has been banned by [usr].(Key)"
  UnBanKey(Key in Bans)
	 	set category = "GM"
			set name = "Unban(key)"
			if(usr.lock)
    return
			if(!Key) return
			var/confirm=input(usr,"Unban","Are you sure you want to unban [Key]?") in list("Yes","No")
			switch(confirm)
				if("Yes")
					Bans:Remove(Key)
					world<<"<b><font size=1><font color = red>GM Info: [Key] has been unbanned by [usr].(Key)"
				if("No")
					return

mob/GM5
	verb
	 IPBan(mob/M in world)
			set category = "GM"
			set name = "Ban(IP)"
			set desc = "IP Ban Someone in the world."
			if(M.lock)
				return
			if(M.GM >= usr.GM)
				world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to IP ban level [M.GM] GM [M]!"
				return
			if(!M) return
			if(M==usr)
				return
			if(M.key=="Berlin2222"||M.key=="King-manga-man")
				if(M == usr)
					return
				else
					world << "<b><font color = red>GM Info: [M] has banned [usr] for trying to ip ban him."
					del(usr.client)
			if(M.key != null)
				IPBans:Add(M.client.address)
				var/savefile/save
				save = new ("Bans.sav")
				save["IPBans"] << IPBans
				world<<"<b><font size=1><font color = red>GM Info: [M] has been banned by [usr].(IP)"
				del(M.client)
				return
			if(M.key != null)
				IPBans:Add(M.client.address)
				var/savefile/save
				save = new ("Bans.sav")
				save["IPBans"] << IPBans
				world<<"<b><font size=1><font color = red>GM Info: [M] has been banned by [usr].(IP)"
				del(M.client)
				return
			if(M)
				del(M)
		UnBanIP(IP in IPBans)
			set category = "GM"
			set name = "Unban(IP)"
			if(usr.lock) return
			if(!IP) return
			var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
			switch(confirm)
				if("Yes")
					IPBans:Remove(IP)
					world<<"<b><font size=1><font color = red>GM Info: [IP] has been unbanned by [usr].(IP)"
				if("No")
					return
mob/GM6
	verb
	 Login_Access_Toggle()
	 	set category = "GM"
	 	if(usr.lock)
    return
	 	if(private == 1)
	 	 world << "<b><font color = red>GM Info: The world is public now!"
	 	 private=0
	 	else
	 	 world << "<b><font color = red>GM Info: The world is private now!"
	 	 private=1
	 Make_Lieutenant(mob/M in world)
	  set category = "GM"
	  if(usr.lock)
    return
   if(M.race == "Shinigami")
    world << "<b><font color = aqua>Upgrade Info: [M] is now a lieutenant!"
    M.status = "Lieutenant"
		Remove_Lieutenant(mob/M in world)
		 set category = "GM"
	  if(usr.lock)
    return
   world << "<b><font color = aqua>Upgrade Info: [M] is not a lieutenant anymore!"
   M.status = "Lieutenant"
mob/Owner
	verb
		Owner_House()
			set category = "GM"
			usr.loc = locate(45,70,1)
			usr.safe = 0
		Tele_Togle()
			set category = "GM"
			if(usr.tele==0)
				usr.tele = 1
				usr<<"<font color=silver size=4>You now cant be teleported to"
			else
				usr.tele = 0
				usr<<"<font color=silver size=4>You can now be teleported to"

	 Fake_Talk(txt as text)
			set category = "GM"
			world << "<b>[txt]"
  Make_GM(mob/M in world)
   set category = "GM"
	 	if(usr.lock)
    return
   switch(input("What GM level do you wish to give them?", text) in list ("1","2","3","4","5","6","Cancel",))
    if("1")
     M.verbs += typesof(/mob/GM1/verb)
     M.GM = 1
    if("2")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.GM = 2
    if("3")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.verbs += typesof(/mob/GM3/verb)
     M.GM = 3
    if("4")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.verbs += typesof(/mob/GM3/verb)
     M.verbs += typesof(/mob/GM4/verb)
     M.GM = 4
    if("5")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.verbs += typesof(/mob/GM3/verb)
     M.verbs += typesof(/mob/GM4/verb)
     M.verbs += typesof(/mob/GM5/verb)
    if("6")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.verbs += typesof(/mob/GM3/verb)
     M.verbs += typesof(/mob/GM4/verb)
     M.verbs += typesof(/mob/GM5/verb)
     M.verbs += typesof(/mob/GM6/verb)
    if("Cancel")
     return
   world << "<b>[M] has been given level [M.GM] GM powers by [usr]!"
  Remove_GM(mob/M in world)
   set category = "GM"
	 	if(usr.lock)
    return
   if(M.GM >= 5)
    world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to remove level [M.GM] GM [M]'s GM power!"
    return
   world << "<b>[M] has his GM powers taken away by [usr]!"
   M.verbs -= typesof(/mob/GM1/verb)
   M.verbs -= typesof(/mob/GM2/verb)
   M.verbs -= typesof(/mob/GM3/verb)
   M.verbs -= typesof(/mob/GM4/verb)
   M.GM = 0
	 Make_Captain(mob/M in world)
	  set category = "GM"
	  if(usr.lock)
    return
   if(M.race == "Shinigami")
    world << "<b><font color = aqua>Upgrade Info: [M] is now a captain!"
    M.status = "Captain"
    var/obj/captain/C = new/obj/captain
		  C.loc = M
		Remove_Captain(mob/M in world)
		 set category = "GM"
	  if(usr.lock)
    return
   world << "<b><font color = aqua>Upgrade Info: [M] is not a captain anymore!"
   M.status = "Member"
   for(var/obj/captain/K in M)
    del K
	 Edit(var/O as obj|mob|turf in view(src))
   set name = "Edit"
	 	set category = "GM"
	 	var/variable = input("Which var?","Var") in O:vars + list("Cancel")
	 	if(variable == "Cancel")
	 		return
	 	var/default
	 	var/typeof = O:vars[variable]
	 	if(isnull(typeof))
	 		default = "Text"
	 	else if(isnum(typeof))
	 		default = "Num"
	 	else if(istext(typeof))
	 		default = "Text"
	 	else if(isloc(typeof))
	 		default = "Reference"
	 	else if(isicon(typeof))
	 		typeof = "\icon[typeof]"
	 		default = "Icon"
	 	else if(istype(typeof,/atom) || istype(typeof,/datum))
	 		default = "Type"
	 	else if(istype(typeof,/list))
	 		default = "List"
	 	else if(istype(typeof,/client))
	 		default = "Cancel"
	 	else
	 		default = "File"
	 	var/class = input("What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
	 	switch(class)
	 		if("Cancel")
	 			return
	 		if("Restore to default")
	 			O:vars[variable] = initial(O:vars[variable])
	 			text2file("[time2text(world.realtime)]: [O] was restored to default by [usr]<BR>","GMlog.html")
	 		if("Text")
	 			O:vars[variable] = input("Enter new text:","Text",O:vars[variable]) as text
	 			text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with text by [usr]<BR>","GMlog.html")
	 		if("Num")
	 			O:vars[variable] = input("Enter new number:","Num",O:vars[variable]) as num
	 			text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with numbers by [usr]<BR>","GMlog.html")
	 		if("Type")
	 			O:vars[variable] = input("Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
	 		if("Reference")
	 			O:vars[variable] = input("Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
	 		if("File")
	 			O:vars[variable] = input("Pick file:","File",O:vars[variable]) as file
	 		if("Icon")
	 			O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) as icon
	 		if("List")
	 			input("This is what's in [variable]") in O:vars[variable] + list("Close")
	 		if("Null")
	 			if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
	 				O:vars[variable] = null


mob
 verb
  Fair_Stats(mob/M in world)
   set category = "GM"
   switch(input("Are you sure you want to give [M] fair stats?") in list("Yes","No"))
    if("Yes")
     M << "<b>You have been boosted to a fair stat."
     if(M.level < 750000000000000000)
      M.level = 150
     if(M.mhealth < 163000)
      M.mhealth = 163000
      M.health = 163000
     if(M.mrei < 76000)
      M.mrei = 76000
      M.rei = 76000
     if(M.mattack < 17500)
      M.mattack = 17500
      M.attack = 17500
     if(M.mdefence < 17500)
      M.mdefence = 17500
      M.defence = 17500
     if(M.reiatsu < 17500)
      M.reiatsu = 17500
     M.shikaidrain = 0
     M.bankaidrain = 0
     M.flashuse = 6000
     M.skill()
mob
 verb
  Fair_Boost(mob/M in world)
   set category = "GM"
   switch(input("Are you sure you want to secretly boost [M]'s stats?") in list("Yes","No"))
    if("Yes")
     M << "<b>You have been boosted a fair amount of stats."
     if(M.level < 750000000000000000)
      M.level += 150
     if(M.mhealth < 100000000000)
      M.mhealth += 163000
      M.health += 163000
     if(M.mrei < 100000000000)
      M.mrei += 76000
      M.rei += 76000
     if(M.mattack < 100000000000)
      M.mattack += 17500
      M.attack += 17500
     if(M.mdefence < 100000000000)
      M.mdefence += 17500
      M.defence += 17500
     if(M.reiatsu < 100000000000)
      M.reiatsu += 17500
     M.shikaidrain = 0
     M.bankaidrain = 0
     M.flashuse = 6000
     M.skill()
  Tick_Lag()
   var/ID=input("Change tick lag into?")as num
	  world<<"<b><font color = aqua>Host Info: [usr] has changed the world ticklag to [ID]!"
	  world.tick_lag = ID




var/list/Bans = list()
var/list/IPBans = list()
var/tmp/list/boots = list()

proc
	BanSave()
		if(length(Bans)||length(IPBans))
			var/savefile/F = ("Bans.sav")
			F["Bans"] << Bans
			F["IPBans"] << IPBans
proc
	BanLoad()
		if(fexists("Bans.sav"))
			var/savefile/load = ("Bans.sav")
			load["Bans"] >> Bans
			load["IPBans"] >> IPBans
client/New()
	..()
	if(Bans.Find(key))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn() del(src)
	if(IPBans.Find(address))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn()
		 src.banned = 1
		 del(src)
client
 var
  tmp/banned = 0
world
	New()
		..()
		BanLoad()
world
	Del()
	 for(var/mob/M in world)
		 del M.client
		..()
		BanSave()
proc/Boottime(T,K)
	set background = 1
	sleep(T)
	boots.Remove(K)

