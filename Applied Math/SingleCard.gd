extends Node2D
@export var CardID = 1
var CardEffect = ""
signal cardChosen
# Called when the node enters the scene tree for the first time.
func _ready():
	$CardNum.text = str(CardID)

#Sets the proper sprite and effect to the card after the Cards script makes the random selection
func _updateCard():
	$CardNum.text = str(CardID) #cardNum label was used to differentiate the cards before the sprite art was finished
	$Sprite2D.play(str(CardID)) #sets the proper card sprite
	get_card_effect() #gets effect from the match case
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
	


#Sets the card effect based on the ID
func get_card_effect():
	match CardID: #matches the card ID to a number from 1 to 9 and sets card effect based on that
		1:
			CardEffect = "x2 Power"
		2:
			CardEffect = "x0.5 Power"
		3:
			CardEffect = "Moon Gravity"
		4:
			CardEffect = "Final Bounce"
		5:
			CardEffect = "Wind to the Left"
		6: 
			CardEffect = "Wind to the Right"
		7:
			CardEffect = "Jupiter Gravity"
		8:
			CardEffect = "+2 sec Power Charge"
		9:
			CardEffect = "-2 sec Power Charge"

#When a card is clicked sends a signal to the Cards scene
func _on_input_event(viewport, event, shape_idx):
	if event.is_action_pressed("click"): #if the card is clicked sends signal to the card holder
		cardChosen.emit()
