extends CanvasLayer

signal start_game

func show_wave(wave_number: int):
	if wave_number == 0: # When wave is done
		show_game_over(true)
		return
	else:
		$WaveCountLabel.text = "Wave " + str(wave_number)
	
	$WaveCountLabel.visible = true
	
	reposition_labels()
	
	$WaveMsgTimer.start()


func _on_wave_msg_timer_timeout() -> void:
	$WaveCountLabel.visible = false


func reposition_labels():
	$WaveCountLabel.position.x = (648 - $WaveCountLabel.size.x) / 2
	$WaveCountLabel.position.y = (648 - $WaveCountLabel.size.y) / 2




func show_game_over(game_won: bool):
	$TitleLabel.visible = true
	if game_won:
		$TitleLabel.text = "You Won!"
	else:
		$TitleLabel.text = "Game Over"
	
	await get_tree().create_timer(1).timeout
	
	$TitleLabel.text = "Shift Arena"
	$StartButton.visible = true
	$Tutorial.visible = true


func _on_start_button_pressed() -> void:
	$TitleLabel.visible = false
	$StartButton.visible = false
	$Tutorial.visible = false
	start_game.emit()
