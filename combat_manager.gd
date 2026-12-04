
class_name CombatManager
extends Node

enum Action {ATTACK, BLOCK, COUNTER}
enum OpponentType {GUARD, FORMER_PARTNER, SHOGUN}

signal encounter_won
signal campaign_won
signal player_defeated

# Player and combat stats
const PLAYER_MAX_HP: int = 120
const PLAYER_DAMAGE: int = 20
const PLAYER_RECOVERY_PER_ENCOUNTER: int = 30
const OPPONENT_DAMAGE: int = 8

# Counter charge limit
const MAX_COUNTER_CHARGES: int = 3

# Guard behaviour
const GUARD_ATTACK_WEIGHT: int = 40
const GUARD_BLOCK_WEIGHT: int = 35
const GUARD_COUNTER_WEIGHT: int = 25

# Former Partner behaviour
const FORMER_PARTNER_ATTACK_WEIGHT: int = 45
const FORMER_PARTNER_BLOCK_WEIGHT: int = 20
const FORMER_PARTNER_COUNTER_WEIGHT: int = 35

# Shogun behaviour
const SHOGUN_ATTACK_WEIGHT: int = 60
const SHOGUN_BLOCK_WEIGHT: int = 20
const SHOGUN_COUNTER_WEIGHT: int = 20

var opponent_attack_weight: int = 0
var opponent_block_weight: int = 0
var opponent_counter_weight: int = 0

var shogun_attack_count: int = 0
var shogun_block_count: int = 0
var shogun_counter_count: int = 0

var opponent_max_hp: int = 100

@export var opponent_type: OpponentType = OpponentType.GUARD

var player_hp: int = PLAYER_MAX_HP
var opponent_hp: int = 0

# Counter charges: maximum 3 for each combatant.
var player_counter_charges: int = 0
var opponent_counter_charges: int = 0

# Failed Counter restrictions.
# Both Block and Counter become unavailable for one turn.
var player_block_locked: bool = false
var player_counter_locked: bool = false

var opponent_block_locked: bool = false
var opponent_counter_locked: bool = false

# Legacy variables retained for compatibility with older UI references.
# These no longer affect damage calculations.
var player_defence_stacks: int = 0
var opponent_defence_stacks: int = 0

var turn_count: int = 0
var battle_over: bool = false


func _ready() -> void:
	configure_opponent()
	opponent_hp = opponent_max_hp

	print("Combat initialized: ", opponent_hp, " / ", opponent_max_hp)


# --------------------------------------------------
# OPPONENT CONFIGURATION
# --------------------------------------------------

func configure_opponent() -> void:
	match opponent_type:

		OpponentType.GUARD:
			opponent_max_hp = 100
			opponent_attack_weight = GUARD_ATTACK_WEIGHT
			opponent_block_weight = GUARD_BLOCK_WEIGHT
			opponent_counter_weight = GUARD_COUNTER_WEIGHT

		OpponentType.FORMER_PARTNER:
			opponent_max_hp = 200
			opponent_attack_weight = FORMER_PARTNER_ATTACK_WEIGHT
			opponent_block_weight = FORMER_PARTNER_BLOCK_WEIGHT
			opponent_counter_weight = FORMER_PARTNER_COUNTER_WEIGHT

		OpponentType.SHOGUN:
			opponent_max_hp = 300
			opponent_attack_weight = SHOGUN_ATTACK_WEIGHT
			opponent_block_weight = SHOGUN_BLOCK_WEIGHT
			opponent_counter_weight = SHOGUN_COUNTER_WEIGHT


# --------------------------------------------------
# ACTION AVAILABILITY
# --------------------------------------------------

func is_player_action_available(action: Action) -> bool:
	if battle_over:
		return false

	if action == Action.BLOCK and player_block_locked:
		return false

	if action == Action.COUNTER and player_counter_locked:
		return false

	return true


func is_opponent_action_available(action: Action) -> bool:
	if action == Action.BLOCK and opponent_block_locked:
		return false

	if action == Action.COUNTER and opponent_counter_locked:
		return false

	return true


# --------------------------------------------------
# DAMAGE PREVIEW
# --------------------------------------------------

func get_player_attack_damage() -> int:
	return PLAYER_DAMAGE * (1 + player_counter_charges)


func get_opponent_attack_damage() -> int:
	return OPPONENT_DAMAGE * (1 + opponent_counter_charges)


# --------------------------------------------------
# TURN RESOLUTION
# --------------------------------------------------

