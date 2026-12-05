class_name PhageAttackComponent extends Area2D

@export var phage_reference: Phage

enum States {
	active,
	dormant
}

signal attach_phage

var current_state: States = States.active

func disable_attack(bacteria: Bacteria):
	if current_state == States.active:
		attach_phage.emit(bacteria)
		current_state = States.dormant
	
