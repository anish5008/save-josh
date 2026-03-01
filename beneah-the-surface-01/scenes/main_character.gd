extends CharacterBody2D

const SPEED = 400.0
const JUMP_VELOCITY = -900.0

@onready var sprite_2d = $Sprite2D

# This creates the "slot" in the Inspector
@export var win_label : Label

func _physics_process(delta: float) -> void:
	# Gravity & Jump
	if not is_on_floor():
		velocity += get_gravity() * delta
		sprite_2d.animation = "jumping"
	
	if Input.is_action_just_pressed("center") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Movement
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		sprite_2d.flip_h = direction < 0
		if is_on_floor(): sprite_2d.animation = "running"
	else:
		velocity.x = move_toward(velocity.x, 0, 12)
		if is_on_floor(): sprite_2d.animation = "default"

	move_and_slide()

# Trigger Logic
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == self:
		# If you dragged the label into the slot in the Inspector:
		if win_label != null:
			win_label.visible = true
			win_label.text = "We Just Saved You 😼😼😼"
			set_physics_process(false) 
			await get_tree().create_timer(3.0).timeout
			get_tree().change_scene_to_file("res://main.tscn")
		else:
			# If the slot is empty (Level 1):
			get_tree().change_scene_to_file("res://main2.tscn")
