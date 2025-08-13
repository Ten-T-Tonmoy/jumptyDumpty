extends "res://coins.gd"

func _on_body_entered(body):
	print("Coins +1")
	queue_free()
