mob
	Move()
		if(src.frozen||src.moving||src.npc)
			return
		if(src.client)
			if(src.inshikai||src.inbankai)
				if(src.stype == "Rukia")
					var/K = new/obj/rukiadust(src.loc)
					K:dir = src.dir
			if(src.bankai == 1)
				if(src.stype == "Fire")
					if(src.inshikai == 1)
						var/F = new/obj/bountofiretrail(src.loc)
						F:dir = src.dir
		src.moving = 1
		if(usr.race == "Inoue")
 		for(var/obj/inoueshield/S in world)
		 	if(S.owner == src)
		 	 S.density = 0
		..()
		if(usr.race == "Inoue")
	 	for(var/obj/inoueshield/S in world)
	 		if(S.owner == src)
	  		S.loc=locate(src.x,src.y,src.z)
	   	S.density = 0
	   	step(S,src.dir)
	   	S.density = 1
		sleep(src.rundelay)
		src.moving = 0

obj
	inouezip
		icon = 'inoueslash.dmi'
		icon_state = ""
		density = 1
		layer = 100
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = (O:reiatsu * 2) + O:mhealth - O:health
				if(damage < 1)
				 damage = 1
				M.health -= damage
				src.loc = M.loc
				view(O,8) << "<b><font color = red>[O] hit [M] with his Koten Zanshun for [damage] damage!"
    if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					src.loc = T.loc
			if(istype(A,/obj/))
			 var/obj/T = A
				src.loc = T.loc
		Move()
		 var/k = new/obj/inoueziptrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 inoueziptrail
  icon = 'inoueslash.dmi'
  icon_state = "trail"
  zer = 1
  New()
   spawn(30)
   del src
