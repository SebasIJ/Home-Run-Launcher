extends Node2D
var chosenEffect = ""
var chosenID = 0
signal cardReady

# Called when the node enters the scene tree for the first time.
func _ready():
	#chooses 3 random cards from a set of 9 without repetition
	$Card.CardID = randi_range(1,9) #random integer from 1 to 9
	$Card2.CardID = randi_range(1,9)
	while $Card2.CardID == $Card.CardID: #verifies card to cannot be the same as card 1
		$Card2.CardID = randi_range(1,9)
	$Card3.CardID = randi_range(1,9)
	while $Card3.CardID == $Card.CardID or $Card3.CardID == $Card2.CardID: #verifies card 3 cannot be the same as card 1 or 2
		$Card3.CardID = randi_range(1,9)
		
	$Card._updateCard() #updates the card sprite and effect after choosing the random ID
	$Card2._updateCard()
	$Card3._updateCard()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

#card chosen receives a signal from the selected card and sends the chosen card effect and ID to the main scene

func _on_card_card_chosen():
	chosenEffect = $Card.CardEffect #effect on the cards scene comes from the individual card chosen
	chosenID = $Card.CardID #ID on the cards scene comes from the individual card chosen
	cardReady.emit() #sends signal to the main scene


func _on_card_2_card_chosen():
	chosenEffect = $Card2.CardEffect
	chosenID = $Card2.CardID
	cardReady.emit()


func _on_card_3_card_chosen():
	chosenEffect = $Card3.CardEffect
	chosenID = $Card3.CardID
	cardReady.emit()
