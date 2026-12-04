
extends CanvasLayer

@onready var combat_manager: CombatManager = $"../CombatManager"

# PLAYER CARD
@onready var player_hp_label: Label = $HUDRoot/TopStatusBar/PlayerCard/PlayerMargins/PlayerInfo/PlayerHPLabel
@onready var player_hp_bar: ProgressBar = $HUDRoot/TopStatusBar/PlayerCard/PlayerMargins/PlayerInfo/PlayerHPBar
@onready var player_momentum_label: Label = $HUDRoot/TopStatusBar/PlayerCard/PlayerMargins/PlayerInfo/PlayerMomentumLabel
@onready var player_attack_preview_label: Label = $HUDRoot/TopStatusBar/PlayerCard/PlayerMargins/PlayerInfo/PlayerAttackPreviewLabel
@onready var player_action_status_label: Label = $HUDRoot/TopStatusBar/PlayerCard/PlayerMargins/PlayerInfo/PlayerActionStatusLabel

# OPPONENT CARD
@onready var opponent_hp_label: Label = $HUDRoot/TopStatusBar/OpponentCard/OpponentMargins/OpponentInfo/EnemyHPLabel
@onready var opponent_hp_bar: ProgressBar = $HUDRoot/TopStatusBar/OpponentCard/OpponentMargins/OpponentInfo/EnemyHPBar
@onready var opponent_momentum_label: Label = $HUDRoot/TopStatusBar/OpponentCard/OpponentMargins/OpponentInfo/EnemyMomentumLabel
@onready var opponent_attack_preview_label: Label = $HUDRoot/TopStatusBar/OpponentCard/OpponentMargins/OpponentInfo/EnemyAttackPreviewLabel
@onready var opponent_action_status_label: Label = $HUDRoot/TopStatusBar/OpponentCard/OpponentMargins/OpponentInfo/EnemyActionStatusLabel

# BATTLE INFORMATION
@onready var round_label: Label = $HUDRoot/RoundLabel
@onready var action_hint_label: Label = $HUDRoot/ActionHintLabel
@onready var last_exchange_label: Label = $HUDRoot/LastExchangePanel/LastExchangeMargins/LastExchangeLabel

# ACTION BUTTONS
@onready var attack_button: Button = $HUDRoot/ActionPanel/ActionMargins/ActionButtons/AttackButton
@onready var block_button: Button = $HUDRoot/ActionPanel/ActionMargins/ActionButtons/BlockButton
@onready var counter_button: Button = $HUDRoot/ActionPanel/ActionMargins/ActionButtons/CounterButton



# TUTORIAL ELEMENTS
@onready var tutorial_overlay: Control = $HUDRoot/TutorialOverlay

@onready var tutorial_step_label: Label = $HUDRoot/TutorialOverlay/TutorialCenter/TutorialPanel/TutorialMargins/TutorialContent/TutorialStepLabel

@onready var tutorial_title_label: Label = $HUDRoot/TutorialOverlay/TutorialCenter/TutorialPanel/TutorialMargins/TutorialContent/TutorialTitle

@onready var tutorial_body_label: Label = $HUDRoot/TutorialOverlay/TutorialCenter/TutorialPanel/TutorialMargins/TutorialContent/TutorialBody

@onready var tutorial_example_label: Label = $HUDRoot/TutorialOverlay/TutorialCenter/TutorialPanel/TutorialMargins/TutorialContent/TutorialExampleLabel

@onready var tutorial_next_button: Button = $HUDRoot/TutorialOverlay/TutorialCenter/TutorialPanel/TutorialMargins/TutorialContent/TutorialButtons/TutorialNextButton

@onready var tutorial_skip_button: Button = $HUDRoot/TutorialOverlay/TutorialCenter/TutorialPanel/TutorialMargins/TutorialContent/TutorialButtons/TutorialSkipButton


var tutorial_index: int = 0