obj
	ice
		icon = 'hitsugayashikai.dmi'
		icon_state = ""
		density = 1
		layer = 60
		New()
	  spawn(100)
	  del src
	 Del()
	  for(var/obj/icetrail/X in world)
	   if(X.owner == src)
	    del X
	  ..()
		Move()
		 ..()
		 var/obj/icetrail/K = new /obj/icetrail
		 if(src.dir == NORTH)
		  K.loc = locate(src.x,src.y-1,src.z)
		 if(src.dir == WEST)
		  K.loc = locate(src.x+1,src.y,src.z)
		 if(src.dir == EAST)
		  K.loc = locate(src.x-1,src.y,src.z)
		 if(src.dir == SOUTH)
		  K.loc = locate(src.x,src.y+1,src.z)
		 K.dir = src.dir
		 K.owner = src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = round(O.reiatsu * 2.2 - M.reiatsu / 2)
				if(damage >= 1)
					M.health -= damage
					view(O,8) << "<b><font color = red>[O] hit [M] with his Ice Dragon for [damage] damage!"
				 if(M.enemy)
		 		 O.hollowprotection = 1
					M.overlays += /obj/icicle
					M.overlays += /obj/icicle2
					src.loc = M.loc
					M.frozen = 1
					M.canattack = 0
					M.firing = 1
					M.shatter(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	iceshard
		icon = 'icicle.dmi'
		icon_state = "3"
		density = 1
		New()
	  spawn(100)
	  del src
		Bump()
			del src
obj
 icicle2
  icon = 'icicle.dmi'
		icon_state = "2"
		pixel_y = 32
		layer = 40
obj
 icicle
  icon = 'icicle.dmi'
		icon_state = "1"
		layer = 40
obj
 icicletrail
  icon = 'icicle.dmi'
		icon_state = "1"
		zer = 1
		layer = 40
		New()
		 src.overlays += /obj/icicle2
		 spawn(50)
		 del src
 icetrail
  icon = 'hitsugayashikai.dmi'
  icon_state = "trail"
  layer = 60
  density = 0
obj
 charge
  layer = 54389573958
  icon = 'ceroc1.dmi'
  New()
   spawn(5)
   del src
obj
 ceroc
  icon = 'ceroc.dmi'
  New()
   spawn(5)
   del src
obj
	rukiaban
		density = 1
		New()
	  spawn(100)
	  del src
	 Del()
	  for(var/obj/icicletrail/X in world)
	   if(X.owner == src)
	    del X
	  ..()
		Move()
		 ..()
		 var/obj/icicletrail/K = new /obj/icicletrail
		 if(src.dir == NORTH)
		  K.loc = locate(src.x,src.y-1,src.z)
		 if(src.dir == WEST)
		  K.loc = locate(src.x+1,src.y,src.z)
		 if(src.dir == EAST)
		  K.loc = locate(src.x-1,src.y,src.z)
		 if(src.dir == SOUTH)
		  K.loc = locate(src.x,src.y+1,src.z)
		 K.dir = src.dir
		 K.owner = src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = round(O.reiatsu * 2 - M.reiatsu / 2)
				if(damage >= 1)
					M.health -= damage
					view(O,8) << "<b><font color = red>[O] hit [M] with his Hakuren for [damage] damage!"
				 if(M.enemy)
			 	 O.hollowprotection = 1
					M.overlays += /obj/icicle
					M.overlays += /obj/icicle2
					src.loc = M.loc
					M.frozen = 1
					M.canattack = 0
					M.firing = 1
					M.shatter2(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	yoshisword
		icon = 'bountoyoshisword.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack / 1.35
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Life Shaver for [damage] damage!"
			 if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	hina
		icon = 'hinamoriblast.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.reiatsu / 2 - M.reiatsu / 4
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Reiatsu Blast for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	fireb
		icon = 'bountofireball.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.reiatsu * 1.2 - M.reiatsu / 2
				if(damage < 1)
				 damage = 1
				if(O.bankai)
				 damage = O.reiatsu * 2.5- M.reiatsu / 2
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Fire Ball for [damage] damage!"
			 if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	metalb
		icon = 'bountometalball.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack * 2
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Metal Ball for [damage] damage!"
			 if(M.enemy)
				 O.hollowprotection = 1
			 M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	hina2
		icon = 'hinamoriblast2.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.reiatsu * 1.5 - M.reiatsu / 2
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Reiatsu Power Blast for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
 var
  diealready = 0
obj
	yaiba
		icon = 'getsuga.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack * 2 - M.defence / 1.3
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
		  if(M.enemy)
				 O.hollowprotection = 1
				view(O,8) << "<b><font color = red>[O] hit [M] with his Getsuga Tenshou for [damage] damage!"
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)


obj
	yaiba1
		icon = 'getsuga.dmi'
		icon_state = "1"
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack * 2 - M.defence / 1.3
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Getsuga Tenshou for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	yaiba2
		icon = 'getsuga.dmi'
		icon_state = "2"
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack * 2 - M.defence / 1.3
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Getsuga Tenshou for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	yaiba3
		icon = 'getsuga.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack * 2 - M.defence / 1.3
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
		  if(M.enemy)
				 O.hollowprotection = 1
				view(O,8) << "<b><font color = red>[O] hit [M] with his Wind Licht for [damage] damage!"
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)


obj
	yaiba4
		icon = 'getsuga.dmi'
		icon_state = "1"
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack * 2 - M.defence / 1.3
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Wind Licht for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	yaiba5
		icon = 'getsuga.dmi'
		icon_state = "2"
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack * 2 - M.defence / 1.3
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Wind Licht for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

mob
	shuriken
	 name = "Blades"
		icon = 'jirouboushikai.dmi'
		icon_state = ""
		density = 1
		rundelay = 0
		ispedal = 1
		layer = 30
		Move()
		 ..()
		 for(var/mob/M in oview(0))
		  if(istype(M,/mob/shuriken))
		   return
		  if(M == src.owner)
		   return
		  var/mob/D = src.owner
		  var/damage = D.attack / 4.5 - M.defence / 11
		  if(damage <= 0)
		   damage = 1
		  M.health -= damage
		  M.Death(D)
		  if(D.inshikai)
		   D.shimastery(4)
	   if(D.inbankai)
		   D.banmastery(2)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(!M.ispedal)
	 			src.loc = M.loc
			if(istype(A,/obj/))
				var/turf/T = A
				src.loc = T.loc
