extends Control

var alarm_time: String = '09:48'

@onready var audio_player: AudioStreamPlayer2D = $AudioPlayer
@onready var clock_label: Label = $HSplitContainer/Panel/ClockLabel
@onready var time_edit: LineEdit = $HSplitContainer/Panel/TimeEdit

func _ready():
	alarm_time = time_edit.text
	var ahora: Dictionary = Time.get_datetime_dict_from_system()
	clock_label.text = "{hour}:{minute}".format(ahora)
	
func _on_timer_timeout() -> void:
	print('Timeout', alarm_time)
	var ahora: Dictionary = Time.get_datetime_dict_from_system()
	var hour = int(alarm_time.get_slice(':', 0))
	var minute = int(alarm_time.get_slice(':', 1))
	clock_label.text = "{hour}:{minute}".format(ahora)
	print('hour: {0}  ==  {1} ({2})'.format([
		hour,
		ahora['hour'],
		hour == ahora['hour'],
		]))	
	print('hour: {0}  ==  {1} ({2})'.format([
		minute,
		ahora['minute'],
		minute == ahora['minute']
		]))	
	if (hour == ahora['hour']) and (minute == ahora['minute']):
		print('Sonar la alarma')
		audio_player.play()
	else:
		print('Skiped {hour}:{minute}'.format(ahora))

func _on_clock_label_text_changed() -> void:
	alarm_time = time_edit.text


func _on_time_edit_text_changed(new_text: String) -> void:
	alarm_time = time_edit.text


func _on_web_button_pressed() -> void:
	OS.shell_open("https://godotengine.org/")
