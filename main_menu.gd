
extends Control

# Main menu nodes
@onready var menu_column: VBoxContainer = $CenterContainer/MenuColumn

# Menu buttons
@onready var new_game_button: Button = $CenterContainer/MenuColumn/NewGameButton
@onready var controls_button: Button = $CenterContainer/MenuColumn/ControlsButton
@onready var credits_button: Button = $CenterContainer/MenuColumn/CreditsButton

# Panels
@onready var controls_panel: PanelContainer = $ControlsPanel
@onready var credits_panel: PanelContainer = $CreditsPanel

# Back buttons
@onready var controls_back_button: Button = $ControlsPanel/VBoxContainer/BackButton
@onready var credits_back_button: Button = $CreditsPanel/VBoxContainer/BackButton


func _ready() -> void:
	# Hide both panels when the menu loads
	controls_panel.hide()
	credits_panel.hide()

	# Connect menu buttons
	new_game_button.pressed.connect(_on_new_game_pressed)
	controls_button.pressed.connect(_on_controls_pressed)
	credits_button.pressed.connect(_on_credits_pressed)

	# Connect Back buttons
	controls_back_button.pressed.connect(_on_back_pressed)
	credits_back_button.pressed.connect(_on_back_pressed)


func _on_new_game_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/opening_cutscene.tscn")


func _on_controls_pressed() -> void:
	menu_column.hide()
	controls_panel.show()


func _on_credits_pressed() -> void:
	menu_column.hide()
	credits_panel.show()


func _on_back_pressed() -> void:
	controls_panel.hide()
	credits_panel.hide()
	menu_column.show()
