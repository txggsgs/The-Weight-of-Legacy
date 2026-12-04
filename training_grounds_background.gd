extends Node2D

func _ready() -> void:
	z_index = -10


func _draw() -> void:

	# =================================
	# SKY
	# =================================

	draw_rect(
		Rect2(0, 0, 1152, 648),
		Color("#C4A58C")
	)

	draw_rect(
		Rect2(0, 0, 1152, 200),
		Color("#D5B69A")
	)

	# Distant clouds
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(80, 115),
			Vector2(155, 100),
			Vector2(230, 112),
			Vector2(270, 130),
			Vector2(95, 137)
		]),
		Color("#E2C6A8")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(760, 95),
			Vector2(850, 83),
			Vector2(930, 100),
			Vector2(1000, 117),
			Vector2(780, 125)
		]),
		Color("#E2C6A8")
	)


	# =================================
	# DISTANT HILLS
	# =================================

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(0, 350),
			Vector2(160, 260),
			Vector2(320, 330),
			Vector2(480, 245),
			Vector2(650, 330),
			Vector2(850, 260),
			Vector2(1000, 330),
			Vector2(1152, 260),
			Vector2(1152, 440),
			Vector2(0, 440)
		]),
		Color("#9A9477")
	)


	# =================================
	# DISTANT TREES
	# =================================

	# Left trees
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(20, 405),
			Vector2(85, 285),
			Vector2(150, 405)
		]),
		Color("#58674B")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(100, 405),
			Vector2(165, 310),
			Vector2(230, 405)
		]),
		Color("#68734F")
	)

	# Right trees
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(950, 405),
			Vector2(1015, 285),
			Vector2(1080, 405)
		]),
		Color("#58674B")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(1030, 405),
			Vector2(1090, 315),
			Vector2(1150, 405)
		]),
		Color("#68734F")
	)


	# =================================
	# OLD DOJO
	# =================================

	# Building walls
	draw_rect(
		Rect2(330, 250, 492, 175),
		Color("#977553")
	)

	# Dark interior shadow
	draw_rect(
		Rect2(345, 265, 462, 160),
		Color("#795D47")
	)

	# Main wooden doorway
	draw_rect(
		Rect2(510, 280, 130, 145),
		Color("#40372F")
	)

	draw_rect(
		Rect2(520, 290, 55, 135),
		Color("#604633")
	)

	draw_rect(
		Rect2(580, 290, 50, 135),
		Color("#604633")
	)

	# Door dividing line
	draw_line(
		Vector2(575, 290),
		Vector2(575, 425),
		Color("#302A25"),
		3.0
	)

	# Wooden roof
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(255, 250),
			Vector2(320, 215),
			Vector2(380, 165),
			Vector2(770, 165),
			Vector2(835, 215),
			Vector2(900, 250),
			Vector2(865, 260),
			Vector2(290, 260)
		]),
		Color("#393A35")
	)

	# Roof wooden edge
	draw_line(
		Vector2(270, 247),
		Vector2(885, 247),
		Color("#73523C"),
		8.0
	)

	# Roof details
	draw_line(
		Vector2(380, 184),
		Vector2(770, 184),
		Color("#555349"),
		4.0
	)

	# Wooden pillars
	draw_rect(
		Rect2(340, 250, 18, 175),
		Color("#543F30")
	)

	draw_rect(
		Rect2(450, 250, 15, 175),
		Color("#543F30")
	)

	draw_rect(
		Rect2(685, 250, 15, 175),
		Color("#543F30")
	)

	draw_rect(
		Rect2(795, 250, 18, 175),
		Color("#543F30")
	)

	# Horizontal wooden beam
	draw_rect(
		Rect2(330, 255, 492, 12),
		Color("#B18A5F")
	)


	# =================================
	# TRAINING AREA
	# =================================

	# Left wooden training post
	draw_rect(
		Rect2(115, 350, 14, 100),
		Color("#624832")
	)

	draw_rect(
		Rect2(80, 365, 85, 10),
		Color("#79583A")
	)

	# Right wooden training post
	draw_rect(
		Rect2(1010, 350, 14, 100),
		Color("#624832")
	)

	draw_rect(
		Rect2(975, 365, 85, 10),
		Color("#79583A")
	)

	# Faded wooden fence - left
	draw_rect(
		Rect2(0, 385, 250, 12),
		Color("#795B40")
	)

	draw_rect(
		Rect2(0, 420, 250, 10),
		Color("#795B40")
	)

	# Fence posts
	draw_rect(
		Rect2(35, 375, 12, 65),
		Color("#604832")
	)

	draw_rect(
		Rect2(190, 375, 12, 65),
		Color("#604832")
	)

	# Faded wooden fence - right
	draw_rect(
		Rect2(900, 385, 252, 12),
		Color("#795B40")
	)

	draw_rect(
		Rect2(900, 420, 252, 10),
		Color("#795B40")
	)

	draw_rect(
		Rect2(930, 375, 12, 65),
		Color("#604832")
	)

	draw_rect(
		Rect2(1100, 375, 12, 65),
		Color("#604832")
	)


	# =================================
	# COURTYARD FLOOR
	# =================================

	draw_rect(
		Rect2(0, 430, 1152, 218),
		Color("#77705D")
	)

	# Stone courtyard pathway
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(420, 430),
			Vector2(730, 430),
			Vector2(950, 648),
			Vector2(200, 648)
		]),
		Color("#918875")
	)

	# Stone divisions
	draw_line(
		Vector2(410, 480),
		Vector2(740, 480),
		Color("#716D60"),
		2.0
	)

	draw_line(
		Vector2(340, 540),
		Vector2(810, 540),
		Color("#716D60"),
		2.0
	)

	draw_line(
		Vector2(265, 610),
		Vector2(890, 610),
		Color("#716D60"),
		2.0
	)


	# =================================
	# AUTUMN LEAVES
	# =================================

	draw_circle(Vector2(90, 555), 5, Color("#A75F42"))
	draw_circle(Vector2(155, 595), 4, Color("#B97850"))
	draw_circle(Vector2(220, 480), 5, Color("#A75F42"))

	draw_circle(Vector2(920, 570), 5, Color("#A75F42"))
	draw_circle(Vector2(1010, 610), 4, Color("#B97850"))
	draw_circle(Vector2(1080, 500), 5, Color("#A75F42"))

	# Small grass details
	draw_line(
		Vector2(55, 520),
		Vector2(65, 505),
		Color("#89906B"),
		3.0
	)

	draw_line(
		Vector2(65, 520),
		Vector2(78, 506),
		Color("#89906B"),
		3.0
	)

	draw_line(
		Vector2(1060, 540),
		Vector2(1070, 522),
		Color("#89906B"),
		3.0
	)
