extends Node

enum LevelObject {
	GROUND,
};

var map: Dictionary[Vector2, LevelObject] = {};
var width: int = 18;
var height: int = 10;

@onready var WINDOW_WIDTH: int = get_window().size.x;
@onready var WINDOW_HEIGHT: int = get_window().size.y;
@onready var SCALE_FACTOR: float = float(WINDOW_WIDTH) / float(32*width);
@onready var TILESIZE: float = 32*SCALE_FACTOR;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(width):
		for j in range(height):
			map.set(Vector2(i, j), LevelObject.GROUND);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func get_level_position(pos) -> Vector2i:
	var x: int = floor(pos.x / TILESIZE);
	var y: int = floor(pos.y / TILESIZE);
	return Vector2i(x, y);