var tutorial_pages: Array[Dictionary] = [
	{
		"step": "COMBAT TUTORIAL · 1/3",
		"title": "ATTACK",
		"body": "Attack deals your default damage. When both combatants Attack, their Counter Charges are compared. The higher charge count wins: subtract the lower count from the higher, and the remaining difference determines the winner's damage. The loser deals nothing. If charges are equal, both deal half their default damage.",
		"example": "EXAMPLE: 3 charges vs 1 charge = 2 remaining. Player deals 20 × (1 + 2) = 60 damage."
	},
	{
		"step": "COMBAT TUTORIAL · 2/3",
		"title": "BLOCK",
		"body": "Block completely negates incoming Attack damage. If both combatants Block, neither takes damage and the turn is wasted. When Block stops an empowered Attack, both combatants lose exactly one Counter Charge. Any remaining charges are preserved.",
		"example": "EXAMPLE: Player has 3 charges and opponent has 2. Blocking reduces them to 2 and 1 respectively."
	},
	{
		"step": "COMBAT TUTORIAL · 3/3",
		"title": "COUNTER",
		"body": "Counter successfully predicts an Attack. You take no damage and gain one charge if your opponent has none. If your opponent has accumulated charges, you steal all of them instead. Counter fails against Block or another Counter. A failed Counter removes all your charges and prevents you from Blocking or Countering next turn.",
		"example": "REMEMBER: You can hold up to 3 Counter Charges. Choose your moment carefully."
	}
]



func _ready() -> void:

	attack_button.pressed.connect(_on_attack_pressed)
	block_button.pressed.connect(_on_block_pressed)
	counter_button.pressed.connect(_on_counter_pressed)

	attack_button.tooltip_text = "Spend your Counter Charges to empower your Attack."
	block_button.tooltip_text = "Block incoming Attacks. Blocking an empowered Attack removes one charge from each combatant."
	counter_button.tooltip_text = "Counter an incoming Attack to gain one charge or steal your opponent's charges."

	last_exchange_label.text = "No exchange yet."
	tutorial_next_button.pressed.connect(_on_tutorial_next_pressed)
	tutorial_skip_button.pressed.connect(_on_tutorial_skip_pressed)

	tutorial_overlay.hide()

	update_hud()
	update_buttons()
	update_action_info()


# --------------------------------------------------
# BUTTON PRESSES
# --------------------------------------------------

func _on_attack_pressed() -> void:
	play_player_action(CombatManager.Action.ATTACK)


func _on_block_pressed() -> void:
	play_player_action(CombatManager.Action.BLOCK)


func _on_counter_pressed() -> void:
	play_player_action(CombatManager.Action.COUNTER)


# --------------------------------------------------
# PLAY A TURN
# --------------------------------------------------

func play_player_action(action: int) -> void:

	if not combat_manager.is_player_action_available(action):
		return

	# Remember the previous state.
	var previous_player_hp: int = combat_manager.player_hp
	var previous_opponent_hp: int = combat_manager.opponent_hp

	var previous_player_charges: int = combat_manager.player_counter_charges
	var previous_opponent_charges: int = combat_manager.opponent_counter_charges

	# Select and resolve the opponent's action.
	var opponent_action: CombatManager.Action = combat_manager.choose_opponent_action()

	combat_manager.resolve_turn(action, opponent_action)

	# Calculate actual HP changes.
	var damage_dealt: int = previous_opponent_hp - combat_manager.opponent_hp
	var damage_received: int = previous_player_hp - combat_manager.player_hp

	# Display the exchange.
	update_last_exchange(
		action,
		opponent_action,
		damage_dealt,
		damage_received,
		previous_player_charges,
		previous_opponent_charges
	)

	update_hud()
	update_buttons()
	update_action_info()


# --------------------------------------------------
# OPPONENT NAME
# --------------------------------------------------

func get_opponent_name() -> String:

	match combat_manager.opponent_type:

		CombatManager.OpponentType.GUARD:
			return "GUARD"

		CombatManager.OpponentType.FORMER_PARTNER:
			return "FORMER PARTNER"

		CombatManager.OpponentType.SHOGUN:
			return "SHOGUN"

	return "OPPONENT"


# --------------------------------------------------
# CHARGE INDICATORS
# --------------------------------------------------

