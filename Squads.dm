mob/Squad_Captain
	verb
		Squad_Invite()
			set category = "Squad"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == "Ryoka")
						if(M.race == "Shinigami")
							Menu.Add(M)
			var/mob/M = input("Who do you want to recruit?","Squad [usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				switch(alert(M,"Do you want to join Squad [usr.squad]?","","Yes","No"))
					if("Yes")
						M.squad = usr.squad
						M.status = "Member"
						M.Give_Squad_Verbs()
      world << "<b><font color = yellow>Squad Info: [M] has joined Squad [usr.squad]!"
					if("No")
						usr << "[M] has rejected!"
						return
		Squad_Boot()
			set category = "Squad"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == usr.squad)
						Menu.Add(M)
			var/mob/M = input("Who do you want to boot from the Squad?","Squad [usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				if(M.status == "Captain")
					alert("You cannot boot the Captain!")
					return
				switch(alert("Are you sure that you want to boot [M] from Squad [usr.squad]?","","Yes","No"))
					if("Yes")
						world << "<b><font color = yellow>Squad Info: [usr] has booted [M] from Squad [usr.squad]!"
						M.leavesquad()
						M.squad = "Ryoka"
						M.status = "Member"
					if("No")
						return
		Squad_Promote()
			set category = "Squad"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == usr.squad)
						Menu.Add(M)
			var/mob/M = input("Who do you want to promote/demote?","[usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
			 switch(input("Do you want to promote or demote [M]?")in list("Promote","Demote","Cancel"))
		 		if("Promote")
		 			if(M.status == "Captain")
		 				usr << "You can't promote the Captain."
		 			else
			 			M.status = "Lieutenant"
			 			M.Give_Squad_Verbs()
		 		if("Demote")
		 			if(M.status == "Captain")
		 				usr << "You can't demote the Captain."
		 			if(M.status == "Member")
		 				usr << "He is already a rank of Member and can't be demoted anymore."
		 			else
		 				M.status = "Member"
		 				M.Give_Squad_Verbs()
				if("Cancel")
					return
		Squad_Announce(T as text)
			set category = "Squad"
			var/list/L
			L = list("font size")
			if(lentext(T) > 400)
				alert("Your message must be less than 400 characters!")
				return
			for(var/X in L)
				if(findtext(T,X))
					alert("You can not change your font size.")
					return
			for(var/mob/X in world)
				if(X.squad == usr.squad)
				 X << "<font size=1><font color = silver><b><center>[usr.status] [usr] would like to announce to the Squad:<center><br>[T]"
mob/Squad_Verbs
	verb
		Squad_Say(T as text)
			set category = "Squad"

			var/list/L
			L = list("font size")

			if(lentext(T) > 300)
				alert("Your message must be less than 300 characters!")
				return
			for(var/X in L)
				if(findtext(T,X))
					alert("You can not change your font size.")
					return
			for(var/mob/X in world)
				if(X.squad == usr.squad)
					X << "<b><font color = yellow>(Squad Say)([src.status])[src.name]: [T]"


		Squad_Who()
			set category = "Squad"
			var/tmp/C = 0
  	usr << "<font size=1><b><font color=yellow><center>-Online Squad Members-"
  	for(var/mob/M in world)
  		if(M.squad == usr.squad)
  			C += 1
  			usr << "<font size=1><b><font color=red>[M.status] [M.name]"
  	usr << "<b><font color = red>[C] Squad Members Online!"
		Squad_Leave()
			set category = "Squad"
			switch(alert("Are you sure about leaving [src.squad]?","","Yes","No"))
				if("Yes")
					src.leavesquad()
					world << "<b><font color = yellow>Squad Info: [usr] has left Squad [usr.squad]!"
					src.squad = "Ryoka"
					src.status = "Member"
				if("No")
					return

mob
	proc
		Give_Squad_Verbs()
			if(src.status == "Captain")
				src.verbs += typesof(/mob/Squad_Captain/verb)
				src.verbs += typesof(/mob/Squad_Verbs/verb)
			if(src.status == "Lieutenant")
				src.verbs += /mob/Squad_Captain/verb/Squad_Boot
				src.verbs += /mob/Squad_Captain/verb/Squad_Announce
				src.verbs += typesof(/mob/Squad_Verbs/verb)
			if(src.status == "Member")
				src.verbs += typesof(/mob/Squad_Verbs/verb)
				src.verbs -= typesof(/mob/Squad_Captain/verb)
	 leavesquad()
			src.verbs -= typesof(/mob/Squad_Captain/verb)
			src.verbs -= typesof(/mob/Squad_Verbs/verb)

// E	S	P	A	D	A
/*var
	list/
		EspadaMembers = list()

mob/Espada_Leader
	verb
		Espada_Invite()
			set category = "Espada"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == "")
						if(M.race == "Arrancar")
							Menu.Add(M)
			var/mob/M = input("Who do you want to recruit?","[usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				switch(alert(M,"Do you want to join the [usr.squad]?","","Yes","No"))
					if("Yes")
						EspadaMembers += 1
						M.squad = usr.squad
						M.status = "Member"
						M.Give_Espada_Verbs()
      world << "<b><font color = yellow>Espada Info: [M] has joined the [usr.squad]!"
					if("No")
						usr << "[M] has rejected!"
						return
		Espada_Boot()
			set category = "Espada"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == usr.squad)
						Menu.Add(M)
			var/mob/M = input("Who do you want to boot from the Espada?","[usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				if(M.status == "Leader")
					alert("You cannot boot the Leader!")
					return
				switch(alert("Are you sure that you want to boot [M] from the [usr.squad]?","","Yes","No"))
					if("Yes")
						world << "<b><font color = yellow>Espada Info: [usr] has booted [M] from the [usr.squad]!"
						M.leaveespada()
						M.squad = ""
						M.status = ""
					if("No")
						return
		Espada_Announce(T as text)
			set category = "Espada"
			var/list/L
			L = list("font size")
			if(lentext(T) > 400)
				alert("Your message must be less than 400 characters!")
				return
			for(var/X in L)
				if(findtext(T,X))
					alert("You can not change your font size.")
					return
			for(var/mob/X in world)
				if(X.squad == usr.squad)
				 X << "<font size=1><font color = silver><b><center>[usr.status] [usr] would like to announce to the Espada:<center><br>[T]"
mob/Espada_Verbs
	verb
		Espada_Say(T as text)
			set category = "Espada"

			var/list/L
			L = list("font size")

			if(lentext(T) > 300)
				alert("Your message must be less than 300 characters!")
				return
			for(var/X in L)
				if(findtext(T,X))
					alert("You can not change your font size.")
					return
			for(var/mob/X in world)
				if(X.squad == usr.squad)
					X << "<b><font color = yellow>(Espada Say)([src.status])[src.name]: [T]"


		Espada_Who()
			set category = "Espada"
			var/tmp/C = 0
  	usr << "<font size=1><b><font color=yellow><center>-Online Espada Members-"
  	for(var/mob/M in world)
  		if(M.squad == usr.squad)
  			C += 1
  			usr << "<font size=1><b><font color=red>[M.status] [M.name]"
  	usr << "<b><font color = red>[C] Espada Members Online!"
		Espada_Leave()
			set category = "Espada"
			switch(alert("Are you sure about leaving the [src.squad]?","","Yes","No"))
				if("Yes")
					src.leaveespada()
					world << "<b><font color = yellow>Espada Info: [usr] has left the [usr.squad]!"
					src.squad = ""
					src.status = ""
				if("No")
					return

mob
	proc
		Give_Espada_Verbs()
			if(src.status == "Leader")
				src.verbs += typesof(/mob/Espada_Leader/verb)
				src.verbs += typesof(/mob/Espada_Verbs/verb)
			if(src.status == "Member")
				src.verbs += typesof(/mob/Espada_Verbs/verb)
				src.verbs -= typesof(/mob/Espada_Leader/verb)
	 leaveespada()
			src.verbs -= typesof(/mob/Espada_Leader/verb)
			src.verbs -= typesof(/mob/Espada_Verbs/verb)*/