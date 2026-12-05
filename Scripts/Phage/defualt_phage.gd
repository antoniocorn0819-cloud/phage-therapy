extends Phage


var momentum_transfer_percentage: float = 0.15

@export var phage_attack_component: PhageAttackComponent
@export var attached_phage_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	phage_attack_component.attach_phage.connect(attach_phage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func attach_phage(bacteria: Bacteria):
	
	bacteria.linear_velocity += linear_velocity * momentum_transfer_percentage
	
	# Code that handles creating dead attatchment.
	
	var attached_phage: AttachedPhage = attached_phage_scene.instantiate()
	attached_phage.transform = transform
	attached_phage.z_index = -3
	bacteria.add_child(attached_phage)
	# Important
	bacteria.attached_phage = attached_phage
	
	# attached_phage.rotation = (attached_phage.rotation + (attached_phage.global_position - bacteria.global_position - ).angle())/2
	# try and rework rotation
	
	attached_phage.global_position = global_position
	attached_phage.self_modulate = Color.WHITE
	queue_free()
