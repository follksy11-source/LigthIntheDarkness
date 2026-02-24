extends StaticBody3D

enum BaloonType{
	EXPLODE,
	EXPLODEDELAY,
	PROJECTILE
}

@export var ballon_type:BaloonType
@export var damage:float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_3d_body_entered(body: Node3D) -> void:
	match ballon_type:
		BaloonType.EXPLODE:
			if body.has_method("Take_damage"):
				body.Take_damage(damage)
				pass
			pass
		pass
	pass # Replace with function body.
