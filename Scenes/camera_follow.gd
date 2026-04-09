extends Camera3D

@export var target: NodePath
@export var offset: Vector3 = Vector3(0, 8 ,6)
@export var follow_speed: float = 8.0

var _target_node: Node3D
var _current_size: float


func _ready():
	_target_node = get_node_or_null(target)


func _process(delta: float) -> void:
	if _target_node == null:
		return
	
	var desired_pos = _target_node.global_position + offset
	global_position = global_position.lerp(desired_pos, follow_speed * delta)
