extends Node
## Example controller showing how to drive the Godot 4 2D Combat & Retro Shaders via GDScript.

@export var target_sprite: CanvasItem
@export var shockwave_rect: ColorRect

func trigger_hit_flash(duration: float = 0.14) -> void:
	if target_sprite == null or not (target_sprite.material is ShaderMaterial):
		return
	var mat := target_sprite.material as ShaderMaterial
	mat.set_shader_parameter("flash_amount", 1.0)
	var tw := create_tween()
	tw.tween_property(mat, "shader_parameter/flash_amount", 0.0, duration)

func trigger_boss_dissolve(duration: float = 1.2) -> void:
	if target_sprite == null or not (target_sprite.material is ShaderMaterial):
		return
	var mat := target_sprite.material as ShaderMaterial
	mat.set_shader_parameter("dissolve", 0.0)
	var tw := create_tween()
	tw.tween_property(mat, "shader_parameter/dissolve", 1.0, duration)

func trigger_shockwave(screen_center: Vector2 = Vector2(0.5, 0.5), duration: float = 0.45) -> void:
	if shockwave_rect == null or not (shockwave_rect.material is ShaderMaterial):
		return
	var mat := shockwave_rect.material as ShaderMaterial
	mat.set_shader_parameter("center", screen_center)
	mat.set_shader_parameter("radius", 0.0)
	var tw := create_tween()
	tw.tween_property(mat, "shader_parameter/radius", 0.85, duration)
