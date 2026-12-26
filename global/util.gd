extends Node

func vibrate_controller(
		weak_magnitude: float = 0.0,
		strong_magnitude: float = 0.0,
		duration: float = 0.25
	) -> void:
	# TODO: Once settings are implemented, make it so that
	# this does an early return
	
	Input.start_joy_vibration(0, weak_magnitude, strong_magnitude, duration)
