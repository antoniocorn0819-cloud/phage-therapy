extends Phage

@export var phage_attack_component: PhageAttackComponent
@export var sprite: AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	phage_attack_component.attach_phage.connect(attach_phage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func attach_phage(node: BacteriaInfectableComponent):
	var attached_phage = sprite.duplicate()
	attached_phage.transform = transform
	attached_phage.global_position = global_position
	node.add_child(attached_phage)
	queue_free()