func resolve_turn(player_action: Action, opponent_action: Action) -> void:

	if battle_over:
		print("Battle has already ended.")
		return

	# Reject unavailable actions.
	if not is_player_action_available(player_action):
		print("Player cannot use this action this turn.")
		return

	if not is_opponent_action_available(opponent_action):
		print("Opponent cannot use this action this turn.")
		return

	print("Turn ", turn_count + 1)
	print("Player charges: ", player_counter_charges)
	print("Opponent charges: ", opponent_counter_charges)

	# Previous-turn restrictions expire after a valid turn begins.
	player_block_locked = false
	player_counter_locked = false

	opponent_block_locked = false
	opponent_counter_locked = false

	turn_count += 1

	# ATTACK VS ATTACK
	if player_action == Action.ATTACK and opponent_action == Action.ATTACK:

		resolve_attack_clash()

	# PLAYER ATTACK VS OPPONENT BLOCK
	elif player_action == Action.ATTACK and opponent_action == Action.BLOCK:

		resolve_block_against_attack(true)

	# PLAYER BLOCK VS OPPONENT ATTACK
	elif player_action == Action.BLOCK and opponent_action == Action.ATTACK:

		resolve_block_against_attack(false)

	# PLAYER COUNTER VS OPPONENT ATTACK
	elif player_action == Action.COUNTER and opponent_action == Action.ATTACK:

		resolve_successful_counter(true)

	# PLAYER ATTACK VS OPPONENT COUNTER
	elif player_action == Action.ATTACK and opponent_action == Action.COUNTER:

		resolve_successful_counter(false)

	# BLOCK VS BLOCK
	elif player_action == Action.BLOCK and opponent_action == Action.BLOCK:

		print("BLOCK DRAW: No damage. Turn skipped.")

	# PLAYER COUNTER VS OPPONENT BLOCK
	elif player_action == Action.COUNTER and opponent_action == Action.BLOCK:

		apply_failed_counter(true)

	# PLAYER BLOCK VS OPPONENT COUNTER
	elif player_action == Action.BLOCK and opponent_action == Action.COUNTER:

		apply_failed_counter(false)

	# COUNTER VS COUNTER
	elif player_action == Action.COUNTER and opponent_action == Action.COUNTER:

		apply_failed_counter(true)
		apply_failed_counter(false)

		print("COUNTER DRAW: Both combatants lose their charges and defensive options next turn.")

	# Record player choices for Shogun adaptation.
	if opponent_type == OpponentType.SHOGUN:

		match player_action:
			Action.ATTACK:
				shogun_attack_count += 1

			Action.BLOCK:
				shogun_block_count += 1

			Action.COUNTER:
				shogun_counter_count += 1

	check_battle_end()


# --------------------------------------------------
# ATTACK VS ATTACK
# --------------------------------------------------


func resolve_attack_clash() -> void:

	var player_remaining_charges: int = max(
		player_counter_charges - opponent_counter_charges,
		0
	)

	var opponent_remaining_charges: int = max(
		opponent_counter_charges - player_counter_charges,
		0
	)

	# Equal charges: both deal half default damage.
	if player_remaining_charges == 0 and opponent_remaining_charges == 0:

		apply_damage_to_opponent(int(PLAYER_DAMAGE / 2.0))
		apply_damage_to_player(int(OPPONENT_DAMAGE / 2.0))

		print("EQUAL CLASH: Both deal half damage.")

	# Player has more remaining charges.
	elif player_remaining_charges > 0:

		var damage: int = PLAYER_DAMAGE * (1 + player_remaining_charges)

		print("PLAYER WINS CLASH WITH ", player_remaining_charges, " REMAINING CHARGES.")
		apply_damage_to_opponent(damage)

	# Opponent has more remaining charges.
	else:

		var damage: int = OPPONENT_DAMAGE * (1 + opponent_remaining_charges)

		print("OPPONENT WINS CLASH WITH ", opponent_remaining_charges, " REMAINING CHARGES.")
		apply_damage_to_player(damage)

	# Both combatants spend their charges.
	player_counter_charges = 0
	opponent_counter_charges = 0


# --------------------------------------------------
# BLOCK VS ATTACK
# --------------------------------------------------

func resolve_block_against_attack(player_is_attacking: bool) -> void:

	# Block completely prevents incoming Attack damage.
	# Against an empowered Attack, both combatants lose one charge.

	if player_is_attacking:

		if player_counter_charges > 0:

			player_counter_charges -= 1
			opponent_counter_charges = max(
				opponent_counter_charges - 1,
				0
			)

			print("Opponent blocked an empowered Player Attack.")
			print("Both combatants lose one charge.")

		else:
			print("Opponent blocked Player's normal Attack.")

	else:

		if opponent_counter_charges > 0:

			opponent_counter_charges -= 1
			player_counter_charges = max(
				player_counter_charges - 1,
				0
			)

			print("Player blocked an empowered Opponent Attack.")
			print("Both combatants lose one charge.")

		else:
			print("Player blocked Opponent's normal Attack.")

	print("Player charges: ", player_counter_charges)
	print("Opponent charges: ", opponent_counter_charges)


