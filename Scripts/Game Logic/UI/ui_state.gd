class_name UI_State extends Node

@export var id: String = "null"

@export var ui: Control

var has_parent: bool = false

var substates: Dictionary[String, UI_State]

var active: bool = false


func _ready():
	
	for child in get_children():
		if child is UI_State:
			substates.set(child.id, child)
	if get_parent() is UI_State:
		has_parent = true

func descend(new_id: String) -> void:
	if not active:
		return
	
	if new_id in substates.keys():
		var new_state: UI_State = substates.get(new_id)
		
		exit()
		new_state.enter()
	else:
		pass
		print("could not find id in children: " + new_id)
		for cool_id in substates.keys():
			print(cool_id)

func ascend() -> void:
	
	
	if not active:
		return
	
	if get_parent() is UI_State and has_parent and active:
		var new_state: UI_State = get_parent()
		
		exit()
		new_state.enter()
	else:
		pass
		#print(id + " parent status: " + str(has_parent))


func enter() -> void:
	ui.visible = true
	active = true
	enter_wrapped()
	# print(id+ " is active:" + str(active))

func exit() -> void:
	ui.visible = false
	active = false
	exit_wrapped()
	# print(id+ " is active:" + str(active))

func enter_wrapped() -> void:
	pass

func exit_wrapped() -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and active:
		# print(id+ " is active:" + str(active))
		
		# call deffered genuinely useful for the first time
		# basically, the first call was activating the parent
		# then since the parent was active, it would also get the input
		# and chain to infinity
		call_deferred("ascend")
