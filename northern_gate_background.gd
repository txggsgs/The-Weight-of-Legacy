extends Node2D

func _ready() -> void:
	z_index = -10


func _draw() -> void:

	# SKY
	draw_rect(
		Rect2(0, 0, 1152, 648),
		Color("#9EADB4")
	)

	draw_rect(
		Rect2(0, 0, 1152, 190),
		Color("#8499A5")
	)

	# DISTANT CLOUDS
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(90, 125),
			Vector2(190, 112),
			Vector2(255, 125),
			Vector2(330, 118),
			Vector2(365, 136),
			Vector2(90, 145)
		]),
		Color("#B9C4C7")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(760, 100),
			Vector2(850, 88),
			Vector2(920, 105),
			Vector2(1000, 98),
			Vector2(1070, 118),
			Vector2(760, 125)
		]),
		Color("#B9C4C7")
	)

	# DISTANT MOUNTAINS
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(0, 350),
			Vector2(140, 245),
			Vector2(260, 315),
			Vector2(430, 205),
			Vector2(610, 325),
			Vector2(790, 220),
			Vector2(960, 305),
			Vector2(1080, 235),
			Vector2(1152, 285),
			Vector2(1152, 440),
			Vector2(0, 440)
		]),
		Color("#718894")
	)

	# NEARER MOUNTAIN LAYER
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(0, 370),
			Vector2(180, 305),
			Vector2(340, 365),
			Vector2(500, 270),
			Vector2(690, 365),
			Vector2(880, 290),
			Vector2(1030, 365),
			Vector2(1152, 310),
			Vector2(1152, 450),
			Vector2(0, 450)
		]),
		Color("#607985")
	)

	# MIST
	draw_rect(
		Rect2(0, 350, 1152, 55),
		Color(0.79, 0.84, 0.85, 0.35)
	)

	# GROUND
	draw_rect(
		Rect2(0, 420, 1152, 228),
		Color("#626D69")
	)

	# DISTANT PINE TREES - LEFT
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(75, 430),
			Vector2(105, 275),
			Vector2(135, 430)
		]),
		Color("#344D4D")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(30, 430),
			Vector2(65, 325),
			Vector2(100, 430)
		]),
		Color("#3D5855")
	)

	# DISTANT PINE TREES - RIGHT
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(1000, 430),
			Vector2(1035, 285),
			Vector2(1070, 430)
		]),
		Color("#344D4D")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(1060, 430),
			Vector2(1090, 330),
			Vector2(1120, 430)
		]),
		Color("#3D5855")
	)

	# WOODEN GATE - SUPPORT PILLARS
	draw_rect(
		Rect2(350, 220, 42, 250),
		Color("#60483A")
	)

	draw_rect(
		Rect2(760, 220, 42, 250),
		Color("#60483A")
	)

	# GATE ROOF
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(250, 205),
			Vector2(290, 174),
			Vector2(862, 174),
			Vector2(902, 205),
			Vector2(865, 215),
			Vector2(287, 215)
		]),
		Color("#343A3B")
	)

	# GATE HORIZONTAL BEAM
	draw_rect(
		Rect2(300, 213, 552, 28),
		Color("#795640")
	)

	# LOWER BEAM
	draw_rect(
		Rect2(330, 250, 492, 15),
		Color("#503D32")
	)

	# PILLAR DETAILS
	draw_rect(
		Rect2(350, 225, 42, 12),
		Color("#96704C")
	)

	draw_rect(
		Rect2(760, 225, 42, 12),
		Color("#96704C")
	)

	# CENTRAL STONE PATH
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(445, 420),
			Vector2(707, 420),
			Vector2(950, 648),
			Vector2(202, 648)
		]),
		Color("#858782")
	)

	# PATH STONE SEAMS
	draw_line(
		Vector2(445, 475),
		Vector2(707, 475),
		Color("#686F6C"),
		2.0
	)

	draw_line(
		Vector2(365, 545),
		Vector2(787, 545),
		Color("#686F6C"),
		2.0
	)

	draw_line(
		Vector2(270, 610),
		Vector2(882, 610),
		Color("#686F6C"),
		2.0
	)

	# SMALL GRASS DETAILS
	draw_line(
		Vector2(100, 510),
		Vector2(108, 492),
		Color("#849078"),
		3.0
	)

	draw_line(
		Vector2(108, 510),
		Vector2(120, 493),
		Color("#849078"),
		3.0
	)

	draw_line(
		Vector2(1050, 530),
		Vector2(1060, 510),
		Color("#849078"),
		3.0
	)

	draw_line(
		Vector2(1060, 530),
		Vector2(1075, 512),
		Color("#849078"),
		3.0
	)
