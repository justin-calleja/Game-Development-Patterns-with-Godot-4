extends RigidBody2D
@export var pop_label_scene = preload("res://Interface/PopLabel/PopLabel.tscn")
@export var score = 175


func _on_interactive_area_2d_interaction_available() -> void:
	var pop_label = pop_label_scene.instantiate()
	var pop_labels = find_parent("Level").find_child("PopLabels")
	# pop_labels.add_child(pop_label)
	# pop_label.pop(str(score), global_position)
	pop_labels.call_deferred("add_child", pop_label)
	pop_label.call_deferred("pop", str(score), global_position)
	queue_free()
