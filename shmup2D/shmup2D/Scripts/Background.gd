extends Sprite2D

@export var nave_node : NodePath

var nave
var time = 0.0
func _ready():
	nave = get_node(nave_node)
	if nave != null:
		pass
	else:
		print("Nó 'nave' não encontrado.")

func _process(delta):
	if nave != null:
		time = time + delta
		(material as ShaderMaterial).set_shader_parameter("des", ((nave.global_transform.origin.x - 80) * 0.002))
		(material as ShaderMaterial).set_shader_parameter("time", time)
	else:
		print("Nó 'nave' não encontrado.")
