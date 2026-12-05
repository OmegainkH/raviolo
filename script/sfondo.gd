extends MeshInstance3D

func enter_trigger(body):
	if body.name == "Cavia": 
		visible = true

func exit_trigger(body): 
	if body.name == "Cavia": 
		visible = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	pass # Replace with function body.