func get_charge_pips(charges: int) -> String:

	var pips: String = ""

	for i in range(CombatManager.MAX_COUNTER_CHARGES):

		if i < charges:
			pips += "● "
		else:
			pips += "○ "

	return pips.strip_edges()


# --------------------------------------------------
# ATTACK CLASH PREVIEW
# --------------------------------------------------

func get_attack_clash_preview() -> Dictionary:

	var difference: int = (
		combat_manager.player_counter_charges
		- combat_manager.opponent_counter_charges
	)

	var player_damage: int = 0
	var opponent_damage: int = 0
	var outcome: String = ""

	if difference == 0:

		# Equal charges: both deal half default damage.
		player_damage = int(CombatManager.PLAYER_DAMAGE / 2.0)
		opponent_damage = int(CombatManager.OPPONENT_DAMAGE / 2.0)

		outcome = "EQUAL CLASH"

	elif difference > 0:

		# Player has the higher remaining charge difference.
		player_damage = (
			CombatManager.PLAYER_DAMAGE * (1 + difference)
		)

		outcome = "PLAYER ADVANTAGE"

	else:

		# Opponent has the higher remaining charge difference.
		opponent_damage = (
			CombatManager.OPPONENT_DAMAGE * (1 + abs(difference))
		)

		outcome = "OPPONENT ADVANTAGE"

	return {
		"player_damage": player_damage,
		"opponent_damage": opponent_damage,
		"outcome": outcome
	}


# --------------------------------------------------
# UPDATE HUD
# --------------------------------------------------

func update_hud() -> void:

	var opponent_name: String = get_opponent_name()

	var preview: Dictionary = get_attack_clash_preview()

	# Player HP
	player_hp_label.text = "PLAYER: %d / %d HP" % [
		combat_manager.player_hp,
		CombatManager.PLAYER_MAX_HP
	]

	player_hp_bar.max_value = CombatManager.PLAYER_MAX_HP
	player_hp_bar.value = combat_manager.player_hp

	# Opponent HP
	opponent_hp_label.text = "%s: %d / %d HP" % [
		opponent_name,
		combat_manager.opponent_hp,
		combat_manager.opponent_max_hp
	]

	opponent_hp_bar.max_value = combat_manager.opponent_max_hp
	opponent_hp_bar.value = combat_manager.opponent_hp

	# Player momentum
	player_momentum_label.text = (
		"MOMENTUM: %s  %d/3"
	) % [
		get_charge_pips(combat_manager.player_counter_charges),
		combat_manager.player_counter_charges
	]

	player_attack_preview_label.text = (
		"ATTACK CLASH PREVIEW: %d HP"
	) % preview["player_damage"]

	# Opponent momentum
	opponent_momentum_label.text = (
		"MOMENTUM: %s  %d/3"
	) % [
		get_charge_pips(combat_manager.opponent_counter_charges),
		combat_manager.opponent_counter_charges
	]

	opponent_attack_preview_label.text = (
		"ATTACK CLASH PREVIEW: %d HP"
	) % preview["opponent_damage"]

	# Round
	round_label.text = (
		"ROUND: %d  |  %s"
	) % [
		combat_manager.turn_count,
		preview["outcome"]
	]

	# Action availability for both combatants.
	update_action_status_labels()


# --------------------------------------------------
# ACTION AVAILABILITY
# --------------------------------------------------

func update_action_status_labels() -> void:

	# Player
	if (
		combat_manager.player_block_locked
		and combat_manager.player_counter_locked
	):

		player_action_status_label.text = "ATTACK ONLY"

	elif combat_manager.player_block_locked:

		player_action_status_label.text = "BLOCK UNAVAILABLE"

	elif combat_manager.player_counter_locked:

		player_action_status_label.text = "COUNTER UNAVAILABLE"

	else:

		player_action_status_label.text = "ALL ACTIONS AVAILABLE"

	# Opponent
	if (
		combat_manager.opponent_block_locked
		and combat_manager.opponent_counter_locked
	):

		opponent_action_status_label.text = "ATTACK ONLY"

	elif combat_manager.opponent_block_locked:

		opponent_action_status_label.text = "BLOCK UNAVAILABLE"

	elif combat_manager.opponent_counter_locked:

		opponent_action_status_label.text = "COUNTER UNAVAILABLE"

	else:

		opponent_action_status_label.text = "ALL ACTIONS AVAILABLE"


