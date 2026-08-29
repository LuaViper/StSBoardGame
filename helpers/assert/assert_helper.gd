class_name AssertHelper

static var assertion_already_failed:bool = false
static var assertion_failed_message:String = ""
static var stack_trace:String = ""

static func Assert(condition,message="")->bool:
	if(message==""):
		return AssertHelper.Assert(false,"Calls to AssertHelper.Assert must contain an error message")
		
	if(assertion_already_failed):
		return false
		
	if(condition):
		return true
	#TODO: else stop game and go to assertion failed screen
	
	assertion_already_failed = true
	assertion_failed_message = message
	stack_trace = Globals.get_stack_trace()
	if(Globals.main):
		Globals.main.get_tree().change_scene_to_file("res://helpers/assert/assertion_failed_screen.tscn")
	else:
		assert(false,"Assertion failed. Additionally, AssertHelper.Assert was called before Globals.main was ready. Assert message: "+message)
		return false
	
	#finally: run a godot assert.
	# if we're in debug mode and the assert fails, we'll be able to navigate the stack trace in the editor
	# which is a great deal easier than relying on a text readout.
	# this must be done at the end of the function or the rest of the function will fail to run in release mode.
	assert(condition,message)
	
	
	return false
