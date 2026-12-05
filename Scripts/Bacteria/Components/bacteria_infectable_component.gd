class_name BacteriaInfectableComponent extends Area2D

@export var phage: PackedScene

signal launch_phage


enum States {
	uninfected,
	infected,
	dormant
}

var current_state: States = States.uninfected



func _ready() -> void:
	area_entered.connect(on_infectable_area_entered)


func on_infectable_area_entered(area: Area2D) -> void:
	if area is PhageAttackComponent and current_state == States.uninfected:
		var attacking_phage: PhageAttackComponent = area
		if attacking_phage.current_state == attacking_phage.States.active:
			attacking_phage.disable_attack(self)
			current_state = States.infected


func _physics_process(delta: float) -> void:
	
	match current_state:
		States.infected:
			if Input.is_action_just_pressed("ui_accept"):
				launch_phage.emit()
				current_state = States.dormant
