# Centralized particle effect helper (static utility)
#
# All particle spawning goes through these functions. Callers provide
# the parent node directly (typically the Level node) so particles persist
# after the emitter is freed. For example, death particles linger after
# the mob is queue_free()'d.
#
# The auto-free timer uses lifetime + 0.1s as a safety margin since
# CPUParticles2D doesn't auto-free when emission completes.
class_name FX

# the grass on top of the ground. grounds.gd draws with it and the
# footstep and jump/landing dust is tinted with it, so they always match.
const GRASS_COLOR := Color(0.651, 0.890, 0.631, 1)


static func spawn_particles(scene: PackedScene, pos: Vector2, parent: Node, rot: float = 0.0) -> void:
	if not parent:
		push_warning("FX.spawn_particles: no parent node provided")
		return
	var particles := scene.instantiate() as CPUParticles2D
	particles.global_position = pos
	if rot != 0.0:
		particles.direction = Vector2.from_angle(rot)
	particles.emitting = true
	parent.add_child(particles)
	parent.get_tree().create_timer(particles.lifetime + 0.1, false).timeout.connect(particles.queue_free)


static func spawn_particles_colored(scene: PackedScene, pos: Vector2, parent: Node, color: Color, rot: float = 0.0) -> void:
	if not parent:
		push_warning("FX.spawn_particles_colored: no parent node provided")
		return
	var particles := scene.instantiate() as CPUParticles2D
	particles.global_position = pos
	if rot != 0.0:
		particles.direction = Vector2.from_angle(rot)
	particles.color = color
	particles.emitting = true
	parent.add_child(particles)
	parent.get_tree().create_timer(particles.lifetime + 0.1, false).timeout.connect(particles.queue_free)
