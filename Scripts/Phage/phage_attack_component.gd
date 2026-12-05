class_name PhageAttackComponent extends Area2D

@export var phage_reference: Phage

enum States {
	active,
	dormant
}

signal attach_phage

var current_state: States = States.active

func disable_attack(node: BacteriaInfectableComponent):
	if current_state == States.active:
		attach_phage.emit(node)
		current_state = States.dormant
	
