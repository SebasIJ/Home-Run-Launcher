extends ParallaxBackground
var chosenBackground = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	#selects one of the four backgrounds randomly
	#regular background 4/10 probability
	#beach background 3/10 probability
	#moon background 2/10 probability
	#paper background 1/10 probabiliy
	chosenBackground = randi_range(1,10)
	if chosenBackground >= 1 && chosenBackground <= 4:
		var back = load("res://Art/Backgrounds/Back1.PNG")
		$ParallaxLayer/Sprite2D.set_texture(back)
	elif chosenBackground >= 5 && chosenBackground <= 7:
		var back = load("res://Art/Backgrounds/Back2.PNG")
		$ParallaxLayer/Sprite2D.set_texture(back)
	elif chosenBackground >= 8 && chosenBackground <= 9:
		var back = load("res://Art/Backgrounds/Back3.PNG")
		$ParallaxLayer/Sprite2D.set_texture(back)
	else:
		var back = load("res://Art/Backgrounds/Back4.PNG")
		$ParallaxLayer/Sprite2D.set_texture(back)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
