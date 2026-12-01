extends Node2D

var pos := Vector2(360, 640)
var score := 0
var best := 0

func _ready():
	randomize()
	if FileAccess.file_exists("user://best.txt"):
		best = int(FileAccess.get_file_as_string("user://best.txt"))
	_move()

func _move():
	pos = Vector2(randf_range(100, 620), randf_range(200, 1100))
	queue_redraw()

func _input(e):
	if e is InputEventScreenTouch and e.pressed:
		if e.position.distance_to(pos) < 70:
			score += 1
			if score > best:
				best = score
				var f = FileAccess.open("user://best.txt", FileAccess.WRITE)
				f.store_string(str(best))
			_move()
		else:
			score = 0
			queue_redraw()

func _draw():
	draw_circle(pos, 60, Color.ORANGE)
	draw_string(ThemeDB.fallback_font, Vector2(20, 60),
		"Ball: %d   Rekord: %d" % [score, best],
		HORIZONTAL_ALIGNMENT_LEFT, -1, 40)
