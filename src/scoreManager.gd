extends Node

var score := 0
var enemy_kill:=0
func add_coin():
	score += 1
	print("Coins collected: ", score)

func kill_enemy():
	enemy_kill+=1
	print("Killed enemies: ", enemy_kill)
func reset():
	score = 0
	enemy_kill = 0
