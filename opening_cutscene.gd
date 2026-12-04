
extends Control

@onready var dialogue_system = $DialogueSystem

@onready var location_center: CenterContainer = $LocationCenter

@onready var timeskip_label: Label = $LocationCenter/LocationCard/TimeskipLabel

@onready var location_label: Label = $LocationCenter/LocationCard/LocationLabel

# The opening cutscene dialogue
var opening_lines: Array[Dictionary] = [
	{
		"speaker": "NARRATION",
		"text": "The war had ended. The realm called it peace. But not every victory was remembered with honour."
	},
	{
		"speaker": "SHOGUN",
		"text": "You were sent to defend this land. You did. But tell me, why did you abandon the forms you swore to uphold?"
	},
	{
		"speaker": "PROTAGONIST",
		"text": "The enemy was at our people's doors. I fought until they could no longer reach them."
	},
	{
		"speaker": "SHOGUN",
		"text": "No stance. No form. No restraint. You fought like a beast, as though the code meant nothing."
	},
	{
		"speaker": "PROTAGONIST",
		"text": "I protected them. Why does the way I fought make that duty a disgrace?"
	},
	{
		"speaker": "SHOGUN",
		"text": "Because a ruler must consider what follows the battle. If every warrior sets aside the code when he believes it necessary, what will hold this land together when fear returns?"
	},
	{
		"speaker": "PROTAGONIST",
		"text": "And what good is a code if following it means leaving our people unprotected?"
	},
	{
		"speaker": "SHOGUN",
		"text": "A ruler must protect more than lives in a single battle. The code binds men beyond the battlefield. Without it, every man becomes his own law."
	},
	{
		"speaker": "PROTAGONIST",
		"text": "Then you judge the manner of my fighting above the people it saved."
	},
	{
		"speaker": "SHOGUN",
		"text": "I judge what your actions mean for the realm I am sworn to preserve. You may have protected them that day. I cannot let your example define our order."
	},
	{
		"speaker": "SHOGUN",
		"text": "Your title is revoked. You are no longer a samurai of this realm. Leave."
	},
	{
		"speaker": "NARRATION",
		"text": "He had fought for his people. Now he was cast out by the very order he had served."
	}
]


func _ready() -> void:
	location_center.hide()

	dialogue_system.dialogue_finished.connect(_on_opening_finished)

	dialogue_system.start_dialogue(opening_lines)




func _on_opening_finished() -> void:
	# Set both lines of text
	timeskip_label.text = "SIX MONTHS LATER"
	location_label.text = "THE NORTHERN GATE"

	# Show the entire composition
	location_center.show()
	location_center.modulate.a = 0.0

	# Fade everything in together
	var fade_in := create_tween()

	fade_in.tween_property(
		location_center,
		"modulate:a",
		1.0,
		0.8
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await fade_in.finished

	# Keep the complete title card visible
	await get_tree().create_timer(2.5).timeout

	# Fade everything out together
	var fade_out := create_tween()

	fade_out.tween_property(
		location_center,
		"modulate:a",
		0.0,
		0.8
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await fade_out.finished

	# Enter Stage 1
	get_tree().change_scene_to_file("res://Scenes/stage_1.tscn")
