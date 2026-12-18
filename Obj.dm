obj
 var
  worn = 0
obj
 gl
  icon = 'guildleader.dmi'
  pixel_y = 32
obj
 sword
		name = "Zanpakuto"
		icon = 'sword.dmi'
		verb
			Wear()
			 if(usr.shikai)
			  if(usr.stype == "Ichigo")
			   return
			 if(!usr.inbankai)
			  if(!usr.inshikai)
	  			if(src.worn)
		  			src.worn = 0
		  			usr.swordon = 0
			  		usr.overlays -= src.icon
			  		usr.overlays -= src.icon
			  		usr.overlays -= src.icon
			  		usr.overlays -= src.icon
				  else
					  src.worn = 1
					  usr.swordon = 1
					  usr.overlays += src.icon
obj
 shini
		name = "Shinigami Suit"
		icon = 'shinigamicloth.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
 captain
		name = "Captain Suit"
		icon = 'captainsuit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
 quincy
		name = "Quincy Suit"
		icon = 'quincysuit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
 cape
		name = "Cape"
		icon = 'clothcape.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 mayurimask
		name = "Mayuri Mask"
		icon = 'mayurimask.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 clothpant
		name = "Pants"
		icon = 'clothpant.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 clothschooluniform
		name = "School Uniform"
		icon = 'clothschooluniform.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 clothuraharahat
		name = "Urahara's Hat"
		icon = 'clothuraharahat.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 clothshirt
		name = "Shirt"
		icon = 'clothshirt.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 arrancarsuit
		name = "Arrancar Suit"
		icon = 'arrancarsuit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon

obj
 flowercloak
		name = "Flower Cloak"
		icon = 'clothflowercloak.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 sunglasses
		name = "Sunglasses"
		icon = 'clothsunglass.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 ninja
		name = "Ninja Suit"
		icon = 'clothninja.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 glasses
		name = "Glasses"
		icon = 'clothglass.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 uraharasuit
		name = "Urahara's Suit"
		icon = 'clothurahara.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 leatherjacket
		name = "Leather Jacket"
		icon = 'clothkariya.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 tousen
		name = "Tousen Goggle"
		icon = 'clothtousen.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"