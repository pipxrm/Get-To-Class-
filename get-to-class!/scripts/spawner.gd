extends Node2D

const door = preload("res://scenes/door.tscn")
const locker = preload("res://scenes/locker.tscn")

var remaininglockers = 0
var nextisdoor = false

func _ready():
	$Timer.start()

func _on_timer_timeout() -> void:
	spawnobject()
	
	if remaininglockers>0:
		$Timer.wait_time = 0.24
	else:
		$Timer.wait_time = randf_range(0.4, 2)
	
	$Timer.start()

func spawnobject():
	if remaininglockers > 0:
		spawnscene(locker)
		remaininglockers -=1
	
	elif nextisdoor:
		spawnscene(door)
		nextisdoor = false
	
	else:
		remaininglockers = randi_range(1,8)
		nextisdoor=true
		spawnobject()

func spawnscene(scene):
	var newobject = scene.instantiate()
	add_child(newobject)
	
	newobject.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	newobject.z_index = -3
	newobject.scale=Vector2(5.0, 5.0)
	newobject.position=Vector2(1200,130)
	print("Spawned: ", newobject.name, " at ", newobject.position)
	print("Script: ", newobject.get_script())
