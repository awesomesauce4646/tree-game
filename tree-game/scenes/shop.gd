extends Node2D

@onready var pinkButton = $PinkBuy
@onready var blueButton = $BlueBuy
@onready var greenButton = $GreenBuy
@onready var scoreText = $ScoreText

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.pinkBought:
		pinkButton.text = "BOUGHT"
	if Global.blueBought:
		blueButton.text = "BOUGHT"
	if Global.greenBought:
		greenButton.text = "BOUGHT"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scoreText.text = str(Global.points)

	

func _on_pink_buy_pressed() -> void:
	if Global.points >= 25 and not Global.pinkBought:
		Global.clickAmount = Global.clickAmount + 2
		pinkButton.text = "BOUGHT"
		Global.points = Global.points - 25
		Global.pinkBought = true
	elif Global.pinkBought:
		pinkButton.text = "BOUGHT"
	else:
		pinkButton.text = "CAN'T BUY"


func _on_shop_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_blue_buy_pressed() -> void:
	if Global.points >= 150 and not Global.blueBought:
		Global.clickAmount = Global.clickAmount + 5
		blueButton.text = "BOUGHT"
		Global.points = Global.points - 150
		Global.blueBought = true
	elif Global.blueBought:
		blueButton.text = "BOUGHT"
	else:
		blueButton.text = "CAN'T BUY"


func _on_green_buy_pressed() -> void:
	if Global.points >= 500 and not Global.greenBought:
		Global.clickAmount = Global.clickAmount + 15
		greenButton.text = "BOUGHT"
		Global.points = Global.points - 500
		Global.greenBought = true
	elif Global.greenBought:
		greenButton.text = "BOUGHT"
	else:
		greenButton.text = "CAN'T BUY"