mob
 Bump(A)
	 if(ismob(A))
		 var/mob/M = A
		 if(M.ispedal)
		 	usr.loc = M.loc

mob
	pedals
	 name = "Pedals"
		icon = 'byakuyashikai.dmi'
		icon_state = ""
		density = 1
		rundelay = 1
		ispedal = 1
		layer = 30
		New()
		 src.random = rand(1,4)
		 if(usr.random == 1)
		  usr.icon_state = ""
		 if(usr.random == 2)
		  usr.icon_state = "2"
		 if(usr.random == 3)
		  usr.icon_state = "3"
		 vare
		  src.rundelay = rand(0,1)
		  spawn(5)
		  goto vare
		Move()
		 ..()
		 for(var/mob/M in oview(0))
		  if(istype(M,/mob/pedals))
		   return
		  if(M == src.owner)
		   return
		  var/mob/D = src.owner
		  var/damage = D.reiatsu / 15 - M.defence / 30
		  if(damage <= 0)
		   damage = 1
		  M.health -= damage
		  M.Death(D)
		  if(D.inshikai&&D.shikaidrain > 0)
		   D.shimastery(3)
	   if(D.inbankai&&D.bankaidrain > 0)
		   D.banmastery(1)
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(!M.ispedal)
	 			src.loc = M.loc
			if(istype(A,/obj/))
				var/turf/T = A
				src.loc = T.loc
mob
 Bump(A)
	 if(ismob(A))
		 var/mob/M = A
		 if(M.ispedal)
		 	usr.loc = M.loc

obj
 scatterbankai
  icon = 'byakuyashikai.dmi'
  icon_state = "bankai"
  New()
   flick("bankai",src)
   spawn(9)
    var/Q = new/mob/pedals(src.loc)
	   Q:owner = src.owner
	   Q:attack = src.attack
	   del src
//CHECK
 scatterbankai2
  icon = 'byakuyashikai.dmi'
  icon_state = "bankai"
  New()
   flick("bankai",src)
   spawn(9)
    var/Q = new/mob/pedals(src.loc)
	   Q:owner = src.owner
	   Q:attack = src.attack
	   var/G = new/mob/pedals(src.loc)
	   G:owner = src.owner
	   G:attack = src.attack
	   del src
obj
 var
  attack
//CHECK
obj
 bpower1
  icon = 'powerstrike2.dmi'
  density = 1
  New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack * 2.5- M.defence / 2
				if(damage < 1)
				 damage = 1
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his La Muerte for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del src.

			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
		 for(var/obj/bpower2/M in world)
		  if(M.owner == src.owner)
		   del M
		 for(var/obj/bpower3/M in world)
		  if(M.owner == src.owner)
		   del M
		 ..()
 bpower2
  icon = 'powerstrike2.dmi'
  icon_state = "1"
 bpower3
  icon = 'powerstrike2.dmi'
  icon_state = "2"
//CHECK
obj
	pinkbyaku
		icon = 'pinkbyaku.dmi'
		icon_state = ""
		density = 1
		layer = 100
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O:reiatsu * 1.2- M.reiatsu / 2
				if(damage < 1)
				 damage = 1
				M.health -= damage
				src.loc = M.loc
				view(O,8) << "<b><font color = red>[O] hit [M] with his Hana Byakurai for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
			 var/obj/T = A
				src.loc = T.loc
		Move()
		 var/k = new/obj/pinkbyakutrail(src.loc)
		 k:dir = src.dir
		 ..()
//CHECK
/* NOT COMPLETE
mob
 chad
  verb
   Rage_of_the_Devil()
    usr.underlays += 'sadoaura.dmi'
    usr.underlays += /obj/caura1
    usr.underlays += /obj/caura2
    usr.underlays += /obj/caura3
    usr.underlays += /obj/caura4
    usr.underlays += /obj/caura5
    usr.underlays += /obj/caura6
    usr.underlays += /obj/caura7
    usr.underlays += /obj/caura8*/
mob
 var
  tmp/devilwait = 0
