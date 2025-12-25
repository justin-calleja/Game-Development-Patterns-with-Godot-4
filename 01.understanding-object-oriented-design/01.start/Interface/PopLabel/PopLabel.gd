extends Node2D

@onready var animation_player := $AnimationPlayer
@onready var label := $PivotMarker2D/Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func pop(text: String, pop_position: Vector2) -> void:
	global_position = pop_position
	label.text = text
	animation_player.play("pop")
