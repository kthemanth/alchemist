class_name SpellData
extends Resource


@export var spell_name: String = "Name"
@export_multiline var description: String = "Description"
@export var spell_icon: Texture2D

@export_group("Casting")
@export var charges: int = 1 ## Depends on a formula (potency)
@export var cast_time: float = 0.0 ## Chanelling time before spell effect (seconds)
@export var cast_point: float = 0.0 ## To handle animation time of the cast (seconds)
@export var cooldown: float = 2.0
@export var speed: float = 200.0 ## Projectile Only, any moving hitbox
@export var range: float = 300.0

@export_group("Damage")
@export var base_damage: float = 50.0
@export var area_of_effect: float = 0.0
@export var damage_over_time: float = 0.0
@export var dot_duration: float = 0.0

@export var damage_types: Dictionary = {
	"fire": 0.0,
	"water": 0.0,
	"earth": 0.0,
	"air": 0.0
}

@export_group("Essence Cost")
@export var essence_cost: Dictionary = {
	"fire": 0.0,
	"water": 0.0,
	"earth": 0.0,
	"air": 0.0
}

@export_group("Behaviour")
@export_enum("Projectile", "AOE Instant", "AOE Delayed", "Beam", "Self") var spell_type: int = 0
@export var piercing: bool = false ## Goes through multiple enemies
@export var homing: bool = false ## Follows target
@export var knockback: float = 0.0 ## Need to be in a formula that has distance of movement

## Need to add the visual indicator for vector tagetting and aoe spells (more like Dota 2 / League)
@export_group("Visual")
@export var spell_color: Color = Color.WHITE
@export var impact_particle: PackedScene
@export var cast_sound: AudioStream
@export var impact_sound: AudioStream

@export_group("Scaling")
@export var damage_scale_per_level: float = 1.12
@export var cooldown_reduction_per_level: float = 0.05

## Need to change the math here to match the scaling -> get from Collin
func get_scaled_damage(level: int) -> float:
	return base_damage * pow(damage_scale_per_level, level - 1)

## Need to change the math here to match the scaling -> get from Collin
func get_scaled_cooldown(level: int) -> float:
	return max(0.1, cooldown - (cooldown_reduction_per_level * (level - 1)))

## For any other unique effects, we can handle it case by case or have separate doc that handles all unique interactions.
