extends Node2D

var clickAmount = Global.clickAmount

@onready var tree = $TreeClicker
@onready var scoreText = $ScoreText
@onready var pinkOne = $TreeClicker/OrnamentPink
@onready var pinkTwo = $TreeClicker/OrnamentPink2
@onready var pinkThree = $TreeClicker/OrnamentPink3
@onready var blueOne = $TreeClicker/OrnamentBlue
@onready var blueTwo = $TreeClicker/OrnamentBlue2
@onready var blueThree = $TreeClicker/OrnamentBlue3

var treeScale: Vector2
var pinkScale1: Vector2
var pinkScale2: Vector2
var pinkScale3: Vector2
var blueScale1: Vector2
var blueScale2: Vector2
var blueScale3: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tree.pivot_offset = tree.size * 0.5

	treeScale = tree.scale
	pinkScale1 = pinkOne.scale
	pinkScale2 = pinkTwo.scale
	pinkScale3 = pinkThree.scale
	blueScale1 = blueOne.scale
	blueScale2 = blueTwo.scale
	blueScale3 = blueThree.scale

	if Global.pinkBought:
		pinkOne.show()
		pinkTwo.show()
		pinkThree.show()
	if Global.blueBought:
		blueOne.show()
		blueTwo.show()
		blueThree.show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scoreText.text = str(Global.points)




func _on_shop_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/shop.tscn")


func _on_tree_clicker_button_down() -> void:
	Global.points += clickAmount
	tree.scale = treeScale * .9
	pinkOne.scale = pinkScale1 * 0.9
	pinkTwo.scale = pinkScale2 * 0.9
	pinkThree.scale = pinkScale3 * 0.9
	blueOne.scale = blueScale1 * .9
	blueTwo.scale = blueScale2 * .9
	blueThree.scale = blueScale3 * .9

func _on_tree_clicker_button_up() -> void:
	tree.scale = treeScale
	pinkOne.scale = pinkScale1
	pinkTwo.scale = pinkScale2
	pinkThree.scale = pinkScale3
	blueOne.scale = blueScale1
	blueTwo.scale = blueScale2
	blueThree.scale = blueScale3
