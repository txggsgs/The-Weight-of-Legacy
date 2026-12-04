
extends Node2D

var stage_transition_in_progress: bool = false
var encounter_started: bool = false
var encounter_completed: bool = false
var pending_dialogue_action: String = ""
var defeat_transition_started: bool = false
var shogun_ending_started: bool = false

func _ready() -> void:
	
	if not $CombatManager.player_defeated.is_connected(_on_player_defeated):
		$CombatManager.player_defeated.connect(_on_player_defeated)

	# Hide combat interface when entering the stage
	$CombatUI.hide()

	$CombatManager.encounter_won.connect(_on_encounter_won)

	$DialogueSystem.dialogue_finished.connect(_on_dialogue_finished)

	_connect_stage_signals($StageContainer/CurrentStage)
	
	if not $CombatManager.campaign_won.is_connected(_on_campaign_won):
		$CombatManager.campaign_won.connect(_on_campaign_won)

	
func _connect_stage_signals(stage: Node2D) -> void:
	var encounter: Area2D = stage.get_node("Encounter")
	var stage_exit: Area2D = stage.get_node("StageExit")

	if not encounter.body_entered.is_connected(_on_guard_encounter_body_entered):
		encounter.body_entered.connect(_on_guard_encounter_body_entered)

	stage_exit.monitoring = false

	if not stage_exit.body_entered.is_connected(_on_stage_exit_body_entered):
		stage_exit.body_entered.connect(_on_stage_exit_body_entered)



func _on_guard_encounter_body_entered(body: Node2D) -> void:
	if body.name != "Player" or encounter_started:
		return

	encounter_started = true

	print("Encounter triggered by: ", body.name)

	# Stop player movement
	body.set("movement_enabled", false)

	# Hide combat interface
	$CombatUI.hide()

	# Remember what happens after dialogue
	pending_dialogue_action = "start_combat"

	var lines: Array[Dictionary] = []

	match $CombatManager.opponent_type:

		CombatManager.OpponentType.GUARD:
			
			
			lines = [
				{
					"speaker": "GUARD",
					"text": "Halt. No one passes through the Northern Gate."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "I have no business with you. Let me pass."
				},
				{
					"speaker": "GUARD",
					"text": "Wait... Jin? Is that really you?"
				},
				{
					"speaker": "PROTAGONIST",
					"text": "It seems my name travels further than I do."
				},
				{
					"speaker": "GUARD",
					"text": "I thought you had been cast out beyond the island's borders. Yet here you stand."
				},
				{
					"speaker": "GUARD",
					"text": "You once took charge of trade across this island. Merchants still speak of the routes you kept open and the prosperity you brought to its people."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "The people deserved a chance to prosper. I gave them one."
				},
				{
					"speaker": "GUARD",
					"text": "Yet those who threatened that prosperity were no ordinary bandits. They commanded warriors of their own. Entire groups stood between you and what you sought to protect."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "I know what they were capable of."
				},
				{
					"speaker": "GUARD",
					"text": "And yet their leaders were found dead. Their ranks scattered. The stories say you faced them alone, striking from the shadows rather than meeting them in battle."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "They threatened my people. I stopped them."
				},
				{
					"speaker": "GUARD",
					"text": "The people remember what you gave them. The court remembers how you secured it. The Shogun's court has placed a bounty on your head."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "So prosperity is remembered by the people, but the way it was secured condemns me?"
				},
				{
					"speaker": "GUARD",
					"text": "I don't decide what is honourable. I have my orders."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "Then you have made your choice."
				}
			]

		CombatManager.OpponentType.FORMER_PARTNER:
			lines = [
				{
					"speaker": "FORMER PARTNER",
					"text": "Jin. I wondered when I'd see you again."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "Makoto. You knew I'd return, even after all this time?"
				},
				{
					"speaker": "FORMER PARTNER",
					"text": "You never did know when to leave something behind."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "You stood beside me during that war. You saw what happened."
				},
				{
					"speaker": "FORMER PARTNER",
					"text": "I saw you abandon the forms we were taught. I also saw why. I haven't forgotten either."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "Then you know I had no choice."
				},
				{
					"speaker": "FORMER PARTNER",
					"text": "That's what you told yourself then. Is it still what you tell yourself now?"
				},
				{
					"speaker": "PROTAGONIST",
					"text": "What would you have done?"
				},
				{
					"speaker": "FORMER PARTNER",
					"text": "I don't know. That's what troubles me."
				},
				{
					"speaker": "",
					"text": "..."
				},
				{
					"speaker": "FORMER PARTNER",
					"text": "You sound like your father when you speak of duty."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "Leave him out of this."
				},
				{
					"speaker": "FORMER PARTNER",
					"text": "I'm not the one who brought him here."
				}
			]

		CombatManager.OpponentType.SHOGUN:
			lines = [
				{
					"speaker": "SHOGUN",
					"text": "So, the exile returns. I had wondered whether you would ever find your way back."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "I have unfinished business."
				},
				{
					"speaker": "SHOGUN",
					"text": "Even now, you speak as though your actions were justified."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "The island now tells stories of me. Of the routes I opened and the people who prospered. Tell me, what exactly was I supposed to regret?"
				},
				{
					"speaker": "SHOGUN",
					"text": "The island remembers what you gave it. The court remembers what you did to give it."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "You would have preferred I let those men continue to threaten our people? All because confronting them honourably was not an option?"
				},
				{
					"speaker": "SHOGUN",
					"text": "Honour is not a convenience to be abandoned when it stands in your way. It is what separates justice from vengeance, and duty from selfish ambition."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "And what good is honour if those it is meant to protect are left to suffer?"
				},
				{
					"speaker": "SHOGUN",
					"text": "You speak as though the outcome excuses everything. What happens when every man decides that his own judgement is greater than the laws he swore to uphold?"
				},
				{
					"speaker": "PROTAGONIST",
					"text": "Then perhaps those laws should be questioned."
				},
				{
					"speaker": "SHOGUN",
					"text": "And perhaps you have never understood what it means to bear responsibility for more than yourself."
				},
				{
					"speaker": "SHOGUN",
					"text": "You have no honour."
				},
				{
					"speaker": "",
					"text": "..."
				},
				{
					"speaker": "PROTAGONIST",
					"text": "And you're a slave to it."
				}
			]

	$DialogueSystem.start_dialogue(lines)


