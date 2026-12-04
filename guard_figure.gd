extends Node2D

func _draw() -> void:

	# Colours
	var body_color: Color = Color("#78836C")
	var helmet_color: Color = Color("#34383A")
	var helmet_trim: Color = Color("#A3A08A")
	var eye_color: Color = Color("#F5EBDD")
	var pupil_color: Color = Color("#202630")

	# Body
	draw_circle(Vector2(0, 0), 50, body_color)

	# Helmet side guards
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-38, -31),
			Vector2(-47, -25),
			Vector2(-45, -7),
			Vector2(-37, -2),
			Vector2(-33, -17)
		]),
		helmet_color
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(38, -31),
			Vector2(47, -25),
			Vector2(45, -7),
			Vector2(37, -2),
			Vector2(33, -17)
		]),
		helmet_color
	)

	# Main helmet dome
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-42, -29),
			Vector2(-41, -43),
			Vector2(-33, -53),
			Vector2(-20, -60),
			Vector2(0, -64),
			Vector2(20, -60),
			Vector2(33, -53),
			Vector2(41, -43),
			Vector2(42, -29)
		]),
		helmet_color
	)

	# Helmet brim
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-47, -30),
			Vector2(-43, -35),
			Vector2(43, -35),
			Vector2(47, -30),
			Vector2(42, -25),
			Vector2(-42, -25)
		]),
		helmet_color
	)

	# Metal trim along the brim
	draw_line(
		Vector2(-43, -30),
		Vector2(43, -30),
		helmet_trim,
		2.0
	)

	# Central helmet ridge
	draw_line(
		Vector2(0, -60),
		Vector2(0, -36),
		helmet_trim,
		2.0
	)

	# Eyes
	draw_circle(Vector2(-32, -8), 7, eye_color)
	draw_circle(Vector2(-4, -8), 7, eye_color)

	# Pupils
	draw_circle(Vector2(-35, -7), 3, pupil_color)
	draw_circle(Vector2(-7, -7), 3, pupil_color)

	# Angry eyebrows
	draw_line(
		Vector2(-43, -23),
		Vector2(-24, -15),
		helmet_color,
		4.0
	)

	draw_line(
		Vector2(5, -23),
		Vector2(-13, -15),
		helmet_color,
		4.0
	)

	# Frowning mouth
		# Stern frowning mouth
	draw_line(
		Vector2(-24, 18),
		Vector2(-18, 15),
		helmet_color,
		2.5
	)

	draw_line(
		Vector2(-18, 15),
		Vector2(-12, 18),
		helmet_color,
		2.5
	)
