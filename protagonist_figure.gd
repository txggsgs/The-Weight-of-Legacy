extends Node2D

func _draw() -> void:

	# Colour palette
	var body_color: Color = Color("#E6A15C")
	var hair_color: Color = Color("#29252A")
	var headband_color: Color = Color("#793D36")
	var eye_color: Color = Color("#F5EBDD")
	var pupil_color: Color = Color("#202630")

	# Topknot (behind the body)
	draw_circle(Vector2(-8, -48), 12, hair_color)

	# Body
	draw_circle(Vector2(0, 0), 50, body_color)

	# Headband trailing end
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-37, -35),
			Vector2(-50, -29),
			Vector2(-57, -35),
			Vector2(-42, -43)
		]),
		headband_color
	)

	# Main headband
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-42, -29),
			Vector2(-38, -38),
			Vector2(-22, -44),
			Vector2(0, -47),
			Vector2(22, -44),
			Vector2(38, -38),
			Vector2(42, -29),
			Vector2(35, -24),
			Vector2(19, -31),
			Vector2(0, -34),
			Vector2(-19, -31),
			Vector2(-35, -24)
		]),
		headband_color
	)

	# Eyes
	draw_circle(Vector2(3, -7), 9, eye_color)
	draw_circle(Vector2(30, -7), 9, eye_color)

	# Pupils
	draw_circle(Vector2(6, -7), 4, pupil_color)
	draw_circle(Vector2(33, -7), 4, pupil_color)

	# Focused eyebrows
	draw_line(
		Vector2(-6, -23),
		Vector2(12, -25),
		hair_color,
		3.0
	)

	draw_line(
		Vector2(22, -25),
		Vector2(40, -23),
		hair_color,
		3.0
	)

	# Neutral mouth
	draw_line(
		Vector2(14, 18),
		Vector2(23, 18),
		hair_color,
		2.5
	)