obj
 caura1
  icon = 'sadoaura.dmi'
  icon_state = "bottom left"
  pixel_x = -32
 caura2
  icon = 'sadoaura.dmi'
  icon_state = "middle"
  pixel_y = 32
 caura3
  icon = 'sadoaura.dmi'
  icon_state = "bottom right"
  pixel_x = 32
 caura4
  icon = 'sadoaura.dmi'
  icon_state = "middle left"
  pixel_x = -32
  pixel_y = 32
 caura5
  icon = 'sadoaura.dmi'
  icon_state = "middle right"
  pixel_x = 32
  pixel_y = 32
 caura6
  icon = 'sadoaura.dmi'
  icon_state = "top left"
  pixel_y = 64
  pixel_x = -32
 caura7
  icon = 'sadoaura.dmi'
  icon_state = "top"
  pixel_y = 64
 caura8
  icon = 'sadoaura.dmi'
  icon_state = "top right"
  pixel_y = 64
  pixel_x = 32
obj
 pinkbyakutrail
  layer = 100
  icon = 'pinkbyaku.dmi'
  icon_state = "trail"
  zer = 1
  New()
   spawn(30)
   del src
obj
 Click()
  for(var/mob/pedals/K in world)
	  if(K.owner == usr)
		 	walk_towards(K,src,0)
		for(var/mob/shuriken/K in world)
	  if(K.owner == usr)
		 	walk_towards(K,src,0)

mob
 Click()
  for(var/mob/pedals/K in world)
	  if(K.owner == usr)
		 	walk_towards(K,src.loc,0)
		for(var/mob/shuriken/K in world)
	  if(K.owner == usr)
		 	walk_towards(K,src.loc,0)
