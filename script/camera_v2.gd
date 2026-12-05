extends Area3D

var in_trigger = false

func enter_trigger(body): 
	if body.name == "Cavia": 
		in_trigger = false

func _on_child_entered_tree(node: Node) -> void:
	pass # Replace with function body.
