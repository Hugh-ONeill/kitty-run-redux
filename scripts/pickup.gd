# Powerup pickup -- dropped by enemies, collected by the player
#
# Pickups use Area2D for overlap detection (no physics response needed).
# They simulate their own gravity and ground collision using a manual
# raycast rather than a physics body. This avoids issues with pickups
# getting stuck in terrain or interacting with other physics objects.
#
# Lifecycle: spawn with upward velocity -> fall with gravity -> land on
# ground -> hover in place with bob animation -> blink warning -> despawn.
#
# The ground detection uses a direct space state raycast. This is more
# efficient than adding a CollisionShape2D + physics body for a simple
# "fall until you hit the floor" behavior.
#
# Pickups also scroll with the ground (the world is an infinite runner)
# and clean themselves up when they fall off the left edge.
class_name Pickup
extends Area2D

enum Type { HEALTH, SHIELD, GIANT_BULLET, RAPID_FIRE, EXTRA_JUMP }

# color per type -- used by the pickup's visual and the HUD display
const COLORS := {
	Type.HEALTH: Color("#f38ba8"),
	Type.SHIELD: Color("#89b4fa"),
	Type.GIANT_BULLET: Color("#fab387"),
	Type.RAPID_FIRE: Color("#f9e2af"),
	Type.EXTRA_JUMP: Color("#a6e3a1"),
}

const TEX_HEALTH := preload("res://assets/general/health_pack.png")
const TEX_SHIELD := preload("res://assets/general/shield.png")
const TEX_POWERUP := preload("res://assets/general/powerup_blank.png")

const TEXTURES := {
	Type.HEALTH: TEX_HEALTH,
	Type.SHIELD: TEX_SHIELD,
	Type.GIANT_BULLET: TEX_POWERUP,
	Type.RAPID_FIRE: TEX_POWERUP,
	Type.EXTRA_JUMP: TEX_POWERUP,
}

const POWERUP_BURST: PackedScene = preload("res://scenes/powerup_burst.tscn")
const GRAVITY := 400.0
# total time before the pickup disappears
const DESPAWN_TIME := 6.0
# when to start blinking (warning that it's about to vanish)
const BLINK_START := 4.0
# how high above the ground surface the pickup hovers
const HOVER_HEIGHT := 12.0

# set by the mob before adding to the tree
var type: Type = Type.HEALTH
# initial upward velocity so pickups "pop" out of the enemy
var velocity_y: float = -60.0
var on_ground: bool = false
# set when kitty overlaps -- triggers attract phase instead of instant collection
var _attract_target: Kitty = null

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	# assign the correct sprite for this pickup type
	sprite.texture = TEXTURES[type]
	sprite.scale = Vector2(0.375, 0.375)
	# powerup_blank types get tinted to their pickup color
	if type in [Type.GIANT_BULLET, Type.RAPID_FIRE, Type.EXTRA_JUMP]:
		sprite.modulate = COLORS[type]
	# looping bob animation: gentle up-and-down float using sine easing
	var bob := create_tween().set_loops()
	bob.tween_property(sprite, "position:y", -2.0, 0.4).set_trans(Tween.TRANS_SINE)
	bob.tween_property(sprite, "position:y", 2.0, 0.4).set_trans(Tween.TRANS_SINE)
	# start blinking before despawn so the player knows it's about to vanish
	# process_always = false: these count game time, so they stop in the pause menu
	get_tree().create_timer(BLINK_START, false).timeout.connect(_start_blink)
	# hard despawn after full duration
	get_tree().create_timer(DESPAWN_TIME, false).timeout.connect(queue_free)


func _physics_process(delta: float) -> void:
	# -------------------- Magnet Pull-in --------------------
	# once kitty overlaps, fly toward her then collect on arrival
	if _attract_target:
		global_position = global_position.lerp(_attract_target.global_position, 0.3)
		if global_position.distance_to(_attract_target.global_position) < 4.0:
			FX.spawn_particles_colored(POWERUP_BURST, global_position, _attract_target.get_parent(), COLORS[type])
			_attract_target.collect_powerup(type)
			queue_free()
		return
	# -------------------- Ground Scrolling --------------------
	# pickups scroll with the ground so they don't float in place
	# while the world moves underneath them
	var level := get_parent()
	if level and "grounds" in level:
		position.x -= 2 * level.grounds.speed * delta
	# clean up if scrolled off the left edge
	if position.x < -32:
		queue_free()
		return
	# once on the ground, stop simulating
	if on_ground:
		return
	# -------------------- Gravity Simulation --------------------
	velocity_y += GRAVITY * delta
	var move_y := velocity_y * delta
	# raycast downward to find the ground surface.
	# using direct space state avoids needing a physics body on the pickup.
	var space := get_world_2d().direct_space_state
	if space:
		var from := global_position
		var to := Vector2(global_position.x, global_position.y + move_y + 4.0)
		var query := PhysicsRayQueryParameters2D.create(from, to)
		var result := space.intersect_ray(query)
		if result and result.collider is Grounds:
			# snap to hover height above the ground
			global_position.y = result.position.y - HOVER_HEIGHT
			velocity_y = 0.0
			on_ground = true
			return
	position.y += move_y
	# fell off the bottom of the screen -- clean up
	if position.y > 300:
		queue_free()


func _start_blink() -> void:
	# rapid alpha flicker warns the player the pickup is about to vanish
	var blink := create_tween().set_loops()
	blink.tween_property(sprite, "modulate:a", 0.2, 0.1)
	blink.tween_property(sprite, "modulate:a", 1.0, 0.1)


# connected to the Area2D's body_entered signal in the editor
func _on_body_entered(body: Node2D) -> void:
	if body is Kitty:
		_attract_target = body
		# stop interacting with anything else during pull-in
		set_deferred("monitoring", false)