turf
 Click()
  for(var/mob/pedals/K in world)
	  if(K.owner == usr)
		 	walk_towards(K,src,0)
		for(var/mob/shuriken/K in world)
	  if(K.owner == usr)
		 	walk_towards(K,src,0)
		if(usr.inbankai)
		 if(usr.stype == "Renji")
		  walk_towards(usr,src)
  if(usr.flashstep)
   if(usr.rundelay > 2)
    return
   if(usr.controlbug)
    return
   if(usr.ikkakubankai)
    return
	  if(!usr.firing)
	   if(usr.ninja)
		 	 var/obj/afterImage = new /obj()
		 	 afterImage.layer = MOB_LAYER + 5
	  	 afterImage.icon=usr.icon
  			afterImage.icon_state=usr.icon_state
  			afterImage.overlays=usr.overlays
 				afterImage.underlays = usr.underlays
		  	afterImage.dir=usr.dir
		  	afterImage.loc = usr.loc
		  	afterImage.zer = 1
		  	spawn(50)	del(afterImage)
     var/delay = 60
     usr.firing = 1
 	   step_towards(usr,src)
     usr.moving = 0
     step_towards(usr,src)
     usr.moving = 0
     step_towards(usr,src)
 	   usr.moving = 0
 	   step_towards(usr,src)
     usr.moving = 0
     step_towards(usr,src)
     delay -= 10
     delay -= 10
     delay = 0
	 	  usr.flashuse += 1
	 	  if(usr.flashuse == 100)
	 	   usr << "<b>Your flash step ability increased!"
	    if(usr.flashuse == 200)
		    usr << "<b>Your flash step ability increased!"
 	   if(usr.flashuse == 300)
 	    world << "<b><font color = lime>Ability Info: [usr] has mastered his flash step!"
 	   sleep(delay)
 	   if(usr)
 	    usr.firing = 0
 	   return
	   if(usr.race == "Shinigami"||usr.race == "Vaizard"||usr.race == "Bounto")
	    if(usr.stype == "Ichigo"&&usr.inbankai)
		  	 var/obj/afterImage = new /obj()
		  	 afterImage.layer = MOB_LAYER + 5
		  	 afterImage.icon=usr.icon
	  			afterImage.icon_state=usr.icon_state
	  			afterImage.overlays=usr.overlays
  				afterImage.underlays = usr.underlays
			  	afterImage.dir=usr.dir
			  	afterImage.loc = usr.loc
			  	afterImage.zer = 1
			  	spawn(10)	del(afterImage)
	     var/delay = 60
	     usr.firing = 1
	 	   step_towards(usr,src)
	     usr.moving = 0
	     step_towards(usr,src)
	     usr.moving = 0
	     step_towards(usr,src)
	 	   usr.moving = 0
	 	   step_towards(usr,src)
	     usr.moving = 0
	     step_towards(usr,src)
	     delay -= 10
	     delay -= 10
	 	   if(usr.flashuse >= 100)
	 	    step_towards(usr,src)
	 	    usr.moving = 0
	 	    new/obj/afterimage(usr.loc)
	 	    delay -= 10
	 	   if(usr.flashuse >= 200)
	 	    step_towards(usr,src)
	 	    usr.moving = 0
	 	    delay -= 10
	 	    new/obj/afterimage(usr.loc)
	 	   if(usr.flashuse >= 300)
	 	    step_towards(usr,src)
	 	    usr.moving = 0
	 	    delay -= 10
	 	    step_towards(usr,src)
	 	    usr.moving = 0
	 	    new/obj/afterimage(usr.loc)
	      delay -= 3
	 	   usr.flashuse += 1
	 	   if(usr.flashuse == 100)
	 	    usr << "<b>Your flash step ability increased!"
	 	   if(usr.flashuse == 200)
	 	    usr << "<b>Your flash step ability increased!"
	 	   if(usr.flashuse == 300)
	 	    world << "<b><font color = lime>Ability Info: [usr] has mastered his flash step!"
	 	   sleep(delay)
	 	   if(usr)
	 	    usr.firing = 0
	    else
	     var/base = new/obj/afterimage1(usr.loc)
	     base:dir = usr.dir
	     var/delay = 60
	     usr.firing = 1
	 	   step_towards(usr,src)
	     new/obj/afterimage(usr.loc)
	     usr.moving = 0
	     step_towards(usr,src)
	     usr.moving = 0
	     step_towards(usr,src)
	 	   usr.moving = 0
	 	   step_towards(usr,src)
	 	   new/obj/afterimage(usr.loc)
	     usr.moving = 0
	     step_towards(usr,src)
	     delay -= 10
	     delay -= 10
	 	   if(usr.flashuse >= 100)
	 	    step_towards(usr,src)
	 	    usr.moving = 0
	 	    delay -= 10
	 	   if(usr.flashuse >= 200)
	 	    step_towards(usr,src)
	 	    var/ak =new/obj/afterimage(usr.loc)
	 	    ak:dir = usr.dir
	 	    usr.moving = 0
	 	    delay -= 10
	 	   if(usr.flashuse >= 300)
	 	    step_towards(usr,src)
	 	    usr.moving = 0
	 	    delay -= 10
	 	   if(usr.key == "Berlin2222")
	 	    delay -= 40
	 	   usr.flashuse += 1
	 	   if(usr.flashuse == 100)
	 	    usr << "<b>Your flash step ability increased!"
	 	   if(usr.flashuse == 200)
	 	    usr << "<b>Your flash step ability increased!"
	 	   if(usr.flashuse == 300)
	 	    world << "<b><font color = lime>Ability Info: [usr] has mastered his flash step!"
	 	   sleep(delay)
	 	   if(usr)
	 	    usr.firing = 0
	 	 if(usr.race == "Quincy"||usr.race == "Inoue")
	 	  var/base = new/obj/afterimage2(usr.loc)
	    base:dir = usr.dir
	 	  var/odir = usr.dir
	 	  var/delay = 60
	    usr.firing = 1
	 	  step_towards(usr,src)
	    var/k = new/obj/afterimage2(usr.loc)
	    k:dir = usr.dir
	    usr.moving = 0
	    step_towards(usr,src)
	    delay -= 10
	    delay -= 10
	 	  if(usr.flashuse >= 100)
	 	   step_towards(usr,src)
	 	   usr.moving = 0
	 	   delay -= 10
	 	  if(usr.flashuse >= 200)
	 	   step_towards(usr,src)
	 	   var/ak =new/obj/afterimage2(usr.loc)
	 	   ak:dir = usr.dir
	 	   usr.moving = 0
	 	   delay -= 10
	 	  if(usr.flashuse >= 300)
	 	   step_towards(usr,src)
	 	   usr.moving = 0
	 	   delay -= 10
	 	  if(usr.inshikai)
	 	   if(usr.stype == "Arrancar")
	 	    step_towards(usr,src)
	 	    usr.moving = 0
	 	    delay -= 5
	 	  if(usr.key == "Berlin2222")
	 	   delay -= 40
	 	  usr.flashuse += 1
	 	  usr.dir = odir
	 	  if(usr.flashuse == 100)
	 	   usr << "<b>Your flash step ability increased!"
	 	  if(usr.flashuse == 200)
	 	   usr << "<b>Your flash step ability increased!"
	 	  if(usr.flashuse == 300)
	 	   world << "<b><font color = lime>Ability Info: [usr] has mastered his flash step!"
	 	  sleep(delay)
	 	  if(usr)
	 	   usr.firing = 0
	 	 if(usr.race == "Arrancar"||usr.race == "Sado")
	 	  new/obj/afterimage(usr.loc)
	 	  for(var/mob/M in oview(2))
	 	   step_away(M,usr,5)
	 	  var/delay = 60
	    usr.firing = 1
	 	  step_towards(usr,src)
	    usr.moving = 0
	    step_towards(usr,src)
	    delay -= 10
	    delay -= 10
	 	  if(usr.flashuse >= 100)
	 	   step_towards(usr,src)
	 	   usr.moving = 0
	 	   delay -= 10
	 	  if(usr.flashuse >= 200)
	 	   step_towards(usr,src)
	 	   usr.moving = 0
	 	   delay -= 10
	 	  if(usr.flashuse >= 300)
	 	   step_towards(usr,src)
	 	   usr.moving = 0
	 	   delay -= 10
	 	  if(usr.key == "Berlin2222")
	 	   delay -= 40
	 	  usr.flashuse += 1
	 	  if(usr.flashuse == 100)
	 	   usr << "<b>Your flash step ability increased!"
	 	  if(usr.flashuse == 200)
	 	   usr << "<b>Your flash step ability increased!"
	 	  if(usr.flashuse == 300)
	 	   world << "<b><font color = lime>Ability Info: [usr] has mastered his flash step!"
	 	  sleep(delay)
	 	  if(usr)
	 	   usr.firing = 0
