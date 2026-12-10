extends MeshInstance3D
## Rotates the cube around the Y and X axes.

@export var speed_y: float = 1.0  # radians per second
@export var speed_x: float = 0.5  # radians per second


func _process(delta: float) -> void:
	rotate_y(speed_y * delta)
	rotate_x(speed_x * delta)
