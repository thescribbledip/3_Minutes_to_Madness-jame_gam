extends Button

signal win()
func start():
	pass
func _on_pressed():
	%TitleBlack.hide()
	%StartButton.hide()
	%LoseScreen.hide()
	%WinScreen.hide()

	%GameTimer.set_timer_process_callback(Timer.TIMER_PROCESS_IDLE)
	%GameTimer.set_one_shot(1)
	%GameTimer.set_wait_time(180)
	%GameTimer.start()
	
	%LetterTimer.set_paused(false)
	%CrankTimer.set_paused(false)
	%CrankDeadline.set_paused(false)

	%Music.play()

func time_keep():
	%TimeLeft.text=str(%GameTimer.get_time_left())
	print(str(%GameTimer.get_time_left()))

func _on_game_timer_timeout():
	%LetterTimer.set_paused(true)
	%CrankTimer.set_paused(true)
	%CrankDeadline.set_paused(true)
	emit_signal("win")
	print("done")


func _on_show_key_loss():
	%LetterTimer.set_paused(true)
	%CrankTimer.set_paused(true)
	%CrankDeadline.set_paused(true)
	%StartButton.set_text("Retry?")
	%StartButton.show()
	%LoseScreen.show()
	

func _on_crank_main_loss():
	%LetterTimer.set_paused(true)
	%CrankTimer.set_paused(true)
	%CrankDeadline.set_paused(true)
	%StartButton.set_text("Retry?")
	%StartButton.show()
	%LoseScreen.show()
	%Music.stop()


func _on_win():
	%StartButton.show()
	%WinScreen.show()
