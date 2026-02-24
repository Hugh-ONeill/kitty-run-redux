# In-game HUD -- displays score, health, combo, and active powerups
#
# This is a CanvasLayer so it renders on top of the game world and doesn't
# move with the camera. The game controller (game.gd) calls these update
# functions whenever game state changes.
#
# The HUD doesn't poll game state -- it's purely push-based. This is a
# good pattern: the HUD is "dumb" and only knows how to display data,
# not where to get it. The game controller decides when to update.
extends CanvasLayer

const HEART_FULL := preload("res://assets/general/heart_full.png")
const HEART_EMPTY := preload("res://assets/general/heart_empty.png")
const TEX_SHIELD := preload("res://assets/general/shield.png")
const TEX_POWERUP := preload("res://assets/general/powerup_blank.png")

const BAR_MAX_WIDTH := 30.0
const BAR_HEIGHT := 4.0
const ICON_SIZE := 10.0

@onready var score_label: Label = $ScoreLabel
@onready var combo_label: Label = $ComboLabel
@onready var powerup_list: VBoxContainer = $PowerupList
@onready var health_container: HBoxContainer = $HealthContainer
@onready var hearts: Array[TextureRect] = [
	$HealthContainer/Heart0,
	$HealthContainer/Heart1,
	$HealthContainer/Heart2,
]

# tween references for effects that might need to be interrupted.
# if a new tween starts while the old one is running, we kill() the old
# one first to prevent overlapping animations.
var _health_flash_tween: Tween
var _combo_tween: Tween

# pre-built powerup row nodes -- created in _ready, shown/hidden per frame
var _shield_row: HBoxContainer
var _giant_row: HBoxContainer
var _giant_bar: ColorRect
var _rapid_row: HBoxContainer
var _rapid_bar: ColorRect
var _jump_row: HBoxContainer
var _jump_bar: ColorRect


func _ready() -> void:
	_shield_row = _make_icon_row(TEX_SHIELD)
	_giant_row = _make_bar_row(TEX_POWERUP, Pickup.COLORS[Pickup.Type.GIANT_BULLET])
	_giant_bar = _giant_row.get_child(1).get_child(0)
	_rapid_row = _make_bar_row(TEX_POWERUP, Pickup.COLORS[Pickup.Type.RAPID_FIRE])
	_rapid_bar = _rapid_row.get_child(1).get_child(0)
	_jump_row = _make_bar_row(TEX_POWERUP, Pickup.COLORS[Pickup.Type.EXTRA_JUMP])
	_jump_bar = _jump_row.get_child(1).get_child(0)


# icon-only row (for shield -- boolean, no bar needed)
func _make_icon_row(tex: Texture2D) -> HBoxContainer:
	var row := HBoxContainer.new()
	var icon := TextureRect.new()
	icon.custom_minimum_size = Vector2(ICON_SIZE, ICON_SIZE)
	icon.expand_mode = 1
	icon.stretch_mode = 5
	icon.texture = tex
	row.add_child(icon)
	row.visible = false
	powerup_list.add_child(row)
	return row


# icon + colored bar row (for consumable powerups)
func _make_bar_row(tex: Texture2D, color: Color) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 3)
	var icon := TextureRect.new()
	icon.custom_minimum_size = Vector2(ICON_SIZE, ICON_SIZE)
	icon.expand_mode = 1
	icon.stretch_mode = 5
	icon.texture = tex
	icon.modulate = color
	row.add_child(icon)
	# bar background -- dark rect with colored fill overlay
	var bar_bg := ColorRect.new()
	bar_bg.custom_minimum_size = Vector2(BAR_MAX_WIDTH, BAR_HEIGHT)
	bar_bg.color = Color(0.12, 0.12, 0.12, 0.8)
	bar_bg.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	bar_bg.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var bar_fill := ColorRect.new()
	bar_fill.color = color
	bar_fill.position = Vector2.ZERO
	bar_fill.size = Vector2(BAR_MAX_WIDTH, BAR_HEIGHT)
	bar_bg.add_child(bar_fill)
	row.add_child(bar_bg)
	row.visible = false
	powerup_list.add_child(row)
	return row


