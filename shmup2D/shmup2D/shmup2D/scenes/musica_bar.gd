extends HSlider

@export var audio_bus_name: String
var audio_bus_id
var config := ConfigFile.new()
var config_path := "user://settings.cfg"

func _ready():
	audio_bus_id = AudioServer.get_bus_index(audio_bus_name)
	load_volume()

	self.connect("value_changed", Callable(self, "_on_value_changed"))

func _on_value_changed(value: float) -> void:
	var db = linear_to_db(value)
	AudioServer.set_bus_volume_db(audio_bus_id, db)
	save_volume(value)

func save_volume(value: float) -> void:
	config.set_value("audio", "music_volume", value)
	config.save(config_path)

func load_volume() -> void:
	var err = config.load(config_path)
	if err == OK:
		var value = config.get_value("audio", "music_volume", 1.0) 
		value = clamp(value, 0.0, 1.0)
		self.value = value
		var db = linear_to_db(value)
		AudioServer.set_bus_volume_db(audio_bus_id, db)
	else:
		self.value = 1.0
		AudioServer.set_bus_volume_db(audio_bus_id, 0)
