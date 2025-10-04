extends Area2D

func _on_body_entered(body):
	if body.name == "Player":  # or use 'body.is_in_group("player")' if grouped
		get_tree().reload_current_scene()
extends Area2D

signal coin_collected

func _ready():
	connect("body_entered", self, "_on_body_entered")

func _on_body_entered(body):
	if body.name == "Player":  # اسم اللاعب
		emit_signal("coin_collected")
		queue_free()  # تخلص من العملة بعد التقاطها
