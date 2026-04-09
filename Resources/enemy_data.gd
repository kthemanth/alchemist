class_name EnemyData
extends Resource

@export var enemy_name: String = "Name"
@export_multiline var description: String = "Description"
@export var enemy_sprite: Texture2D

@export_group("Health")
@export var max_health: float = 100.0
@export var health_regen_per_second: float = 0.0

@export_group("Movement")
@export var move_speed: float = 10.0
@export var acceleration: float = 0.0

@export_group("Combat")
@export var contact_damage: float = 15.0
@export var attack_range: float = 30.0
@export var attack_cooldown: float = 1.2

@export_group("Resistance")
@export var resistances: Dictionary = {
	"fire": 0.0,
	"water": 0.0,
	"air": 0.0,
	"earth": 0.0,
	"knockback": 0.0,
	"slow": 0.0,
	"burn": 0.0,
	"poison": 0.0,
}

@export_group("Essence Drops")
@export var essence_drops: Dictionary = {
	"fire": 0.0,
	"water": 0.0,
	"earth": 0.0,
	"air": 0.0
}
@export var essence_drop_chance: float = 1.0 ## Keep it between 0 - 1. Used for % chance.
@export var essence_quality: float = 1.0 ## Potency

@export_group("Scaling")
@export var health_scale_per_level: float = 1.15
@export var damage_scale_per_level: float = 1.10

func get_scaled_health(level: int) -> float:
	return max_health * pow(health_scale_per_level, level - 1)

func get_scaled_damage(level: int) -> float:
	return contact_damage * pow(damage_scale_per_level, level - 1)
