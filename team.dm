mob
	var
		tmp/teamid
		tmp/team_leader = 0
		tmp/team_member = 0
		tmp/in_team = 0

mob
 verb
  Create_Team()
   set category = "Team Skill"
   if(usr.race != "Human")
				if(usr.in_team)
					usr << "<b>You are already in a team!"
					return
				switch(alert("Are you sure you want to create a team?","","Yes","No"))
					if("Yes")
						goto Create
					if("No")
						return
				Create
					usr.teamid = rand(1,500000)
					usr.team_leader = 1
					usr.in_team = 1
    	usr << "<b><font color = aqua>You have joined [usr]'s team!"
    	usr << "<b><font color = aqua>You have created a team!"
    	usr.overlays += /obj/gl
					usr.Give_Team_Verbs()
			else
			 usr << "<b>Humans cannot create a team."

mob/Team_Leader
	verb
		Team_Invite()
			set category = "Team Skill"
			var/list/Menu = list()
			var/J = 1
			for(var/mob/M in world)
			 if(M.teamid == usr.teamid)
			  J += 1
			if(J >= 5)
			 usr << "<b>You have too much members in your team!"
			 return
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(!M.in_team)
						Menu.Add(M)
			var/mob/M = input("Who do you want to invite to the Team?","") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				switch(alert(M,"Do you want to join [usr]'s Team?","","Yes","No"))
					if("Yes")
						M.teamid = usr.teamid
						M.team_member = 1
						M.in_team = 1
						M.Give_Team_Verbs()
						for(var/mob/X in world)
				   if(X.teamid== usr.teamid)
        X << "<b><font color = aqua>Team Info: [M] has joined the team!"
					if("No")
						usr << "[M] has declined your Team Invite"
						return
		Team_Boot()
			set category = "Team Skill"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.in_team)
						if(M.teamid == usr.teamid)
							Menu.Add(M)
			var/mob/M = input("Who do you want to boot from the team?","") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				switch(alert("Are you sure you want to boot [M] from the team?","","Yes","No"))
					if("Yes")
					 for(var/mob/X in world)
				   if(X.teamid== usr.teamid)
					  	X << "<b><font color = aqua>Team Info: [usr] has booted [X] from the team!"
						M.leaveteam()
						M.team_leader = 0
						M.team_member = 0
						M.in_team = 0
					if("No")
						return
mob/Team_Verbs
	verb
		Team_Say(T as text)
			set category = "Team Skill"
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
				if(X.teamid== usr.teamid)
					X << "<b><font color = aqua><u>(Team Say)[src.name]: [T]"
		Leave_Team()
			set category = "Team Skill"
			switch(alert("Are you sure you want to leave your team?","","Yes","No"))
				if("Yes")
				 for(var/mob/M in world)
					 if(M.teamid == usr.teamid)
			  		M << "<b><font color = aqua>[usr] has left the team!"
					src.leaveteam()
					src.teamid = null
					src.team_leader = 0
					src.team_member = 0
					src.in_team = 0
				if("No")
					return

mob
	proc
		Give_Team_Verbs()
			if(src.team_leader)
				src.verbs += typesof(/mob/Team_Leader/verb)
				src.verbs += typesof(/mob/Team_Verbs/verb)
			if(src.team_member)
				src.verbs += typesof(/mob/Team_Verbs/verb)
	 leaveteam()
			src.verbs -= typesof(/mob/Team_Leader/verb)
			src.verbs -= typesof(/mob/Team_Verbs/verb)