# --------------------------------------------------
# ACTION BUTTONS
# --------------------------------------------------

func update_buttons() -> void:

	var tutorial_active: bool = tutorial_overlay.visible

	attack_button.disabled = (
	tutorial_active
	or not combat_manager.is_player_action_available(CombatManager.Action.ATTACK)
)

	block_button.disabled = (
	tutorial_active
	or not combat_manager.is_player_action_available(CombatManager.Action.BLOCK)
)

	counter_button.disabled = (
	tutorial_active
	or not combat_manager.is_player_action_available(CombatManager.Action.COUNTER)
)

	if combat_manager.player_block_locked:
		block_button.text = "BLOCK - UNAVAILABLE"
	else:
		block_button.text = "BLOCK"

	if combat_manager.player_counter_locked:
		counter_button.text = "COUNTER - UNAVAILABLE"
	else:
		counter_button.text = "COUNTER"


# --------------------------------------------------
# ACTION HINT
# --------------------------------------------------

func update_action_info() -> void:

	if combat_manager.battle_over:

		action_hint_label.text = "ENCOUNTER COMPLETE."

	elif (
		combat_manager.player_block_locked
		and combat_manager.player_counter_locked
	):

		action_hint_label.text = (
			"FAILED COUNTER: BLOCK AND COUNTER ARE UNAVAILABLE. "
			+ "YOU MUST ATTACK THIS TURN."
		)

	else:

		action_hint_label.text = (
			"ATTACK: SPEND CHARGES.  "
			+ "BLOCK: NEGATE ATTACKS.  "
			+ "COUNTER: BUILD OR STEAL MOMENTUM."
		)


# --------------------------------------------------
# LAST EXCHANGE
# --------------------------------------------------

func update_last_exchange(
	player_action: int,
	opponent_action: int,
	damage_dealt: int,
	damage_received: int,
	old_player_charges: int,
	old_opponent_charges: int
) -> void:

	var opponent_name: String = get_opponent_name()

	var action_names: Array[String] = [
		"ATTACK",
		"BLOCK",
		"COUNTER"
	]

	var player_action_name: String = action_names[player_action]
	var opponent_action_name: String = action_names[opponent_action]

	last_exchange_label.text = (
		"LAST EXCHANGE\n"
		+ "PLAYER: %s  |  %s: %s\n"
		+ "DAMAGE DEALT: %d HP  |  DAMAGE RECEIVED: %d HP\n"
		+ "PLAYER CHARGES: %d -> %d  |  %s CHARGES: %d -> %d"
	) % [
		player_action_name,
		opponent_name,
		opponent_action_name,
		damage_dealt,
		damage_received,
		old_player_charges,
		combat_manager.player_counter_charges,
		opponent_name,
		old_opponent_charges,
		combat_manager.opponent_counter_charges
	]




# --------------------------------------------------
# GUARD COMBAT TUTORIAL
# --------------------------------------------------

func start_guard_tutorial() -> void:

	tutorial_index = 0

	tutorial_overlay.show()

	# Prevent combat actions while the tutorial is open.
	update_buttons()

	show_tutorial_page()


func show_tutorial_page() -> void:

	var page: Dictionary = tutorial_pages[tutorial_index]

	tutorial_step_label.text = page["step"]
	tutorial_title_label.text = page["title"]
	tutorial_body_label.text = page["body"]
	tutorial_example_label.text = page["example"]

	if tutorial_index == tutorial_pages.size() - 1:
		tutorial_next_button.text = "BEGIN COMBAT"
	else:
		tutorial_next_button.text = "CONTINUE"


func _on_tutorial_next_pressed() -> void:

	tutorial_index += 1

	if tutorial_index >= tutorial_pages.size():
		finish_guard_tutorial()
	else:
		show_tutorial_page()


func _on_tutorial_skip_pressed() -> void:

	finish_guard_tutorial()


func finish_guard_tutorial() -> void:

	tutorial_overlay.hide()

	update_hud()
	update_buttons()
	update_action_info()