func update_score(value: int) -> void:
	score_label.text = "score: %d" % value


# health display uses heart sprites: full for current HP, empty for lost
func update_health(health: int) -> void:
	for i in hearts.size():
		hearts[i].texture = HEART_FULL if i < health else HEART_EMPTY


# ============================================================
# COMBO DISPLAY
# ============================================================
# the combo label escalates visually as the multiplier increases:
#   - scale grows from 1.0x (at x2) to 1.5x (at x10)
#   - color shifts from white -> yellow -> pink
#   - each increment gets a "punch" scale (overshoot then settle)
#
# this makes high combos feel exciting and rewards the player visually
# for maintaining kill streaks.

func update_combo(count: int) -> void:
	if count >= 2:
		combo_label.text = "x%d" % count
		combo_label.visible = true
		# normalized progress: 0.0 at x2, 1.0 at x10
		var t := clampf(float(count - 2) / 8.0, 0.0, 1.0)
		var target_scale := lerpf(1.0, 1.5, t)
		# two-phase color gradient: white->yellow in first half, yellow->pink in second
		var color: Color
		if t < 0.5:
			color = Color.WHITE.lerp(Color("#f9e2af"), t * 2.0)
		else:
			color = Color("#f9e2af").lerp(Color("#f38ba8"), (t - 0.5) * 2.0)
		combo_label.label_settings.font_color = color
		# punch-scale: instantly set to 130% of target, then ease down.
		# the overshoot-then-settle makes each increment feel impactful.
		if _combo_tween and _combo_tween.is_running():
			_combo_tween.kill()
		_combo_tween = create_tween()
		combo_label.scale = Vector2(target_scale * 1.3, target_scale * 1.3)
		_combo_tween.tween_property(combo_label, "scale",
			Vector2(target_scale, target_scale), 0.12).set_ease(Tween.EASE_OUT)
	else:
		combo_label.visible = false


# ============================================================
# POWERUP DISPLAY
# ============================================================
# shows all active powerups in a vertical list.
# each powerup gets an icon row; consumables also show a colored bar
# whose width is proportional to the remaining value.

func update_powerup(kitty: Kitty) -> void:
	_shield_row.visible = kitty.has_shield

	if kitty.giant_bullets > 0:
		_giant_row.visible = true
		_giant_bar.size.x = BAR_MAX_WIDTH * kitty.giant_bullets / Kitty.GIANT_BULLET_COUNT
	else:
		_giant_row.visible = false

	if kitty.rapid_fire_time > 0.0:
		_rapid_row.visible = true
		_rapid_bar.size.x = BAR_MAX_WIDTH * kitty.rapid_fire_time / Kitty.RAPID_FIRE_DURATION
	else:
		_rapid_row.visible = false

	if kitty.extra_jumps > 0:
		_jump_row.visible = true
		_jump_bar.size.x = BAR_MAX_WIDTH * kitty.extra_jumps / Kitty.EXTRA_JUMP_COUNT
	else:
		_jump_row.visible = false


# ============================================================
# FEEDBACK FLASHES
# ============================================================

# combo break: flash the label red and fade it out.
# this gives the player a moment to see their combo ended, rather than
# the label just vanishing.
func flash_combo_break() -> void:
	combo_label.label_settings.font_color = Color("#f38ba8")
	var tween := create_tween()
	tween.tween_property(combo_label, "modulate:a", 0.0, 0.2)
	tween.tween_callback(func():
		combo_label.visible = false
		combo_label.modulate.a = 1.0
	)


# health pickup flash: briefly brightens the heart sprites
func flash_health_pickup() -> void:
	if _health_flash_tween and _health_flash_tween.is_running():
		_health_flash_tween.kill()
	health_container.modulate = Color(2.0, 2.0, 2.0)
	_health_flash_tween = create_tween()
	_health_flash_tween.tween_property(health_container, "modulate", Color.WHITE, 0.4)
