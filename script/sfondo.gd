extends MeshInstance3D

func enter_trigger(body): 
	if body.name == "Cavia": 
		visible = true

func exit_trigger(body): 
	if body.name == "Cavia": 
		visible = false
