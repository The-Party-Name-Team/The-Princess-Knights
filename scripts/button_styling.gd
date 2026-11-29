extends Control

#exported properties
@export var _event_textures: Dictionary[String, Texture2D] = {
	"base": null,
	"hover": null
}
@export var _texture_label: TextureRect
@export var _button: Control
@export var _hover_sound: AudioStream

@export var _hover_anim_duration: float = 0.1

@export var _has_tween_position: bool = true
@export var _how_much_rise: float = 20

#properties
var _init_position: Vector2 #before rising
var _final_position: Vector2 #after rising

func _ready() -> void:	
	if _button == null:
		_button = self
		
	if not _texture_label == null:
		_button.mouse_entered.connect(_on_mouse_enter)
		_button.mouse_exited.connect(_on_mouse_exit)
		
		if _event_textures.get("hover") == null:
			_event_textures.base = _texture_label.texture
			
		await get_tree().process_frame
		#tweening
		if _has_tween_position:
			_init_position = _texture_label.position
			_final_position = _init_position + Vector2(0, -_how_much_rise)
			print(_init_position)
	
func _on_mouse_enter() -> void:
	if _hover_sound != null:
		var audioplay := SingleUseAudioStreamPlayer.new()
		audioplay.stream = _hover_sound
		add_child(audioplay)
		audioplay.play()
	if not _event_textures.get("hover") == null:
		_texture_label.texture = _event_textures.get("hover")
	if _has_tween_position:
		var _btn_tween := _texture_label.create_tween()
		_btn_tween.tween_property(_texture_label, "position", _final_position, _hover_anim_duration)
	
func _on_mouse_exit() -> void:
	if not _event_textures.get("base") == null:
		_texture_label.texture = _event_textures.get("base")
	if _has_tween_position:
		var _btn_tween := _texture_label.create_tween()
		_btn_tween.tween_property(_texture_label, "position", _init_position, _hover_anim_duration)
