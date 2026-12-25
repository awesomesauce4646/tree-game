extends Node2D

var clicked = false
var snow_timer = 0.0
var auto_click_timer = 0.0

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

@onready var purpleGift = $TreeClicker/PurpleGift
@onready var orangeGift = $TreeClicker/OrangeGift
@onready var blueGift = $TreeClicker/BlueGift

@onready var snow = $SnowParticles
@onready var clickPointsText = $ClickPoints
@onready var sound = $Jingle

@onready var autoText = $AutoClickPoints

var treeScale: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	snow.speed_scale = 0.25
	tree.pivot_offset = tree.size * 0.5
	treeScale = tree.scale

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
	if Global.purpleGiftBought:
		purpleGift.show()
		autoText.text = "+" + str(Global.autoClickAmount) + " per second (auto)"
	if Global.orangeGiftBought:
		orangeGift.show()
		autoText.text = "+" + str(Global.autoClickAmount) + " per second (auto)"
	if Global.blueGiftBought:
		blueGift.show() 
		autoText.text = "+" + str(Global.autoClickAmount) + " per second (auto)"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scoreText.text = str(Global.points)

	if Global.autoClickAmount > 0:
		auto_click_timer += delta
		if auto_click_timer >= 1.0:
			auto_click_timer -= 1.0
			Global.points += Global.autoClickAmount

	if snow_timer > 0.0:
		snow_timer -= delta
		if snow_timer <= 0.0:
			snow.speed_scale = 0.25
			clicked = false
			clickPointsText.hide()


func _on_shop_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/shop.tscn")


func _on_tree_clicker_button_down() -> void:
	sound.play()
	clicked = true
	snow.speed_scale = 0.5
	snow_timer = .75

	Global.points += Global.clickAmount
	tree.scale = treeScale * 0.9
	clickPointsText.text = "+" + str(Global.clickAmount)
	clickPointsText.position = Vector2(randi_range(120, 920), randi_range(80, 420))
	clickPointsText.show()


func _on_tree_clicker_button_up() -> void:
	tree.scale = treeScale