# --------------------------------------------------
# SUCCESSFUL COUNTER
# --------------------------------------------------

func resolve_successful_counter(player_is_countering: bool) -> void:

	# A successful Counter completely neutralises the incoming Attack.
	# If the attacker has charges, all of them are stolen.
	# Otherwise, the successful Counter grants one new charge.

	if player_is_countering:

		if opponent_counter_charges > 0:

			var stolen_charges: int = opponent_counter_charges

			player_counter_charges = min(
				player_counter_charges + stolen_charges,
				MAX_COUNTER_CHARGES
			)

			opponent_counter_charges = 0

			print("PLAYER COUNTERED AN EMPOWERED ATTACK!")
			print("Player stole ", stolen_charges, " charges.")

		else:

			player_counter_charges = min(
				player_counter_charges + 1,
				MAX_COUNTER_CHARGES
			)

			print("PLAYER COUNTER SUCCESSFUL: Gained one charge.")

	else:

		if player_counter_charges > 0:

			var stolen_charges: int = player_counter_charges

			opponent_counter_charges = min(
				opponent_counter_charges + stolen_charges,
				MAX_COUNTER_CHARGES
			)

			player_counter_charges = 0

			print("OPPONENT COUNTERED AN EMPOWERED ATTACK!")
			print("Opponent stole ", stolen_charges, " charges.")

		else:

			opponent_counter_charges = min(
				opponent_counter_charges + 1,
				MAX_COUNTER_CHARGES
			)

			print("OPPONENT COUNTER SUCCESSFUL: Gained one charge.")

	print("Player charges: ", player_counter_charges)
	print("Opponent charges: ", opponent_counter_charges)

	# No immediate damage is dealt by a successful Counter.


# --------------------------------------------------
# FAILED COUNTER
# --------------------------------------------------

func apply_failed_counter(player_is_countering: bool) -> void:

	# Failed Counter removes all charges and restricts
	# both Block and Counter for the following turn.

	if player_is_countering:

		player_counter_charges = 0

		player_block_locked = true
		player_counter_locked = true

		print("PLAYER COUNTER FAILED!")
		print("Player loses all charges.")
		print("Player can only Attack next turn.")

	else:

		opponent_counter_charges = 0

		opponent_block_locked = true
		opponent_counter_locked = true

		print("OPPONENT COUNTER FAILED!")
		print("Opponent loses all charges.")
		print("Opponent can only Attack next turn.")


# --------------------------------------------------
# DAMAGE APPLICATION
# --------------------------------------------------

func apply_damage_to_player(amount: int) -> void:

	player_hp -= amount
	player_hp = max(player_hp, 0)

	print("Player damage taken: ", amount)
	print("Player HP: ", player_hp)


func apply_damage_to_opponent(amount: int) -> void:

	opponent_hp -= amount
	opponent_hp = max(opponent_hp, 0)

	print("Opponent damage taken: ", amount)
	print("Opponent HP: ", opponent_hp)


# --------------------------------------------------
# BATTLE END
# --------------------------------------------------



func check_battle_end() -> void:

	print(
		"DEBUG BATTLE CHECK | Player HP: ",
		player_hp,
		" | Opponent HP: ",
		opponent_hp,
		" | Opponent: ",
		OpponentType.keys()[opponent_type]
	)

	# Prevent duplicate battle completion.
	if battle_over:
		return

	# Player defeated, including simultaneous knockout.
	if player_hp <= 0:

		battle_over = true

		if opponent_hp <= 0:
			print("Simultaneous Knockout.")
		else:
			print("Player defeated.")

		player_defeated.emit()
		return

	# Opponent defeated.
	if opponent_hp <= 0:

		battle_over = true

		if opponent_type == OpponentType.SHOGUN:

			print("Campaign completed! Player wins!")
			campaign_won.emit()

		else:

			print("Player wins encounter!")
			encounter_won.emit()


# --------------------------------------------------
# NEXT OPPONENT / STAGE
# --------------------------------------------------

