extends CanvasLayer


func show_wave(wave_number: int):
	if wave_number == 0:
		$WaveCountLabel.text = "Waves All Done"
	else:
		$WaveCountLabel.text = "Wave " + str(wave_number)
	
	print($WaveCountLabel.size)
	
	reposition_labels()
	
	$WaveCountLabel.visible = true
	
	$WaveMsgTimer.start()


func _on_wave_msg_timer_timeout() -> void:
	$WaveCountLabel.visible = false


func reposition_labels():
	$WaveCountLabel.position.x = (1152 - $WaveCountLabel.size.x) / 2
	$WaveCountLabel.position.y = (648 - $WaveCountLabel.size.y) / 2
