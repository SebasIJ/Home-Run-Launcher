extends Node
var currentEffect = "" 
var currentID = 0 
var effectChosen = false
var powerAdd = 1
var power = 0
var timeLeft = 5
var firstInput = false
var landed = false
var cardsInPosition = false

# Called when the node enters the scene tree for the first time.
func _ready():
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#Moves the cards from off-screen to their proper position
	#without the cardsInPosition boolean the game fails after the cards are cleared from the scene
	if !cardsInPosition:
		if $CardChooser.position.y > 450:  #if the cards are not in proper position keeps moving them
			$CardChooser.position = Vector2(640, $CardChooser.position.y - 20)
		else :
			cardsInPosition = true #definas the cards as in position
	
	
	#Makes sure power can only be augmented after a card is chosen
	if effectChosen:
		#action just released to make sure power rises only from every individual button press
		#First input makes sure the timer and power effect are only active after the first power charge
		if Input.is_action_just_released("Power") and !firstInput:
			power = power + powerAdd #adds current addPower to total power
			$Interface/Power.text = "Power: " + str(int(power)) #updates the interface
			firstInput = true #boolean that keeps track of the first power input
			$PowerTimer.start() #starts the timer
			$Ball.showPower() #makes the power effect appear
			
		elif Input.is_action_just_released("Power") and firstInput and timeLeft>0:
			power = power + powerAdd #adds current addPower variable to the total power
			$Interface/Power.text = "Power: " + str(int(power)) #Updates interface
			$Ball.showPower() #makes power effect appear
			
			
	#Interface x and y were debug labels to make sure the ball was moving
	#Divided by 100 to get accurate values
	#$Interface/X.text = "X: " + str(int($Ball.xScore/100))
	#$Interface/Y.text = "Y: " + str(int($Ball.yScore/100))
	$Interface/Score.text = "Score: " + str(int($Ball.xScore/100)) #updates score label in the interface
	#Ball only launches on frame 4 of the swing animation to make sure it lines up with the animation
	if $Player.animation == "Swing": 
		if $Player.frame == 4:
			$Ball.launched = true
	
	#Game can be reset after ball lands
	if landed:
		if Input.is_action_just_pressed("Restart"): #check for a restart input, in this case R key
			get_tree().reload_current_scene() #restarts the main scene
	


#once a card is chosen receives a signal that deletes the cards from the scene
#sets the proper effect and makes the user interface visible
func _on_card_chooser_card_ready():
	currentEffect = $CardChooser.chosenEffect
	currentID = $CardChooser.chosenID
	$Interface/Effect.text = "Card Effect: " + currentEffect
	$Interface/Effect.visible = true
	$Interface/PowerTutorial.visible = true
	$Interface/Power.visible = true
	$Interface/Time.visible = true
	$CardChooser.queue_free()
	effectChosen = true
	applyEffect()
	$Player.play("Idle")



#A 1 second timer runs while building power
# every time 1 second passes time left is reduced
func _on_power_timer_timeout():
	timeLeft = timeLeft -1
	$Interface/Time.text = str(timeLeft)
	if timeLeft == 0:
		$PowerTimer.stop() #stops the timer
		$Interface/PowerTutorial.text = "Click to launch!!!" 
		$Ball.hidePower() #stops the power effect
		$Ball.powerX = power #power translates to the initial velocity
		$Ball.powerY = power

#when user clicks to launch adjusts the interface and plays the swing animation
func _on_ball_launch_success():
	$Interface/PowerTutorial.visible = false
	$Interface/Effect.queue_free()
	$Interface/Time.queue_free()
	$Interface/Score.visible = true
	$Player.play("Swing") #plays swing animation
	

#Adjusts the interface once the ball lands
func _on_ball_landed():
	landed = true
	$Interface/PowerTutorial.text = "Press R to restart"
	$Interface/PowerTutorial.visible = true

#applies game adjustments set by the chosen card based on the Card ID
func applyEffect():
	match currentID:
		1:
			powerAdd = 2 #power add effects change the amount of power that is added with every press
		2:
			powerAdd = 0.5
		3:
			$Ball.gravity = 4.9 #gravity effects change the gravity in the physics
		4:
			$Ball.bounce = true #bounce effect enables a single bounce for the ball
		5:
			$Ball.wind = -10 #wind effects adds a subtle wind effect to the physics
		6: 
			$Ball.wind = 10
		7:
			$Ball.gravity = 19.6
		8:
			timeLeft = 7 #time effects change the amount of time to build power
			$Interface/Time.text = str(timeLeft)
		9:
			timeLeft = 3
			$Interface/Time.text = str(timeLeft)
	pass
