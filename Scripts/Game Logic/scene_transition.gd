extends CanvasLayer

@export var animator: AnimationPlayer



func change_scene(target: String) -> void:
	animator.play("transition")
	await animator.animation_finished
	get_tree().change_scene_to_file(target)
	animator.play_backwards("transition")
