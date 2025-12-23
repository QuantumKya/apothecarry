extends CharacterBody2D

@export var level_position: Vector2i;

func _ready() -> void:
	position = level_position * LevelGrid.TILESIZE;
	scale = Vector2(1,1) * LevelGrid.SCALE_FACTOR;

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Move Left"): move(Vector2i.LEFT);
	if event.is_action_pressed("Move Right"): move(Vector2i.RIGHT);
	if event.is_action_pressed("Move Up"): pass

func _draw() -> void:
	draw_circle($CollisionCheck.position + $CollisionCheck.target_position, 5, Color.RED);

func move(dir):
	if not $Timer.is_stopped(): return;
	
	$CollisionCheck.target_position = Vector2(dir) * 32;
	if $CollisionCheck.is_colliding(): return;
	
	
	
	var change = Vector2(dir)*LevelGrid.TILESIZE;
	var tween = create_tween();
	tween.tween_property($Sprite2D, "scale", Vector2(0.8,1.2), 0.05);
	tween.tween_property($Sprite2D, "scale", Vector2(1,1), 0.05);
	
	level_position += dir;
	position += change;
	
	$Timer.start();
