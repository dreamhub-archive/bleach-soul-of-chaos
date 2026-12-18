mob
	verb
		Sense_Reiatsu()
			set category = "Fighting"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(M.z == usr.z)
					Menu.Add(M)
			var/mob/M = input("Who do you want to search?","") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
			 if(usr.mdefence + usr.mhealth > M.mdefence + usr.mhealth)
     usr << "<b><font color = silver><center>[M] has less vitality than you!"
    else
     usr << "<b><font color = silver><center>[M] has more vitality than you!"
			 if(usr.reiatsu + usr.mrei > M.reiatsu + M.mrei)
     usr << "<b><font color = silver><center>[M] has less spiritual power than you!"
    else
     usr << "<b><font color = silver><center>[M] has more spiritual power than you!"
    if(usr.mattack > M.mattack)
     usr << "<b><font color = silver><center>[M] has less strength than you!"
    else
     usr << "<b><font color = silver><center>[M] has more strength than you!"
    if(usr.x > M.x)
     usr << "<b><font color = silver><center>You sense that he is west of where you are!"
    if(usr.x < M.x)
     usr << "<b><font color = silver><center>You sense that he is east of where you are!"
    if(usr.y < M.y)
     usr << "<b><font color = silver><center>You sense that he is north of where you are!"
    if(usr.y > M.y)
     usr << "<b><font color = silver><center>You sense that he is south of where you are!"

var
	worldC=1
mob/var/OOC=0
mob
	verb
		GM_Help()
		 switch(input("This will send an alert to all GMs, if you use this verb without reason you will be punished. Are you sure you want to use this verb?", text) in list ("Yes","No"))
		  if("Yes")
		   var/msg=input("What do you want to say?","Alert")as text
		   for(var/mob/M in world)
		    if(M.GM)
		     M << "<b><font color = lime>ALERT: [usr] has alerted us and the reason is [msg]!"
mob
	verb
		Say(msg as text)
		 set name = "Say"
		 if(usr)
		  if(usr.muted)
		   alert("You are muted!")
			 	return
			 if(msg == "")
  	  return
			 if(usr.filter_(msg,tags) == TRUE)
			 	usr.html()
			 	return
			 if(usr.filter_(msg,profane) == TRUE)
			 	usr.profane()
			 	return
			 if(length(msg) >= 200)
	   	alert("Your message is too long.")
	   	return
			 else
			 	if(usr.spamcheck == TRUE)
			 		usr << "<b>Please wait before talking again!"
			 		return
			 	else
			 		usr.spamcheck()
			 		view(usr,8) << "<b><font color=silver>[usr]: [msg]"
			 		text2file("[time2text(world.realtime)]:[usr] says, [msg]","log.txt")
mob
 verb
  Who()
   if(usr.who)
    return
  	var/tmp/C = 0
  	var/tmp/G = 0
  	usr.who = 1
  	usr << "<font size=1><b><font color=red><center>----------------------WHO------------------------"
  	for(var/mob/M in world)
  		if(M.client)
  			C += 1
  			if(M.GM)
  				usr << "<font size=1><b><font color=yellow>[M.name]([M.key])-{[M.guild_name]}He is a GM"
  				G += 1
  			else
  			 usr << "<font size=1><b><font color=red>[M.name]([M.key])-{[M.guild_name]}"
  	usr << "<b><font color = red>[C] Players Online!"
  	usr<< "<b><font color = yellow>[G] GMs Online!"
   sleep(150)
   usr.who = 0
mob
 var
  tmp/who = 0
