extends Node2D

@onready var pinkButton = $PinkBuy
@onready var blueButton = $BlueBuy
@onready var greenButton = $GreenBuy
@onready var purpleGiftButton = $PurpleGiftBuy
@onready var orangeGiftButton = $OrangeGiftBuy
@onready var blueGiftButton = $BlueGiftBuy
@onready var scoreText = $ScoreText

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.pinkBought:
		pinkButton.text = "BOUGHT"
	if Global.blueBought:
		blueButton.text = "BOUGHT"
	if Global.greenBought:
		greenButton.text = "BOUGHT"
	if Global.purpleGiftBought:
		purpleGiftButton.text = "BOUGHT"
	if Global.orangeGiftBought:
		orangeGiftButton.text = "BOUGHT"
	if Global.blueGiftBought:
		blueGiftButton.text = "BOUGHT"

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


func _on_purple_gift_buy_pressed() -> void:
	if Global.points >= 75 and not Global.purpleGiftBought:
		Global.autoClickAmount = Global.autoClickAmount + 1
		purpleGiftButton.text = "BOUGHT"
		Global.points = Global.points - 75
		Global.purpleGiftBought = true
	elif Global.purpleGiftBought:
		purpleGiftButton.text = "BOUGHT"
	else:
		purpleGiftButton.text = "CAN'T BUY"



func _on_orange_gift_buy_pressed() -> void:
	if Global.points >= 325 and not Global.orangeGiftBought:
		Global.autoClickAmount = Global.autoClickAmount + 5
		orangeGiftButton.text = "BOUGHT"
		Global.points = Global.points - 325
		Global.orangeGiftBought = true
	elif Global.orangeGiftBought:
		orangeGiftButton.text = "BOUGHT"
	else:
		orangeGiftButton.text = "CAN'T BUY"


func _on_blue_gift_buy_pressed() -> void:
	if Global.points >= 750 and not Global.blueGiftBought:
		Global.autoClickAmount = Global.autoClickAmount + 10
		blueGiftButton.text = "BOUGHT"
		Global.points = Global.points - 750
		Global.blueGiftBought = true
	elif Global.blueGiftBought:
		blueGiftButton.text = "BOUGHT"
	else:
		blueGiftButton.text = "CAN'T BUY"
