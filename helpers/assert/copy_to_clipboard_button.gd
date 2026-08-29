extends Button

func _on_pressed() -> void:
	DisplayServer.clipboard_set(%ErrorMessageLabel.text)
	%CopyToClipboardButton.set_text("Copied!")
	#print(Globals.get_stack_trace())