obj
	cero
		icon = 'cero.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				if(O.enemy&&M.enemy)
				 src.loc = M.loc
				 return
				var/damage = O.reiatsu * 2 - M.reiatsu / 2
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
	   if(M.enemy)
				 O.hollowprotection = 1
				view(O,8) << "<b><font color = red>[O] hit [M] with his Cero for [damage] damage!"
				if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del src
			if(istype(A,/obj/))
				del src
		Move()
		 var/K = new/obj/cerotrail(src.loc)
		 K:dir = src.dir
		 ..()
obj
	raikouhou
		icon = 'raikouhou.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.reiatsu * 4- M.reiatsu * 2
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Raikouhou for [damage] damage!"
				if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/K = new/obj/raikouhout(src.loc)
		 K:dir = src.dir
		 ..()
obj
	ccero
		icon = 'cero2.dmi'
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.reiatsu * 2- M.reiatsu / 2
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Cero for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del src
			if(istype(A,/obj/))
				del src
		Move()
		 var/O = new/obj/ccerotrail(src.loc)
		 O:icon_state = "[src.icon_state]trail"
		 O:dir = src.dir
		 ..()
obj
	shakkahou
		icon = 'shakkahou.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.reiatsu * 2- M.reiatsu / 2
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Shakkahou for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
	soukatsui
		icon = 'soukatsui.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.reiatsu * 3- M.reiatsu
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Soukatsui for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

