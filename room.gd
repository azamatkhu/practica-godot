extends Node2D
class_name Room

@export var doors: Array[Door]

var enemies: int = 0

func _ready() -> void:
	check_counter()
	
	self.hide()
	self.process_mode = Node.PROCESS_MODE_DISABLED
	
func check_counter():
	if enemies <= 0:
		unlock_doors()
	else:
		lock_doors()	
	
	print("check counter")	

func lock_doors() -> void:
	for i in doors:
		i.close_door()

func unlock_doors() -> void:
	for i in doors:
		i.open_door()

func _on_area_2d_body_entered(body):
	if body is Enemy:
		enemies += 1
		check_counter()

func _on_area_2d_body_exited(body):
	if body is Enemy:
		enemies -= 1
		check_counter()
