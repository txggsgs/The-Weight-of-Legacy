
extends CanvasLayer

signal dialogue_finished

@onready var dialogue_content: VBoxContainer = $Screen/DialoguePanel/DialogueMargins/VBoxContainer
@onready var dialogue_panel: PanelContainer = $Screen/DialoguePanel
@onready var black_screen: ColorRect = $Screen/BlackScreen

@onready var speaker_name: Label = $Screen/DialoguePanel/DialogueMargins/VBoxContainer/SpeakerName
@onready var dialogue_text: Label = $Screen/DialoguePanel/DialogueMargins/VBoxContainer/HBoxContainer/DialogueText

@onready var location_center: CenterContainer = $Screen/LocationCenter
@onready var location_label: Label = $Screen/LocationCenter/LocationCard/LocationLabel

@onready var timeskip_label: Label = $Screen/LocationCenter/LocationCard/TimeskipLabel



@onready var letter_overlay: Control = $Screen/LetterOverlay

@onready var letter_title: Label = $Screen/LetterOverlay/LetterCenter/LetterPanel/LetterMargins/LetterContent/LetterTitle
@onready var from_label: Label = $Screen/LetterOverlay/LetterCenter/LetterPanel/LetterMargins/LetterContent/LetterHeader/FromLabel
@onready var to_label: Label = $Screen/LetterOverlay/LetterCenter/LetterPanel/LetterMargins/LetterContent/LetterHeader/ToLabel
@onready var letter_scroll: ScrollContainer = $Screen/LetterOverlay/LetterCenter/LetterPanel/LetterMargins/LetterContent/LetterScroll
@onready var letter_body: Label = $Screen/LetterOverlay/LetterCenter/LetterPanel/LetterMargins/LetterContent/LetterScroll/LetterBody
@onready var letter_prompt: Label = $Screen/LetterOverlay/LetterCenter/LetterPanel/LetterMargins/LetterContent/LetterPrompt

@onready var recovery_center = $Screen/RecoveryCenter
@onready var recovery_label = $Screen/RecoveryCenter/RecoveryPanel/RecoveryLabel


var fade_tween: Tween

var dialogue_lines: Array[Dictionary] = []
var current_line_index: int = 0
var dialogue_active: bool = false
var can_advance: bool = false
var _keep_black_after_finish: bool = false

signal ending_letter_finished

var letter_active: bool = false
var letter_ready: bool = false


func _ready() -> void:
	dialogue_panel.hide()
	location_center.hide()
	letter_overlay.hide()
	$Screen/IntroText.hide()
	recovery_center.hide()

	black_screen.color = Color.BLACK
	black_screen.modulate.a = 0.0
	black_screen.hide()
	black_screen.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$Screen.mouse_filter = Control.MOUSE_FILTER_IGNORE
	

