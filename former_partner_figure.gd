extends Node2D

func _draw() -> void:

	# Colours
	var body_color: Color = Color("#B96F50")
	var hair_color: Color = Color("#352A28")
	var headband_color: Color = Color("#96705A")
	var eye_color: Color = Color("#F5EBDD")
	var pupil_color: Color = Color("#202630")

	# Body
	draw_circle(Vector2(0, 0), 50, body_color)

	# Messy hair around the top of the head
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-43, -29),
			Vector2(-45, -41),
			Vector2(-35, -51),
			Vector2(-19, -56),
			Vector2(0, -55),
			Vector2(20, -50),
			Vector2(36, -42),
			Vector2(44, -30),
			Vector2(36, -27),
			Vector2(24, -35),
			Vector2(7, -39),
			Vector2(-12, -38),
			Vector2(-29, -32)
		]),
		hair_color
	)

	# Loose headband trailing behind
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(34, -30),
			Vector2(47, -31),
			Vector2(56, -38),
			Vector2(53, -28),
			Vector2(45, -21),
			Vector2(35, -24)
		]),
		headband_color
	)

	# Wider headband
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-41, -34),
			Vector2(-35, -41),
			Vector2(-17, -44),
			Vector2(3, -42),
			Vector2(22, -38),
			Vector2(40, -30),
			Vector2(36, -24),
			Vector2(17, -31),
			Vector2(-4, -34),
			Vector2(-23, -32),
			Vector2(-37, -26)
		]),
		headband_color
	)

	# Eyes
	draw_circle(Vector2(-32, -8), 8, eye_color)
	draw_circle(Vector2(-4, -8), 8, eye_color)

	# Pupils
	draw_circle(Vector2(-35, -8), 3, pupil_color)
	draw_circle(Vector2(-7, -8), 3, pupil_color)

	# Sympathetic eyebrows
	draw_line(
		Vector2(-42, -23),
		Vector2(-24, -28),
		hair_color,
		3.0
	)

	draw_line(
		Vector2(-13, -28),
		Vector2(5, -23),
		hair_color,
		3.0
	)

	# Soft, neutral mouth
	draw_line(
		Vector2(-24, 18),
		Vector2(-12, 18),
		hair_color,
		2.0
	)
