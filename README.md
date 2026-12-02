# Godot 4 2D Combat & Retro Shader Suite (`.gdshader`)

Drop-in open-source **Godot 4.3–4.6 `canvas_item` shaders** for instant 2D action combat juice and retro arcade visuals: white hit-flash, pixel outline glow, boss burn dissolve, CRT scanlines, and screen-space impact shockwaves.

> **Try the Live In-Browser Interactive Demo & Support Indie Tooling on itch.io:**
> - **Interactive Web Showcase & Commercial Support Pack:** https://yjynkiaw.itch.io/godot4-2d-combat-shader-suite
> - **Godot 4 TileMapLayer 47-Tile Autotile Generator:** https://yjynkiaw.itch.io/godot4-tilemaplayer-47tile-autotile-collision
> - **Full Indie GameDev Storefront (Pixel Art, VFX, SFX & Tools):** https://yjynkiaw.itch.io/

---

## Included Shaders (`shaders/`)

| Shader File | Effect | Key Uniforms |
| --- | --- | --- |
| `shaders/hit_flash_2d.gdshader` | Instant white / custom-color damage flash | `flash_amount` (`0.0..1.0`), `flash_color` |
| `shaders/pixel_outline_glow_2d.gdshader` | Crisp 4-neighbor pixel-art outline & highlight | `outline_color`, `width` (`0.0..4.0`) |
| `shaders/boss_dissolve_burn_2d.gdshader` | Pixelated ash dissolve with glowing burn edge | `dissolve` (`0.0..1.0`), `burn_color` |
| `shaders/crt_scanline_arcade.gdshader` | Lightweight retro arcade CRT scanline overlay | `scanline_strength` (`0.0..1.0`) |
| `shaders/impact_shockwave_screen.gdshader` | Screen-space radial hit shockwave (`hint_screen_texture`) | `center`, `radius`, `force` |

## Quick Setup in Godot 4.3–4.6

1. Copy the `shaders/` directory into your Godot 4 project (`res://shaders/`).
2. Select any `Sprite2D`, `AnimatedSprite2D`, or `ColorRect` (for screen shockwave).
3. Assign a new **ShaderMaterial** and load the desired `.gdshader` file.
4. Animate parameters cleanly with `create_tween()` (see `examples/combat_vfx_controller.gd`).

```gdscript
# Trigger a 0.14s white hit-flash on a Sprite2D
var mat := $Sprite2D.material as ShaderMaterial
mat.set_shader_parameter("flash_amount", 1.0)
create_tween().tween_property(mat, "shader_parameter/flash_amount", 0.0, 0.14)
```

## More Godot 4 Assets & Tools

Browse our full catalog of offline game dev generators, 8-direction boss sprites, VFX flipbooks, retro SFX, and tilesets:

- **Live Demo & Pack Page:** https://yjynkiaw.itch.io/godot4-2d-combat-shader-suite
- **All Tools & Asset Packs:** https://yjynkiaw.itch.io/

## License

MIT License — free to use in commercial and non-commercial Godot 4 games.
