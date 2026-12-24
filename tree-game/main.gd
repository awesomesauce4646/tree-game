extends Node2D

var clickAmount = Global.clickAmount

@onready var tree = $TreeClicker
@onready var scoreText = $ScoreText
@onready var pinkOne = $TreeClicker/OrnamentPink
@onready var pinkTwo = $TreeClicker/OrnamentPink2
@onready var pinkThree = $TreeClicker/OrnamentPink3
@onready var pinkFour = $TreeClicker/OrnamentPink4
@onready var pinkFive = $TreeClicker/OrnamentPink5
@onready var blueOne = $TreeClicker/OrnamentBlue
@onready var blueTwo = $TreeClicker/OrnamentBlue2
@onready var blueThree = $TreeClicker/OrnamentBlue3
@onready var blueFour = $TreeClicker/OrnamentBlue4
@onready var blueFive = $TreeClicker/OrnamentBlue5
@onready var greenOne = $TreeClicker/OrnamentGreen
@onready var greenTwo = $TreeClicker/OrnamentGreen2
@onready var greenThree = $TreeClicker/OrnamentGreen3
@onready var greenFour = $TreeClicker/OrnamentGreen4

var treeScale: Vector2
var pinkScale: Vector2
var blueScale: Vector2
var greenScale: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tree.pivot_offset = tree.size * 0.5

	treeScale = tree.scale
	pinkScale = pinkOne.scale
	blueScale = blueOne.scale
	greenScale = greenOne.scale

	if Global.pinkBought:
		pinkOne.show()
		pinkTwo.show()
		pinkThree.show()
		pinkFour.show()
		pinkFive.show()
	if Global.blueBought:
		blueOne.show()
		blueTwo.show()
		blueThree.show()
		blueFour.show()
		blueFive.show()
	if Global.greenBought:
		greenOne.show()
		greenTwo.show()
		greenThree.show()
		greenFour.show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scoreText.text = str(Global.points)




func _on_shop_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/shop.tscn")


func _on_tree_clicker_button_down() -> void:
	Global.points += clickAmount
	tree.scale = treeScale * .9
	pinkOne.scale = pinkScale * 0.9
	pinkTwo.scale = pinkScale * 0.9
	pinkThree.scale = pinkScale * 0.9
	pinkFour.scale = pinkScale * 0.9
	pinkFive.scale = pinkScale * 0.9
	blueOne.scale = blueScale * .9
	blueTwo.scale = blueScale * .9
	blueThree.scale = blueScale * .9
	blueFour.scale = blueScale * .9
	blueFive.scale = blueScale * .9
	greenOne.scale = greenScale * .9
	greenTwo.scale = greenScale * .9
	greenThree.scale = greenScale * .9
	greenFour.scale = greenScale * .9



func _on_tree_clicker_button_up() -> void:
	tree.scale = treeScale
	pinkOne.scale = pinkScale
	pinkTwo.scale = pinkScale
	pinkThree.scale = pinkScale
	pinkFour.scale = pinkScale
	pinkFive.scale = pinkScale
	blueOne.scale = blueScale
	blueTwo.scale = blueScale
	blueThree.scale = blueScale
	blueFour.scale = blueScale
	blueFive.scale = blueScale
	greenOne.scale = greenScale
	greenTwo.scale = greenScale
	greenThree.scale = greenScale
	greenFour.scale = greenScale
