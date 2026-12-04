extends Node2D

func _ready() -> void:
	z_index = -10


func _draw() -> void:

	# =================================
	# NIGHT SKY
	# =================================

	draw_rect(
		Rect2(0, 0, 1152, 648),
		Color("#202A38")
	)

	draw_rect(
		Rect2(0, 0, 1152, 210),
		Color("#293542")
	)

	# Moon and subtle glow
	draw_circle(
		Vector2(930, 105),
		65,
		Color(0.75, 0.77, 0.74, 0.12)
	)

	draw_circle(
		Vector2(930, 105),
		43,
		Color("#D5CFB8")
	)

	# Clouds
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(80, 125),
			Vector2(155, 110),
			Vector2(225, 125),
			Vector2(275, 145),
			Vector2(90, 150)
		]),
		Color("#394653")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(700, 80),
			Vector2(780, 65),
			Vector2(850, 80),
			Vector2(900, 98),
			Vector2(720, 105)
		]),
		Color("#394653")
	)


	# =================================
	# DISTANT CASTLE SILHOUETTES
	# =================================

	draw_rect(
		Rect2(0, 300, 1152, 145),
		Color("#343D47")
	)

	# Left distant tower
	draw_rect(
		Rect2(100, 205, 115, 225),
		Color("#303943")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(75, 215),
			Vector2(120, 180),
			Vector2(195, 180),
			Vector2(240, 215)
		]),
		Color("#20262F")
	)

	# Right distant tower
	draw_rect(
		Rect2(935, 205, 115, 225),
		Color("#303943")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(910, 215),
			Vector2(955, 180),
			Vector2(1030, 180),
			Vector2(1075, 215)
		]),
		Color("#20262F")
	)


	# =================================
	# MAIN IMPERIAL KEEP
	# =================================

	# Main building
	draw_rect(
		Rect2(305, 205, 542, 235),
		Color("#292A30")
	)

	# Upper building
	draw_rect(
		Rect2(420, 135, 312, 110),
		Color("#34343A")
	)

	# Main roof
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(275, 210),
			Vector2(350, 178),
			Vector2(430, 125),
			Vector2(722, 125),
			Vector2(802, 178),
			Vector2(877, 210),
			Vector2(850, 223),
			Vector2(300, 223)
		]),
		Color("#17191F")
	)

	# Upper roof
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(390, 145),
			Vector2(440, 120),
			Vector2(480, 88),
			Vector2(670, 88),
			Vector2(715, 120),
			Vector2(762, 145),
			Vector2(735, 155),
			Vector2(415, 155)
		]),
		Color("#17191F")
	)

	# Roof edges
	draw_line(
		Vector2(285, 211),
		Vector2(867, 211),
		Color("#76613E"),
		3.0
	)

	draw_line(
		Vector2(400, 146),
		Vector2(752, 146),
		Color("#76613E"),
		2.0
	)

	# Central entrance
	draw_rect(
		Rect2(500, 290, 155, 150),
		Color("#17191F")
	)

	draw_rect(
		Rect2(512, 300, 63, 140),
		Color("#493B34")
	)

	draw_rect(
		Rect2(580, 300, 63, 140),
		Color("#493B34")
	)

	# Entrance dividing line
	draw_line(
		Vector2(578, 300),
		Vector2(578, 440),
		Color("#17191F"),
		3.0
	)

	# Small illuminated windows
	draw_rect(
		Rect2(365, 270, 42, 55),
		Color("#B18A50")
	)

	draw_rect(
		Rect2(745, 270, 42, 55),
		Color("#B18A50")
	)

	# Window frames
	draw_rect(
		Rect2(365, 270, 42, 6),
		Color("#17191F")
	)

	draw_rect(
		Rect2(745, 270, 42, 6),
		Color("#17191F")
	)


	# =================================
	# BURGUNDY BANNERS
	# =================================

	# Left banner pole
	draw_rect(
		Rect2(200, 225, 8, 225),
		Color("#76613E")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(208, 235),
			Vector2(270, 235),
			Vector2(270, 350),
			Vector2(239, 366),
			Vector2(208, 350)
		]),
		Color("#63373D")
	)

	# Gold banner symbol
	draw_circle(
		Vector2(239, 285),
		10,
		Color("#B89A56")
	)

	# Right banner pole
	draw_rect(
		Rect2(945, 225, 8, 225),
		Color("#76613E")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(953, 235),
			Vector2(1015, 235),
			Vector2(1015, 350),
			Vector2(984, 366),
			Vector2(953, 350)
		]),
		Color("#63373D")
	)

	# Gold banner symbol
	draw_circle(
		Vector2(984, 285),
		10,
		Color("#B89A56")
	)


	# =================================
	# COURTYARD
	# =================================

	draw_rect(
		Rect2(0, 430, 1152, 218),
		Color("#44454A")
	)

	# Central stone pathway
	draw_colored_polygon(
		PackedVector2Array([
			Vector2(420, 430),
			Vector2(730, 430),
			Vector2(950, 648),
			Vector2(200, 648)
		]),
		Color("#626067")
	)

	# Stone divisions
	draw_line(
		Vector2(410, 480),
		Vector2(740, 480),
		Color("#44454A"),
		2.0
	)

	draw_line(
		Vector2(340, 540),
		Vector2(810, 540),
		Color("#44454A"),
		2.0
	)

	draw_line(
		Vector2(265, 610),
		Vector2(890, 610),
		Color("#44454A"),
		2.0
	)


	# =================================
	# GOLDEN LANTERNS
	# =================================

	# Left lantern
	draw_rect(
		Rect2(95, 345, 30, 55),
		Color("#B89A56")
	)

	draw_rect(
		Rect2(88, 338, 44, 8),
		Color("#76613E")
	)

	draw_rect(
		Rect2(100, 400, 20, 35),
		Color("#76613E")
	)

	draw_circle(
		Vector2(110, 372),
		18,
		Color(0.95, 0.72, 0.32, 0.15)
	)

	# Right lantern
	draw_rect(
		Rect2(1025, 345, 30, 55),
		Color("#B89A56")
	)

	draw_rect(
		Rect2(1018, 338, 44, 8),
		Color("#76613E")
	)

	draw_rect(
		Rect2(1030, 400, 20, 35),
		Color("#76613E")
	)

	draw_circle(
		Vector2(1040, 372),
		18,
		Color(0.95, 0.72, 0.32, 0.15)
	)


	# =================================
	# COURTYARD DETAILS
	# =================================

	# Small stone details
	draw_circle(Vector2(130, 550), 4, Color("#77747A"))
	draw_circle(Vector2(1020, 575), 4, Color("#77747A"))

	# Decorative ground lines
	draw_line(
		Vector2(35, 455),
		Vector2(220, 455),
		Color("#56555B"),
		2.0
	)

	draw_line(
		Vector2(930, 455),
		Vector2(1115, 455),
		Color("#56555B"),
		2.0
	)
