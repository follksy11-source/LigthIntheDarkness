extends Camera3D

@export var player:Node3D
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.z = lerp(position.z, player.position.z, delta * 10)
	position.y = lerp(position.y, player.position.y, delta * 10)
	pass
