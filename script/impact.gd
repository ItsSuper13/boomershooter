extends Node3D

@onready var particules: GPUParticles3D = $GPUParticles3D
@onready var light: OmniLight3D = $Light

func _ready() -> void:
	particules.emitting = true
	var tween: Tween = create_tween()
	tween.tween_property(light,"light_energy",00,0.1).from_current()
	await particules.finished
	queue_free()
