extends Node2D

@onready var crank_main = $"."
@onready var crank_sprite = %CrankSprite
@onready var crank_area = %CrankArea
@onready var safe_area = %SafeArea

signal loss()

var swing : int =0
var drag_mode : bool =false #is_dragging
var did_click: bool =false #mouse_click
var crank_array=[7,8,9,10,11,12,13,14,15]

func _on_node_2d_ready():
	crank_sprite.hide()
	crank_area.hide()
	%CrankTimer.set_paused(false)
	%CrankDeadline.set_paused(false)
	
	%CrankTimer.set_one_shot(1)
	%CrankTimer.set_timer_process_callback(Timer.TIMER_PROCESS_IDLE)
	%CrankTimer.set_wait_time(10)
	
	%CrankDeadline.set_one_shot(1)
	%CrankDeadline.set_timer_process_callback(Timer.TIMER_PROCESS_IDLE)
	%CrankDeadline.set_wait_time(5)
	print("ofd")

func _on_start_button_pressed():
	%CrankTimer.start()
	print('pooos')

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == 1:
			if event.is_pressed():
				drag_mode=true
				#print("1")
			else:
				drag_mode=false
				did_click=false
				crank_sprite.reparent(crank_main)
				crank_area.look_at(Vector2.RIGHT)
				crank_sprite.set_position(Vector2(0,-92))
				crank_sprite.set_rotation_degrees(0)

	if drag_mode and did_click:
		crank_area.look_at(get_global_mouse_position())
		crank_sprite.reparent(crank_area)

func _on_area_2d_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == 1:
			if event.is_pressed():
				did_click=true


func _on_crank_area_mouse_shape_entered(_shape_idx):
	crank_sprite.set_frame(1)

func _on_crank_area_mouse_shape_exited(_shape_idx):
	crank_sprite.set_frame(0)


func _on_crank_timer_timeout():
	crank_area.show()
	crank_sprite.show()
	%CrankDeadline.set_paused(false)
	%CrankDeadline.set_wait_time(5)
	%CrankDeadline.start()
	print("hurry")

func _on_crank_deadline_timeout():
	emit_signal("loss")
	print("you lose")
	

func _on_safe_area_area_entered(_area):
	swing+=1
	print(str(swing))
	if swing ==4:
		%CrankDeadline.set_paused(true)
		#%CrankDeadline.set_wait_time(500)
		print("safe")
		%CrankTimer.set_wait_time(crank_array.pick_random())
		%CrankTimer.start()
		swing =0
		crank_area.hide()
		crank_sprite.hide()
