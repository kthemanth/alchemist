extends Node3D

@export var depth_sorted_nodes: Array[Node3D] = []

func _process(_delta: float) -> void:
	_sort_depth()

func _sort_depth() -> void:
	for node in depth_sorted_nodes:
		if node is Sprite3D or node is AnimatedSprite3D:
			node.sorting_offset = node.global_position.z * 100.0
			continue
		for child in node.get_children():
			if child is Sprite3D or child is AnimatedSprite3D:
				child.sorting_offset = node.global_position.z * 100.0
