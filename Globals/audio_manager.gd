extends Node

const DEFAULT_BUS := "SFX"

func play(stream: AudioStream, volume_db: float = 0.0, bus: StringName = DEFAULT_BUS) -> void:
	if stream == null:
		return
	var p := AudioStreamPlayer.new()
	p.stream = stream
	p.bus = bus
	p.volume_db = volume_db
	add_child(p)
	p.finished.connect(p.queue_free)
	p.play()