func advance_to_next_opponent() -> bool:

	match opponent_type:

		OpponentType.GUARD:
			opponent_type = OpponentType.FORMER_PARTNER

		OpponentType.FORMER_PARTNER:
			opponent_type = OpponentType.SHOGUN

		OpponentType.SHOGUN:
			return false

	configure_opponent()

	opponent_hp = opponent_max_hp

	player_hp = min(
		player_hp + PLAYER_RECOVERY_PER_ENCOUNTER,
		PLAYER_MAX_HP
	)

	turn_count = 0

	# Reset Counter Charges.
	player_counter_charges = 0
	opponent_counter_charges = 0

	# Reset temporary action restrictions.
	player_block_locked = false
	player_counter_locked = false

	opponent_block_locked = false
	opponent_counter_locked = false

	# Reset legacy defence variables.
	player_defence_stacks = 0
	opponent_defence_stacks = 0

	shogun_attack_count = 0
	shogun_block_count = 0
	shogun_counter_count = 0

	battle_over = false

	print("Next encounter: ", OpponentType.keys()[opponent_type])
	print("Player recovered 30 HP, up to their maximum.")

	return true


# --------------------------------------------------
# SHOGUN ADAPTATION
# --------------------------------------------------

func get_most_used_player_action() -> int:

	if (
		shogun_attack_count > shogun_block_count
		and shogun_attack_count > shogun_counter_count
		and shogun_attack_count >= 2
	):
		return Action.ATTACK

	elif (
		shogun_block_count > shogun_attack_count
		and shogun_block_count > shogun_counter_count
		and shogun_block_count >= 2
	):
		return Action.BLOCK

	elif (
		shogun_counter_count > shogun_attack_count
		and shogun_counter_count > shogun_block_count
		and shogun_counter_count >= 2
	):
		return Action.COUNTER

	return -1


func get_shogun_adaptation_chance() -> float:

	var hp_ratio: float = float(opponent_hp) / float(opponent_max_hp)

	var adaptation_chance: float = 20.0 + 70.0 * hp_ratio

	return adaptation_chance


func choose_opponent_action() -> Action:

	# A restricted opponent must Attack.
	if (
		not is_opponent_action_available(Action.BLOCK)
		and not is_opponent_action_available(Action.COUNTER)
	):
		return Action.ATTACK

	if opponent_type == OpponentType.SHOGUN:
		return choose_shogun_action()

	return choose_weighted_opponent_action()


func choose_shogun_action() -> Action:

	var dominant_action: int = get_most_used_player_action()

	if dominant_action == -1:

		print("Shogun: No dominant player action identified.")
		return choose_weighted_opponent_action()

	print("Shogun identified: ", Action.keys()[dominant_action])

	var adaptation_roll: float = randf_range(0.0, 100.0)

	var adaptation_chance: float = get_shogun_adaptation_chance()

	print("Adaptation roll: ", adaptation_roll)
	print("Adaptation chance: ", adaptation_chance)

	if adaptation_roll <= adaptation_chance:

		print("Shogun successfully adapts!")

		if dominant_action == Action.ATTACK:

			if is_opponent_action_available(Action.COUNTER):
				return Action.COUNTER

		elif dominant_action == Action.BLOCK:

			return Action.ATTACK

		elif dominant_action == Action.COUNTER:

			if is_opponent_action_available(Action.BLOCK):
				return Action.BLOCK

	return choose_weighted_opponent_action()


# --------------------------------------------------
# WEIGHTED OPPONENT ACTION
# --------------------------------------------------

func choose_weighted_opponent_action() -> Action:

	# Only include actions currently available to the opponent.
	var total_weight: int = opponent_attack_weight

	if not opponent_block_locked:
		total_weight += opponent_block_weight

	if not opponent_counter_locked:
		total_weight += opponent_counter_weight

	if total_weight <= 0:
		return Action.ATTACK

	var roll: int = randi_range(1, total_weight)

	print("Weighted RNG roll: ", roll)

	if roll <= opponent_attack_weight:

		print("Weighted RNG selected ATTACK")
		return Action.ATTACK

	roll -= opponent_attack_weight

	if not opponent_block_locked:

		if roll <= opponent_block_weight:

			print("Weighted RNG selected BLOCK")
			return Action.BLOCK

		roll -= opponent_block_weight

	if not opponent_counter_locked:

		if roll <= opponent_counter_weight:

			print("Weighted RNG selected COUNTER")
			return Action.COUNTER

	return Action.ATTACK


# --------------------------------------------------
# PLAYER TURN
# --------------------------------------------------

func play_turn(player_action: Action) -> void:

	if not is_player_action_available(player_action):

		print("That action is unavailable this turn.")
		return

	var opponent_action: Action = choose_opponent_action()

	print(
		OpponentType.keys()[opponent_type],
		" selected action: ",
		Action.keys()[opponent_action]
	)

	resolve_turn(player_action, opponent_action)
