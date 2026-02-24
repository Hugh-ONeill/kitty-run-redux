# Centralized particle effect helper (static utility)
#
# All particle spawning goes through this single function. Callers provide
# the parent node directly (typically the Level node) so particles persist
# after the emitter is freed. For example, death particles linger after
# the mob is queue_free()'d.
#
# The auto-free timer uses lifetime + 0.1s as a safety margin since
# CPUParticles2D doesn't auto-free when emission completes.
class_name FX

static func spawn_particles(scene: PackedScene, pos: Vector2, parent: Node) -> void:
	if not parent:
		push_warning("FX.spawn_particles: no parent node provided")
		return
	var particles := scene.instantiate() as CPUParticles2D
	particles.global_position = pos
	particles.emitting = true
	parent.add_child(particles)
	parent.get_tree().create_timer(particles.lifetime + 0.1).timeout.connect(particles.queue_free)
