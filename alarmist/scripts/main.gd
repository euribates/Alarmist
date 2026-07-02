extends Control

var alarm_time: String = '09:48'

@onready var timer: Timer = $Timer
@onready var audio_player: AudioStreamPlayer2D = $AudioPlayer
@onready var clock_label: Label = $HSplitContainer/HBoxContainer/Panel/ClockLabel
@onready var time_edit: LineEdit = $HSplitContainer/HBoxContainer/Panel/TimeEdit
@onready var alarm_enabled: bool = true
@onready var enable_button: CheckButton = $HSplitContainer/HBoxContainer/Panel/EnableButton
	

func get_clock() -> Dictionary:
	return Time.get_datetime_dict_from_system()
	
func set_clock(dt: Dictionary):
	clock_label.text = "{hour}:{minute}:{second}".format({
		'hour': '%02d' % dt['hour'],
		'minute': '%02d' % dt['minute'],
		'second': '%02d' % dt['second'],
	})
	

func _ready():
	alarm_time = time_edit.text
	set_clock(get_clock())
	timer.start(1)
	alarm_enabled = true
	enable_button.button_pressed = true
	
func _on_timer_timeout() -> void:
	print('Timeout', alarm_time)
	set_clock(get_clock())
	if enable_button.button_pressed:
		var ahora: Dictionary = get_clock()
		var hour = int(alarm_time.get_slice(':', 0))
		var minute = int(alarm_time.get_slice(':', 1))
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


func _on_pb_stop_button_up() -> void:
	audio_player.stop()


func _on_pb_test_pressed() -> void:
	audio_player.play()


func _on_enable_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		alarm_time = time_edit.text
		alarm_enabled = true
		timer.start(10)
	else:
		alarm_enabled = false
		timer.stop()		
