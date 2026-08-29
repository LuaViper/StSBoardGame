class_name MultiplayerManager extends Node2D

#TODO NEXT:
#	client calls send_serialized. 

#TODO: inconsistency in list names across various classes.
#	is it "play_queue" or "queued_plays" ?

var humans = {}
# in addition to the humans Dictionary, we also need an ordered list as GDScript can't access the internal iterator
var humans_id_list = []
var next_human_id_index

# Lists (kept by all clients) of all pending plays sent by all characters.
var human_plays = {}
# Lists (kept by host only) of plays in chronological order.
var human_queues = {}
# (The list of plays about to be executed is stored in PlayManager.)




func reset_queues():
	human_plays={}
	human_queues={}
	for human_id in humans:
		human_plays[human_id]={}
		human_queues[human_id]=[]
	next_human_id_index = 0


func _ready():
	#Placeholder 
	# -- this should be handled elsewhere
	# -- currently happens immediately after program boots up
	var my_id = multiplayer.get_unique_id()
	var human = AbstractHuman.new(my_id)
	
	register_human.rpc(0)
	
	reset_queues()
	
	


@rpc("any_peer","call_local","reliable",Globals.CHANNEL_GAMEPLAY)
func register_human(seat_number):	
	var human_id = multiplayer.get_remote_sender_id()
	#print("Attempting to register player_id ",player_id," to seat number ",seat_number)
	#if(Globals.main):
	#	Globals.main.get_node("%MultiplayerDebugLabel").text=Globals.main.get_node("%MultiplayerDebugLabel").text+str("\n","Attempting to register player_id ",player_id," to seat number ",seat_number)
	#TODO: this is entirely placeholder at the moment
	#	need to associate abstractplayer object with seat number first
	humans_id_list.append(human_id)
	humans[human_id]=Globals.test_human
	human_plays[human_id]={}
	human_queues[human_id]=[]

# Call from AbstractPlay.send_to_host
func send_serialized(player,type,args):
	var play_id = PlayerActionManager.get_play_id_and_increment()
	_send_serialized2.rpc(play_id,player.id,type,args)

# Private func! Call send_serialized instead!
#REMINDER: when calling this function, must use .rpc notation
@rpc("any_peer","call_local","reliable",Globals.CHANNEL_GAMEPLAY)
func _send_serialized2(play_id,player_id,type,args):
	#Globals.main.get_node("%MultiplayerDebugLabel").text=Globals.main.get_node("%MultiplayerDebugLabel").text+str("\n",multiplayer.get_remote_sender_id()," ",type," ",args)
	#print("_send_serialized2: ",multiplayer.get_remote_sender_id()," ",type," ",args)
	var human_id = multiplayer.get_remote_sender_id()
	
	# this is a dictionary, so we're checking whether key exists instead of whether value exists
	if(!humans.has(human_id)):
		#print("But human_id ",human_id," is not registered!")
		#TODO: definitely panic here
		# If possible, throw a "communication error" alert.
		# Not immediately obvious whether this can be exploited by a bad actor.
		return
	
	if(!Globals.dungeon.players.has(player_id)):
		#TODO: likewise, "communication error" alert here.
		# this one definitely can be caused by a bad actor.
		print("But player_id ",player_id," is not registered!")
		return
	#TODO: additionally, even if the player_id is real,
	# we must also check if the player in question actually belongs to the human
	
	
	var human = humans[human_id]
	var player = Globals.dungeon.players[player_id]
	
	# - when sending a play from client to host, include a ID# for the play
	# - all players record the play and ID# for later
	# - host just calls which ID to play
		
	if(!human_plays.has(human_id)):
		human_plays[human_id]=[]
		
	# ALL players note down the submitted play and its GUID for later
	#TODO: maybe suspect foul play if GUID is in wrong order
	var play:AbstractPlayerAction = (AbstractPlayerAction.create_play_from_args(play_id,human,player,type,args))
	human_plays[human_id][play_id] = play
	#print("Created a play: ",play)

	# SERVER additionally adds the play to the ordered queue
	if(multiplayer.is_server()):
		if(!human_queues.has(human_id)):
			human_queues[human_id]=[]
		human_queues[human_id].append(play_id)
	
	


@rpc("authority","call_local","reliable",Globals.CHANNEL_GAMEPLAY)
#REMINDER: when calling this function, must use .rpc notation
func receive_from_host(human_id,play_id):
	print("receive from host: ",human_id," , ",play_id)
	#Globals.main.get_node("%MultiplayerDebugLabel").text=Globals.main.get_node("%MultiplayerDebugLabel").text+str("\n","receive from host: ",human_id," , ",guid)
	#var play = AbstractPlay.create_play_from_args(guid,human,type,args)
	if(!human_plays.has(human_id)):
		#print("But human_id ",human_id," doesn't have a list of plays!")
		#TODO: communication error - invalid player_id received from host
		return
	if(!human_plays[human_id].has(play_id)):
		#print("But human_id ",human_id," doesn't have play_id ",play_id," in its list of plays!")
		#TODO: communication error - invalid play_id received from host
		return
		
	var play = human_plays[human_id][play_id]
	human_plays[human_id].erase(play_id)
	print("this corresponds to play: ",play)
	#Globals.main.get_node("%MultiplayerDebugLabel").text=Globals.main.get_node("%MultiplayerDebugLabel").text+str("\n","this corresponds to play: ",play)
	
	# # #AssertHelper.Assert(false,"AssertHelper test (upon calling receive_from_host)")
	
	Globals.player_action_manager.plays.append(play)



func _process(delta):
	#TODO: verify whether is_server() is exactly equivalent to is_host()
	#		and implement is_host() if it isn't
	
	# If current player queue has a play in it:
	#	Send the play to all clients
	# then cycle through to the next player. (If the next player's queue is empty, keep cycling.)	
	if(multiplayer.is_server()):
		if(!humans_id_list.is_empty()):		
			var current_human_id = humans_id_list[next_human_id_index]
			var queue = human_queues[current_human_id]
			var human = humans[current_human_id]
			if(!queue.is_empty()):								
				var play_id = queue.pop_front()
				receive_from_host.rpc(current_human_id,play_id)
			
			next_human_id_index+=1
			if(next_human_id_index>=humans_id_list.size()):
				next_human_id_index=0
			
