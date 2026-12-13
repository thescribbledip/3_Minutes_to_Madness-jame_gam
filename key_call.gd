extends Label

var call_key = ["A","B","C","D","E","F",'G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z']
func call_button(key):
	key=call_key.pick_random
	%key_call.set_text('key')
	print(key)
	
