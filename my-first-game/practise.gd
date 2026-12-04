# Вправа 1
extends Node2D


var cell_size = 16
var row = 0
var column = 0

func _ready():
	position.x = column * cell_size
	position.y = row * cell_size 
	print(position.y)
	


func _process(_delta):
	if Input.is_action_just_pressed("move_left"):
		if column > -2:
			column = column - 1
			position.x = column * cell_size 
			print("x: ", position.x)
		
	if Input.is_action_just_pressed("move_right"):
		if column < 2:
			column = column + 1
			position.x = column * cell_size 
			print("x: ", position.x)


	if Input.is_action_just_pressed("move_down"):
		if row < 2:
			row = row + 1 
			position.y = row * cell_size 
			print("y: ", position.y)
	
	if Input.is_action_just_pressed("move_up"):
		if row > -2:
			row = row - 1
			position.y = row * cell_size
			print("y: ", position.y)



	if row == 0 and column == -2 and Input.is_action_just_pressed("interact"):
		$"../CanvasLayer/PhotoLeft".show()
	if row == 0 and column == -2 and Input.is_action_just_released("interact"):
		$"../CanvasLayer/PhotoLeft".hide()
	
	if row == 0 and column == 2 and Input.is_action_just_pressed("interact"):
		$"../CanvasLayer/PhotoRight".show()
	if row == 0 and column == 2 and Input.is_action_just_released("interact"):
		$"../CanvasLayer/PhotoRight".hide()

	if row == -2 and column == 0 and Input.is_action_just_pressed("interact"):
		$"../CanvasLayer/PhotoTop".show()
	if row == -2 and column == 0 and Input.is_action_just_released("interact"):
		$"../CanvasLayer/PhotoTop".hide()

	if row == 2 and column == 0 and Input.is_action_just_pressed("interact"):
		$"../CanvasLayer/PhotoBottom".show()
	if row == 2 and column == 0 and Input.is_action_just_released("interact"):
		$"../CanvasLayer/PhotoBottom".hide()
			
		
