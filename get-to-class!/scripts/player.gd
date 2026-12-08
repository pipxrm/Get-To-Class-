extends CharacterBody2D


const speed = 300.0

var lanes = [145, 260, 375, 490]
var currentlane =2

@onready var animated_sprite = $AnimatedSprite2D

func _ready()-> void:
	position.y=lanes[currentlane]
	scale=Vector2(0.75, 0.75)
	animated_sprite.play("walk")
func _process(delta: float)-> void:
	if Input.is_action_just_pressed("left"):
		currentlane = max(currentlane -1,0)
	if Input.is_action_just_pressed("right"):
		currentlane = min(currentlane + 1, lanes.size() -1)
	position.y=move_toward(position.y,lanes[currentlane],speed*delta)
