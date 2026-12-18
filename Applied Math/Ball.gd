extends Node2D
var Charging = false
var Charged = false
var launched = false
var direction = true
var bounce = false
var frame = 0
var angle = 0
var finalAngle = 0
var powerX = 0
var powerY = 0
var xScore = 0
var yScore = 1
var timeX = 0.0
var timeY = 0.0
var gravity = 9.8
var wind = 0
var initialX = 640
var initialY = 360
signal launchSuccess
signal landed
# Called when the node enters the scene tree for the first time.
func _ready():
	$PowerSprite.visible = false #disables power effect


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Charging: #Animates the star effect that shows while charging
		$PowerSprite.visible = true
		if frame%3 == 0: #rotates power effect every 3 frames
			$PowerSprite.rotation = $PowerSprite.rotation + 2
	
	if Charged and !launched and finalAngle==0: #rotates the angle arrow
		$ArrowSprite.visible = true
		$ArrowSprite.rotation = deg_to_rad(angle) 
		if direction: #direction boolean defines what direction the arrow rotates in
			if angle > -90:
				angle = angle - 3
			else:
				direction = false
		else:
			if angle < 0:
				angle = angle + 3
			else:
				direction = true
				
		if Input.is_action_just_pressed("click"): #checks for input while the arrow rotates, sets the angle when input is detected
			finalAngle = angle #sets angle when clicked as the physics angle
			launchSuccess.emit() #sends signal to main scene
	
	frame = frame + 1 #frame counter
	
	if launched: #full parabolic motion physics calculation and movement for the ball
		$ArrowSprite.visible = false
		if int(position.y) <= 594: #applies physics calculations when y position is over the ground
			
			$BallSprite.rotation = $BallSprite.rotation + deg_to_rad(15)
			#the position is multiplied by 100 to exagerate the ball movement
			xScore = ((powerX*cos(deg_to_rad(-finalAngle)))*(timeX/60)+(wind*(timeX/60)))*100 #parabolic motion in X
			yScore = (((powerY*sin(deg_to_rad(-finalAngle)))*(timeY/60))-((gravity*pow(timeY/60,2))/2))*100 #parabolic motion in Y
			timeX = timeX + 1 #adds one frame to time
			timeY = timeY + 1 #game runs at 60 frames per second, so time is divided by 60 to get an accurate time
			position = Vector2(xScore+initialX,-yScore+initialY)
			#y position is negative because the y axis extends positive downwards
			#initial x and y are set to the middle of the screen
			#without initial x and y the ball would start moving at the top left of the screen
			
		elif bounce == true: #If bounce effect is active power is adjusted and y movement is reset
			powerY = powerY/2 #power is halfed when bouncing
			timeY = 0.0 #time on the y position is reset when bouncing
			xScore = ((powerX*cos(deg_to_rad(-finalAngle)))*(timeX/60)+(wind*(timeX/60)))*100
			yScore = (((powerY*sin(deg_to_rad(-finalAngle)))*(timeY/60))-((gravity*pow(timeY/60,2))/2))*100
			initialY = 593.0 #defines a new initial y to make the animation look properly
			position = Vector2(xScore+initialX,-yScore+initialY)
			timeX = timeX + 1
			timeY = timeY + 1
			bounce = false
		else:
			landed.emit() #tells main scene the ball has landed
	

func showPower(): 
	$PowerSprite.visible = false
	Charging = true
	
func hidePower(): #defines the power as fully charged 
	Charging = false
	Charged = true
	$PowerSprite.queue_free() #removes the power effect from the scene to free space
	pass

