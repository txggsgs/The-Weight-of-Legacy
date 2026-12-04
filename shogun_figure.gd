extends Node2D

func _ready() -> void:
	scale.x = -1
	
func _draw() -> void:

	# Colour palette
	var body_color: Color = Color("#45434A")
	var helmet_color: Color = Color("#24252B")
	var gold_color: Color = Color("#B89A56")
	var burgundy_color: Color = Color("#63373D")
	var eye_color: Color = Color("#F5EBDD")
	var pupil_color: Color = Color("#202630")

	# Body
	draw_circle(Vector2(0, 0), 50, body_color)

	# Left helmet side guard
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-38, -29),
			Vector2(-47, -25),
			Vector2(-47, 0),
			Vector2(-39, 12),
			Vector2(-33, -13)
		]),
		burgundy_color
	)

	# Right helmet side guard
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(38, -29),
			Vector2(47, -25),
			Vector2(47, 0),
			Vector2(39, 12),
			Vector2(33, -13)
		]),
		burgundy_color
	)

	# Main helmet dome
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-43, -29),
			Vector2(-42, -44),
			Vector2(-33, -54),
			Vector2(-19, -62),
			Vector2(0, -65),
			Vector2(19, -62),
			Vector2(33, -54),
			Vector2(42, -44),
			Vector2(43, -29)
		]),
		helmet_color
	)

	# Helmet brim
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-49, -29),
			Vector2(-45, -35),
			Vector2(45, -35),
			Vector2(49, -29),
			Vector2(43, -25),
			Vector2(-43, -25)
		]),
		helmet_color
	)

	# Gold helmet trim
	draw_line(
		Vector2(-44, -30),
		Vector2(44, -30),
		gold_color,
		2.5
	)

	# Central helmet ridge
	draw_line(
		Vector2(0, -62),
		Vector2(0, -37),
		gold_color,
		2.0
	)

	# Symmetrical golden helmet crest
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(0, -82),
			Vector2(12, -69),
			Vector2(9, -59),
			Vector2(0, -53),
			Vector2(-9, -59),
			Vector2(-12, -69)
		]),
		gold_color
	)

	# Burgundy helmet details
	draw_circle(Vector2(-36, -29), 2.5, burgundy_color)
	draw_circle(Vector2(36, -29), 2.5, burgundy_color)

	# Eyes
	draw_circle(Vector2(3, -7), 8, eye_color)
	draw_circle(Vector2(30, -7), 8, eye_color)

	# Pupils
	draw_circle(Vector2(6, -7), 3.5, pupil_color)
	draw_circle(Vector2(33, -7), 3.5, pupil_color)

	# Straight, rigid eyebrows
	draw_line(
		Vector2(-6, -22),
		Vector2(13, -22),
		helmet_color,
		3.5
	)

	draw_line(
		Vector2(21, -22),
		Vector2(40, -22),
		helmet_color,
		3.5
	)

	# Expressionless mouth
	draw_line(
		Vector2(14, 18),
		Vector2(23, 18),
		helmet_color,
		2.5
	)
