extends AudioStreamPlayer
class_name SingleUseAudioStreamPlayer

func _ready() -> void:
	finished.connect(_end_stream)
	
func _end_stream():
	queue_free()
