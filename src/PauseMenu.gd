extends CanvasLayer

onready var coin_label = $CoinLabel
onready var enemy_label = $Label
onready var Panel = $Panel

func _ready():
	Panel.visible = false
	$Panel/resume_Btn.connect("pressed", self, "_on_resume_pressed")
	$Panel/restart_Btn.connect("pressed", self, "_on_restart_pressed")
	$Panel/exit_Btn.connect("pressed", self, "_on_exit_pressed")

func _process(delta):
	coin_label.text = "Score: " + str(ScoreManager.score)
	enemy_label.text="Killed Enemies: "+ str(ScoreManager.enemy_kill)
func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()
func toggle_pause():
	get_tree().paused = !get_tree().paused
	Panel.visible = get_tree().paused
func _on_resume_pressed():
	toggle_pause()

func _on_restart_pressed():
	ScoreManager.score = 0
	get_tree().paused = false
	get_tree().reload_current_scene()
	

func _on_exit_pressed():
	get_tree().paused = false
	get_tree().quit()