obj
	shuriken
		icon = 'shuriken.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack / 1.5
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Shuriken for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)

 ccerotrail
  icon = 'cero2.dmi'
  layer = 23
  zer = 1
  New()
   spawn(20)
   del src
 cerotrail
  icon = 'cero.dmi'
  icon_state = "trail"
  zer = 1
  layer = 23
  New()
   spawn(20)
   del src
 raikouhout
  icon = 'raikouhou.dmi'
  icon_state = "trail"
  zer = 1
  layer = 23
  New()
   spawn(20)
   del src
obj
	arrow
		icon = 'quincyarrow.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = round(src.attack / 1.25 - M.reiatsu / 2.5)
				if(damage < 1)
				 damage = 1
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his arrow for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				src.loc = M.loc
				M.Death(O)
				spawn(3)
				 if(!M.npc)
				  if(src)
				   var/dirold = M.dir
				   step(M,src.dir)
				   M.dir = dirold
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 new/obj/arrowtrail(src.loc)
		 ..()
obj
 arrowtrail
  icon = 'quincyarrow.dmi'
  icon_state = "trail"
  zer = 1
  New()
   spawn(rand(0,10))
   del src
obj
	seele
		icon = 'silverseeleshoot.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = round((O.reiatsu * 6) / 1.25 - M.reiatsu / 2.5)
				if(damage < 1)
				 damage = 1
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Seele Schneider for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				src.loc = M.loc
				M.Death(O)
				spawn(3)
				 if(!M.npc)
				  if(src)
				   var/dirold = M.dir
				   step(M,src.dir)
				   M.dir = dirold
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/K = new/obj/seeletrail(src.loc)
		 K:dir = src.dir
		 ..()
obj
 seeletrail
  icon = 'silverseeleshoot.dmi'
  icon_state = "trail"
  zer = 1
  New()
   spawn(15)
   del src
obj
	haizen
		icon = 'silverslash.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = round(O.attack / 1.25 - M.reiatsu / 2.5)
				if(damage < 1)
				 damage = 1
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Haizen for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				src.loc = M.loc
				M.Death(O)
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 new/obj/haizentrail(src.loc)
		 ..()
obj
 haizentrail
  icon = 'silverslash.dmi'
  icon_state = "trail"
  zer = 1
  New()
   spawn(rand(0,10))
   del src
obj
	volcore
		icon = 'silvervolcore.dmi'
		icon_state = ""
		density = 1
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				view(O,8) << "<b><font color = red>[O] hit [M] with his Volcore!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.frozen = 1
				src.loc = locate(0,0,0)
				M.moving = 0
				step(M,src.dir)
				sleep(1)
				M.moving = 0
				step(M,src.dir)
				sleep(1)
				M.moving = 0
				step(M,src.dir)
				sleep(35)
				M.frozen = 0
				del src
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 new/obj/volcoretrail(src.loc)
		 ..()
obj
 volcoretrail
  icon = 'silvervolcore.dmi'
  icon_state = "trail"
  zer = 1
  New()
   spawn(rand(0,10))
   del src
obj
	byaku
		icon = 'byakurai.dmi'
		icon_state = ""
		density = 1
		layer = 100
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O:reiatsu- M.reiatsu / 2
				if(damage < 1)
				 damage = 1
				M.health -= damage
				src.loc = M.loc
				view(O,8) << "<b><font color = red>[O] hit [M] with his Byakurai for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/byakutrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 byakutrail
  layer = 100
  icon = 'byakurai.dmi'
  icon_state = "trail"
  New()
   spawn(30)
   del src
obj
	crack
		icon = 'crack.dmi'
		icon_state = ""
		density = 1
		layer = 100
		New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O:reiatsu- M.reiatsu / 2
				if(damage < 1)
				 damage = 1
				M.health -= damage
				src.loc = M.loc
				view(O,8) << "<b><font color = red>[O] hit [M] with his Slash for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 var/k = new/obj/cracktrail(src.loc)
		 k:dir = src.dir
		 ..()
obj
 cracktrail
  layer = 100
  icon = 'crack.dmi'
  New()
   spawn(30)
   del src