func _on_dialogue_finished() -> void:

	if pending_dialogue_action == "start_combat":

		$CombatUI.show()

		# Only the first encounter introduces combat.
		if $CombatManager.opponent_type == CombatManager.OpponentType.GUARD:
			$CombatUI.start_guard_tutorial()

		print("Dialogue finished. Combat begins.")

	pending_dialogue_action = ""



func _on_encounter_won() -> void:
	if encounter_completed:
		return

	encounter_completed = true

	$StageContainer/CurrentStage/Encounter.set_deferred("monitoring", false)

	# Remove the opponent
	var guard: Node2D = $StageContainer/CurrentStage/Opponent
	var corpse_position: Vector2 = guard.position + Vector2(0, 35)

	guard.queue_free()

	# Create the flattened oval
	var corpse_mark := Polygon2D.new()
	var points := PackedVector2Array()

	for i in range(32):
		var angle: float = TAU * float(i) / 32.0
		points.append(Vector2(cos(angle) * 34.0, sin(angle) * 8.0))

	corpse_mark.polygon = points
	corpse_mark.color = Color(0.12, 0.08, 0.07, 0.75)
	corpse_mark.position = corpse_position
	corpse_mark.z_index = -1

	$StageContainer/CurrentStage.add_child(corpse_mark)

	# Restore player control
	$CombatUI.hide()
	$Player.set("movement_enabled", true)

	# Unlock the exit
	$StageContainer/CurrentStage/StageExit.set_deferred("monitoring", true)

	print("Encounter won! Exit unlocked.")


func _on_stage_exit_body_entered(body: Node2D) -> void:
	if body.name != "Player" or not encounter_completed:
		return

	if stage_transition_in_progress:
		return

	stage_transition_in_progress = true

	body.set("movement_enabled", false)

	$StageContainer/CurrentStage/StageExit.set_deferred("monitoring", false)

	call_deferred("_transition_to_next_stage", body)
	

