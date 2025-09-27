extends Area2D

func _on_area_entered(area: Area2D) -> void:
	print("¡UN ÁREA ENTRÓ EN EL POWER-UP! El área es: ", area.name)
	if area.is_in_group("player"):
		area.activate_shield()
		queue_free()
	pass # Replace with function body.