obj
	shinsou
		icon = 'ichimarushikai.dmi'
		icon_state = ""
		density = 1
		layer = 100
		Move()
		 ..()
		 var/J = 1
		 for(var/mob/M in oview(src,6))
		  if(src.Gowner == M)
		   J = 0
		 if(J == 1)
	 	 if(src)
		   del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O:attack * 1.5- M.defence / 2
				if(damage < 1)
				 damage = 1
				if(O.bankai)
				 damage = O:attack * 2- M.defence / 2
				M.health -= damage
				src.loc = M.loc
				view(O,8) << "<b><font color = red>[O] hit [M] with his [O.swordname] for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Move()
		 ..()
		 var/k = new/obj/shinsotrail(src.loc)
		 k:dir = src.dir
		 k:owner = src
		Del()
		 for(var/obj/K in world)
		  if(K.owner == src)
		   del K
		 for(var/mob/M in world)
		  if(src.Gowner == M)
		   M.frozen = 0
		   M.canattack = 1
		   M.icon_state = ""
		 ..()
obj
 shinsotrail
  layer = 100
  icon = 'ichimarushikai.dmi'
  icon_state = "trail"
obj
 renji1
  icon = 'renjishikaimove.dmi'
  icon_state = "1"
obj
 renji2
  icon = 'renjishikaimove.dmi'
  icon_state = "2"
obj
 ikkakus1
  icon = 'ikkakushikaimove.dmi'
  icon_state = "1"
obj
 mayuripoison
  icon = 'mayuribankaimove.dmi'
obj
 ikkakus2
  icon = 'ikkakushikaimove.dmi'
  icon_state = "2"
obj
 hit1
  icon = 'hitsugayabankaimove.dmi'
  icon_state = "1"
obj
 hit2
  icon = 'hitsugayabankaimove.dmi'
  icon_state = "2"
obj
 reflection
  icon = 'sadoreflect.dmi'
  density = 1
  New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = src.attack / 2
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
			 view(O,8) << "<b><font color = red>[O] hit [M] with his Reflect for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
obj
 power1
  icon = 'powerstrike.dmi'
  density = 1
  New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				var/damage = O.attack * 1.5- M.defence / 2
				if(damage < 1)
				 damage = 1
				if(M.chadref)
				 var/K = new/obj/reflection(M.loc)
				 K:attack = damage
				 K:dir = M.dir
				 K:Gowner = M
				 walk(K,M.dir)
				 del src
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his Power Strike for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
		Del()
		 for(var/obj/power2/M in world)
		  if(M.owner == src.owner)
		   del M
		 for(var/obj/power3/M in world)
		  if(M.owner == src.owner)
		   del M
		 ..()

obj
 directo
  icon = 'eldirecto.dmi'
  density = 1
  New()
	  spawn(100)
	  del src
		Bump(A)
			if(ismob(A))
				var/mob/M = A
				if(M == src.Gowner)
				 del src
				 return
				if(M.ispedal)
		 	 del src
		 	 return
				var/mob/O = src.Gowner
				O.loc = M.loc
				src.loc = locate(0,0,0)
				M.underlays += 'eldirecto.dmi'
				view(O,8) << "<b>[O]: El Directo!"
		  if(M.enemy)
				 O.hollowprotection = 1
				step(M,src.dir)
				step(O,src.dir)
				sleep(1)
				M.moving = 0
				O.moving = 0
				step(M,src.dir)
				sleep(1)
				M.moving = 0
				step(M,src.dir)
				sleep(1)
				M.moving = 0
				O.moving = 0
				step(M,src.dir)
				sleep(1)
				M.moving = 0
				step(M,src.dir)
				M.underlays -= 'eldirecto.dmi'
				var/damage = O.attack * 3.2- M.defence / 2
				if(damage < 1)
				 damage = 1
				M.health -= damage
				view(O,8) << "<b><font color = red>[O] hit [M] with his El Directo for [damage] damage!"
		  if(M.enemy)
				 O.hollowprotection = 1
				M.Death(O)
				del(src)
			if(istype(A,/turf/))
				var/turf/T = A
				if(T.density)
					del(src)
			if(istype(A,/obj/))
				del(src)
 power2
  icon = 'powerstrike.dmi'
  icon_state = "1"
 power3
  icon = 'powerstrike.dmi'
  icon_state = "2"