extends TileMapLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scale = Vector2(1,1) * LevelGrid.SCALE_FACTOR;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
