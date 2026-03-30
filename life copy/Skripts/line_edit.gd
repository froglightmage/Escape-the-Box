extends LineEdit

func _on_text_changed(new_text: String) -> void:
	var old_caret_position: int = caret_column
	var word: String = ""
	var regex: RegEx = RegEx.new()
	regex.compile("[0-9]")
	var diff: int = regex.search_all(new_text).size() - new_text.length()
	for valid_character in regex.search_all(new_text):
		word += valid_character.get_string()
	set_text(word.to_upper())
	caret_column = old_caret_position + diff
	
func _on_text_submitted(new_text: String) -> void:
	if new_text.length() == 10 and $"../../Call".visible == false:
		print(new_text)
		$"../../Call".visible = true
		$"../../Call/Label".text = "Calling " + "(" + new_text.substr(0, 3) + ") " + new_text.substr(3, 3) + "-" + new_text.substr(6, 4)
		$"..".visible = false
		Dialogic.start("suzy_call")
		Dialogic.timeline_ended.connect(_on_timeline_ended)

func _on_timeline_ended():
	pass
