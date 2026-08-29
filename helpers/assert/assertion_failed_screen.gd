extends Control


# Additional notes: CopyToClipboardButton has a Custom Minimum Size to prevent it from resizing when the text changes to "Copied!"

var EARLY_ACCESS_HEADER := """
Good news: We caught an error in the game state before the game could crash.
Bad news: The game state still has an error in it, so if the game continues from this point, it will almost certainly crash anyway.
We're really sorry that Early Access happened to you while you were in the middle of a game. If you are still interested in playing, and would like to help us prevent this from happening again, please send the following error text to the developers:
"""

#TODO LATER: these lines should be localized
#TODO LATER: different assertion failed message for full release
var FULL_RELEASE_HEADER := """
(placeholder. should probably say something like "this wasn't supposed to happen after early access. congratulations on finding something new! but also sad face.")
"""

var ASSERTION_FAILED := "Assertion failed: "

#TODO LATER: "click here to restart / close game :(" button(s)

func _ready()->void:
	#TODO LATER: if non-early access flag is set, display FULL_RELEASE_HEADER instead	
	%HeaderLabel.set_text(EARLY_ACCESS_HEADER)
	%ErrorMessageLabel.set_text(ASSERTION_FAILED + AssertHelper.assertion_failed_message + "\n" + AssertHelper.stack_trace)
