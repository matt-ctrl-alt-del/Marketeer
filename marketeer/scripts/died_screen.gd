extends CanvasLayer

@export var base_text : String = "You Died. Try again"
@export var loading_duration : float = 3.0

@onready var label : RichTextLabel = $VBoxContainer/RichTextLabel
var qmarks := ["","?","??","???","??","?"]

func _ready() -> void:
	visible = false
	label.bbcode_enabled = true

func _process(delta: float) -> void:
	if not visible:
		return
	var index = int(Time.get_ticks_msec() / 350.0) % qmarks.size()
	label.text = "[shake rate=20.0 level=5]" + base_text + qmarks[index]
	
func show_death_screen() -> void:
	visible = true 
	await get_tree().create_timer(loading_duration).timeout
	visible = false
