extends Node


var key_array: = ["A","B","C","D","E","F",'G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z']
var chosen_letter=0
var ghost_keys=["KEY_VOLUMEMUTE","KEY_VOLUMEDOWN","KEY_VOLUMEUP","KEY_F5","KEY_EQUAL","KEY_MINUS","KEY_ESCAPE","KEY_ALT","KEY_CTRL","KEY_UP","KEY_DOWN","KEY_LEFT","KEY_RIGHT","KEY_PAGEUP","KEY_CLEAR","KEY_END","KEY_PAGEDOWN","KEY_DELETE","KEY_QUOTELEFT","KEY_TAB","KEY_BAR"]
var right_key=0
var key_tag=[-450,190,420,-220]
signal loss()

func _on_node_2d_ready():
	%ShowKey.hide()
	%WinScreen.hide()
	%LoseScreen.hide()


func set_key(key):
		%ShowKey.text = str(key)
		
		%LetterTimer.set_one_shot(0)
		%LetterTimer.set_timer_process_callback(Timer.TIMER_PROCESS_IDLE)
		%LetterTimer.set_wait_time(2) #start 3, end at 1
		
		%LetterDeadline.set_one_shot(1)
		%LetterDeadline.set_timer_process_callback(Timer.TIMER_PROCESS_IDLE)
		%LetterDeadline.set_wait_time(1.7)
		
		right_key=key

func _unhandled_key_input(letter_press):
	chosen_letter=letter_press.as_text_keycode()
	print(str(letter_press.as_text_keycode()))
	if %ShowKey.is_visible():
		if chosen_letter in ghost_keys:
			pass
		else:
			if chosen_letter==right_key:
				%LetterDeadline.set_paused(true)
			else:
				print('no')
				emit_signal("loss")


func _on_letter_timer_timeout():
	set_key(key_array.pick_random())
	%ShowKey.position=Vector2(int(key_tag.pick_random()),-280)
	%LetterDeadline.set_paused(false)
	%LetterDeadline.start()

func _on_letter_deadline_timeout():
	if %ShowKey.is_visible():
		emit_signal("loss")
	
func _on_start_button_game_start():
	pass





func _on_start_button_pressed():
	%LetterTimer.start()
	%ShowKey.show()



