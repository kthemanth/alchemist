class_name Enemy
extends CharacterBody2D

enum State {
	IDLE,
	CHASE,
	ATTACK,
	HURT,
	DEAD
}
var current_state: State = State.IDLE

@export var data: EnemyData

@onready var sprite: Sprite2D = $Sprite
@onready var shadow: Sprite2D = $Shadow
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var hurt_box: Area2D = $HurtBox
@onready var attack_box: Area2D = $AttackBox
@onready var health_bar: ProgressBar = $HealthBar/ProgressBar


## All the stats to be init here
var current_health: float = 0.0
var current_damage: float = 0.0
var current_speed: float = 0.0
var current_level: int = 1


signal died(enemy: Enemy, data: EnemyData)
signal health_changed(current: float, maximum: float)



func _ready():
	assert(data != null, "Enemey has no resource attached yet")
	_initialize_from_data() ## To get from resource file
	_connect_signals()


## Need to set everything, currently just setting health, damage and move speed for testing in sandbox
func _initialize_from_data():
	current_health = data.get_scaled_health(current_level)
	current_damage = data.get_scaled_damage(current_level)
	current_speed = data.move_speed


func _connect_signals():
	attack_box.body_entered.connect(_on_attack_box_body_entered)
	attack_box.body_exited.connect(_on_attack_box_body_exited)


func _physics_process(delta):
	
	## Check for all the timers -> cooldowns, I-Frames, etc
	
	match current_state:
		State.IDLE:
			_process_idle()
		State.CHASE:
			_process_chase()
		State.ATTACK:
			_process_attack()
		State.HURT:
			_process_hurt()
		State.DEAD:
			pass


func _process_idle():
	pass

func _process_chase():
	pass

func _process_attack():
	## Add a fucntion to perform the attack
	pass

func _process_hurt():
	pass



func _perform_attack():
	## Need to add into _process_attack once done
	pass


func _take_damage():
	## Need to do this, connect into player attack and spells probably?
	## Also need to take the dictionary of resistances from Resource file
	pass


func _die():
	current_state = State.DEAD
	## Play the death animation and any other particle effects
	_drop_essence()
	died.emit(self, data)
	
	## Wait for animation to end
	queue_free()


func _drop_essence():
	## Need to init the essence drop chance and dictionary from resource earlier
	pass


func _update_animations():
	match current_state:
		State.IDLE:
			animation_player.play("idle")
		State.CHASE:
			animation_player.play("walk")
	## Handle the other states inside their own process functions.


func _on_attack_box_body_entered():
	pass
	
func _on_attack_box_body_exited():
	pass