func start_dialogue(lines: Array[Dictionary], keep_black_after_finish: bool = false) -> void:
	if lines.is_empty():
		return
		
	location_center.hide()
	location_center.modulate.a = 0.0
	
	_keep_black_after_finish = keep_black_after_finish

	if fade_tween != null and fade_tween.is_valid():
		fade_tween.kill()

	dialogue_lines = lines
	current_line_index = 0
	dialogue_active = true
	can_advance = false

	dialogue_panel.hide()
	dialogue_panel.modulate.a = 0.0

	# Fade the entire game screen to black
	black_screen.show()
	black_screen.modulate.a = 0.0

	fade_tween = create_tween()

	fade_tween.tween_property(
		black_screen,
		"modulate:a",
		1.0,
		0.6
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	fade_tween.tween_callback(_show_dialogue_over_black)


func _show_dialogue_over_black() -> void:
	show_current_line()

	dialogue_panel.show()
	dialogue_panel.modulate.a = 0.0

	# Fade the dialogue text and panel in
	fade_tween = create_tween()

	fade_tween.tween_property(
		dialogue_panel,
		"modulate:a",
		1.0,
		0.4
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

	fade_tween.tween_callback(_enable_dialogue_input)


func _enable_dialogue_input() -> void:
	can_advance = true


func show_current_line() -> void:
	var line: Dictionary = dialogue_lines[current_line_index]

	speaker_name.text = str(line.get("speaker", "NARRATION"))
	dialogue_text.text = str(line.get("text", ""))


func advance_dialogue() -> void:
	if not dialogue_active or not can_advance:
		return

	can_advance = false

	current_line_index += 1

	if current_line_index >= dialogue_lines.size():
		finish_dialogue()
		return

	# Fade out the current speaker's text
	fade_tween = create_tween()

	fade_tween.tween_property(
		dialogue_content,
		"modulate:a",
		0.0,
		0.15
	)

	# Change the speaker and dialogue
	fade_tween.tween_callback(show_current_line)

	# Fade the new speaker's text in
	fade_tween.tween_property(
		dialogue_content,
		"modulate:a",
		1.0,
		0.2
	)

	fade_tween.tween_callback(_enable_dialogue_input)


func finish_dialogue() -> void:
	print("ENDING BLACK FLAG: ", _keep_black_after_finish)
	dialogue_active = false
	can_advance = false

	if fade_tween != null and fade_tween.is_valid():
		fade_tween.kill()

	fade_tween = create_tween()

	# First, fade out the dialogue panel.
	fade_tween.tween_property(
		dialogue_panel,
		"modulate:a",
		0.0,
		0.3
	)

	fade_tween.tween_callback(dialogue_panel.hide)

	if _keep_black_after_finish:
		# Keep the screen black for the ending sequence.
		fade_tween.tween_callback(_emit_dialogue_finished)

	else:
		# Normal dialogue: reveal the game world again.
		fade_tween.tween_property(
			black_screen,
			"modulate:a",
			0.0,
			0.6
		).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

		fade_tween.tween_callback(black_screen.hide)
		fade_tween.tween_callback(_emit_dialogue_finished)


func _emit_dialogue_finished() -> void:
	dialogue_finished.emit()
	
	

func fade_to_black() -> void:
	black_screen.show()
	black_screen.modulate.a = 0.0

	var tween := create_tween()

	tween.tween_property(
		black_screen,
		"modulate:a",
		1.0,
		0.6
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await tween.finished


func show_location_card(location_name: String) -> void:
	
		# Ensure the location card appears over a black screen.
	black_screen.show()
	black_screen.modulate.a = 1.0
	
	location_label.text = location_name

	location_center.show()
	location_center.modulate.a = 0.0

	# Fade location name in
	var fade_in := create_tween()

	fade_in.tween_property(
		location_center,
		"modulate:a",
		1.0,
		0.8
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await fade_in.finished

	# Hold the location name
	await get_tree().create_timer(2.5).timeout

	# Fade location name out
	var fade_out := create_tween()

	fade_out.tween_property(
		location_center,
		"modulate:a",
		0.0,
		0.8
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await fade_out.finished

	location_center.hide()


func fade_from_black() -> void:
	var tween := create_tween()

	tween.tween_property(
		black_screen,
		"modulate:a",
		0.0,
		0.8
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await tween.finished

	black_screen.hide()


func _unhandled_input(event: InputEvent) -> void:
	
	if letter_active:
		if event.is_action_pressed("ui_accept") and not event.is_echo() and letter_ready:
			finish_ending_letter()
			get_viewport().set_input_as_handled()
			return

		if event.is_action_pressed("ui_down"):
			letter_scroll.scroll_vertical += 50
			get_viewport().set_input_as_handled()
			return

		if event.is_action_pressed("ui_up"):
			letter_scroll.scroll_vertical -= 50
			get_viewport().set_input_as_handled()
			return

		return
	
	if not dialogue_active or not can_advance:
		return

	if event.is_action_pressed("ui_accept") and not event.is_echo():
		advance_dialogue()
		get_viewport().set_input_as_handled()


func show_ending_title_card() -> void:
	timeskip_label.text = "TWO WEEKS LATER"
	location_label.text = "JIN'S HOME"

	location_center.show()
	location_center.modulate.a = 0.0

	# Fade the title card in.
	var fade_in := create_tween()

	fade_in.tween_property(
		location_center,
		"modulate:a",
		1.0,
		0.8
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await fade_in.finished

	# Hold the title card.
	await get_tree().create_timer(2.5).timeout

	# Fade the title card out.
	var fade_out := create_tween()

	fade_out.tween_property(
		location_center,
		"modulate:a",
		0.0,
		0.8
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await fade_out.finished

	location_center.hide()
	
	
func show_ending_letter() -> void:
	letter_title.text = "THE WEIGHT OF LEGACY"
	from_label.text = "FROM: Jin"
	to_label.text = "TO: Tadashi"

	letter_body.text = (
		"“In the happiness of his subjects lies his happiness; "
		+ "in their welfare his welfare.”\n\n"
		+ "— Kautilya, Arthashastra\n\n"
		+ "Tadashi,\n\n"
		+ "I believe you once lived by these words.\n\n"
		+ "You ruled for the prosperity of your people. You gave them "
		+ "peace, stability and a future worth living for. Yet somewhere "
		+ "along the way, something changed.\n\n"
		+ "Honour, once a means of protecting the people, became the "
		+ "very thing you sought to protect. You held so tightly to its "
		+ "principles that you began to mistake preserving the code for "
		+ "preserving those it was meant to serve.\n\n"
		+ "Perhaps you never intended to forget them. Perhaps you "
		+ "simply convinced yourself that the two could never be separated.\n\n"
		+ "And yet, I cannot deny what you accomplished. The people "
		+ "under your rule were happy. Their lives flourished, and their "
		+ "memories of you will not be defined by the disagreements we shared.\n\n"
		+ "I wonder what Daichi would have thought of you. Of the man "
		+ "who took his final request and tried, in his own way, to fulfil it.\n\n"
		+ "You once told me I was always just like him. Perhaps you "
		+ "were right. But perhaps I have something of you in me, too. "
		+ "I have learned your discipline, your resolve, and the importance "
		+ "of standing by something greater than myself.\n\n"
		+ "I only hope I can learn from what you could not.\n\n"
		+ "I will not allow the principles I live by to become more "
		+ "important than the people they are meant to protect. And if "
		+ "I am to carry the responsibility of leading this island, then "
		+ "I will do so for its people. Not for a code, not for a title, "
		+ "and certainly not for the sake of preserving my own ideals.\n\n"
		+ "I cannot promise to be the ruler you would have wanted. "
		+ "But I can promise to remember who I am meant to serve.\n\n"
		+ "Thank you, Tadashi.\n\n"
		+ "“You cannot change what lies behind you, but you can decide how you approach what lies ahead.”"
	)

	letter_prompt.text = "SCROLL TO READ  •  PRESS ENTER TO CONTINUE"

	letter_scroll.scroll_vertical = 0

	letter_active = true
	letter_ready = false

	letter_overlay.show()
	letter_overlay.modulate.a = 0.0

	var tween := create_tween()

	tween.tween_property(
		letter_overlay,
		"modulate:a",
		1.0,
		1.0
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await tween.finished

	letter_ready = true
	await ending_letter_finished
	
	
func finish_ending_letter() -> void:
	if not letter_active or not letter_ready:
		return

	letter_ready = false

	var tween := create_tween()

	tween.tween_property(
		letter_overlay,
		"modulate:a",
		0.0,
		0.8
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	await tween.finished

	letter_overlay.hide()
	letter_active = false

	ending_letter_finished.emit()
	
	
func show_recovery_notice(amount: int) -> void:
	recovery_label.text = "+" + str(amount) + " HP RECOVERED"

	recovery_center.show()
	recovery_center.modulate.a = 0.0

	var tween = create_tween()
	tween.tween_property(recovery_center, "modulate:a", 1.0, 0.35)
	await tween.finished

	await get_tree().create_timer(1.5).timeout

	tween = create_tween()
	tween.tween_property(recovery_center, "modulate:a", 0.0, 0.5)
	await tween.finished

	recovery_center.hide()
