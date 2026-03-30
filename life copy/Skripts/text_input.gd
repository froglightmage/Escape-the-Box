extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$LineEdit.text_submitted.connect(_on_LineEdit_text_entered)
	
func _on_LineEdit_text_entered(new_text: String) -> void:
	$Label.text = new_text
	
	