func _transition_to_next_stage(body: Node2D) -> void:
	var next_stage_path: String
	var next_location_name: String

	match $CombatManager.opponent_type:
		CombatManager.OpponentType.GUARD:
			next_stage_path = "res://Scenes/stage_2.tscn"
			next_location_name = "THE OLD TRAINING GROUNDS"

		CombatManager.OpponentType.FORMER_PARTNER:
			next_stage_path = "res://Scenes/stage_3.tscn"
			next_location_name = "THE IMPERIAL KEEP"

		CombatManager.OpponentType.SHOGUN:
			body.set("movement_enabled", true)
			stage_transition_in_progress = false
			return

	# Load the next environment.
	var next_stage_scene := load(next_stage_path) as PackedScene

	if next_stage_scene == null:
		push_error("Could not load: " + next_stage_path)
		body.set("movement_enabled", true)
		stage_transition_in_progress = false
		$StageContainer/CurrentStage/StageExit.set_deferred("monitoring", true)
		return

	# Remember Jin's HP before recovery.
	var hp_before_recovery: int = $CombatManager.player_hp

	if not $CombatManager.advance_to_next_opponent():
		body.set("movement_enabled", true)
		stage_transition_in_progress = false
		return

	# Calculate how much HP Jin actually recovered.
	var hp_recovered: int = maxi(
		0,
		$CombatManager.player_hp - hp_before_recovery
	)

	# Instantiate the next environment.
	var next_stage: Node2D = next_stage_scene.instantiate()
	var spawn: Marker2D = next_stage.get_node("PlayerSpawn")

	# Fade the current environment to black.
	await $DialogueSystem.fade_to_black()

	# Remove the previous environment.
	var old_stage: Node = $StageContainer/CurrentStage
	old_stage.name = "OldStage"
	old_stage.queue_free()

	# Add the next environment.
	$StageContainer.add_child(next_stage)

	# Move the existing player to the new spawn position.
	body.global_position = spawn.global_position

	# Reset encounter tracking.
	encounter_started = false
	encounter_completed = false

	# Connect the new environment's signals.
	_connect_stage_signals(next_stage)

	# Update combat interface.
	$CombatUI.update_hud()
	$CombatUI.update_buttons()

	# Show the new location while the screen is black.
	await $DialogueSystem.show_location_card(next_location_name)

	# Reveal the new environment.
	await $DialogueSystem.fade_from_black()

	# Show how much HP Jin recovered.
	if hp_recovered > 0:
		await $DialogueSystem.show_recovery_notice(hp_recovered)

	# Restore player control.
	body.set("movement_enabled", true)

	stage_transition_in_progress = false

	print("Entered next location: ", next_location_name)



func _on_player_defeated() -> void:

	print("DEBUG: STAGE 1 RECEIVED DEFEAT SIGNAL")

	if defeat_transition_started:
		return

	defeat_transition_started = true

	$Player.set("movement_enabled", false)
	$CombatUI.hide()

	await $DialogueSystem.fade_to_black()

	print("DEBUG: LOADING MAIN MENU")

	var error := get_tree().change_scene_to_file(
		"res://Scenes/main_menu.tscn"
	)

	if error != OK:
		push_error("Main menu loading failed: " + error_string(error))
		
		

func _on_campaign_won() -> void:
	if shogun_ending_started:
		return

	shogun_ending_started = true

	# Stop Jin and hide the combat interface.
	$Player.set_physics_process(false)
	$CombatUI.hide()

	# Tadashi's final moments.
	var ending_lines: Array[Dictionary] = [
		{
			"speaker": "",
			"text": "The Shogun fell. For a moment, the man beneath the title was all that remained."
		},
		{
			"speaker": "SHOGUN",
			"text": "This pitiful Tadashi tried his best, Daichi..."
		},
		{
			"speaker": "",
			"text": "A faint, rueful laugh."
		},
		{
			"speaker": "SHOGUN",
			"text": "But he was always just like you..."
		}
	]

	$DialogueSystem.start_dialogue(ending_lines, true)

	await $DialogueSystem.dialogue_finished

	print("Tadashi's final words completed.")

	# Show the passage of time and Jin's location.
	await $DialogueSystem.show_ending_title_card()

	print("Ending title card completed.")
	
	
	# Display Jin's final letter.
	await $DialogueSystem.show_ending_letter()

	print("Jin's letter completed.")

	# Return to the main menu.
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
