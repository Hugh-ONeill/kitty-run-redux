Kitty Run Redux -- Combined TODO

Source key:  (T) = original TODO  |  (A) = audit  |  (TA) = both identified it


============================================================
GAMEPLAY
============================================================

---- Combat ----
  [ ] Dash/slide move for dodging under swooping enemies (T)
  [ ] More enemy variety -- ground walkers, shielded flyers, chargers,
      fast/weak, slow/tanky, snipers (TA)
  [ ] Boss encounters every N points -- larger enemy, health bar, multi-phase
      attack patterns (TA)
  [ ] Mob AI awareness -- bias toward SHOOT when near kitty, SWOOP toward
      kitty X position, react to player behavior (TA)
  [ ] Enemy group tactics -- wave patterns, V-formation, pincer spawns
      instead of purely random individual spawns (A)
  [ ] Enemy attack telegraphing -- brief windup/flash before shooting so
      skilled players can dodge (A)
  [ ] Enemy projectile variety -- homing, spread, delayed-detonation to
      force different dodging strategies (A)
  [ ] Weapon variety -- spread shot, bounce, pierce, homing, charged shot
      as powerups or unlocks (A)
  [ ] Shooting feedback -- recoil knockback, camera kick, muzzle flash,
      sprite squash on fire (A)
  [ ] Hitstop on bullet kills -- not just stomps. Subtle time-freeze on
      ranged kills too (A)
  [ ] Positioning incentive -- reward movement (damage bonus while airborne,
      graze scoring near enemy bullets) (A)

---- Powerups ----
  [ ] Score magnet -- pulls nearby pickups toward kitty (T)
  [ ] Speed boost -- temporarily increases max run speed + ground scroll (T)
  [ ] Powerup stacking/synergies -- giant bullets + rapid fire should
      interact and feel amazing together (A)
  [ ] Balance rapid fire -- 2x DPS for 8s with no downside trivializes
      combat. Reduce duration or add tradeoff (A)
  [ ] Buff extra jumps -- 3 uses feels stingy for a mobility powerup,
      increase count or make them timed (A)
  [ ] Powerup collection juice -- flash, particles, sound, magnet pull-in
      animation on pickup (A)
  [ ] Negative/risky pickups -- cursed items or risk/reward choices for
      depth (A)

---- Movement ----
  [ ] Input/jump buffering -- ~100-150ms buffer so pressing jump slightly
      before landing still registers (A)
  [ ] Increase coyote time -- 125ms is tight, bump to 150ms to match
      modern platformer standards (A)
  [ ] Preserve momentum on landing -- velocity.x = 0 kills all horizontal
      speed, should retain most of it (A)
  [ ] Wall interaction -- wall slides, wall jumps, or wall bonk (A)
  [ ] Sprint feedback -- just speeds up animation 1.5x with no other
      visual or audio cue (A)

---- Difficulty ----
  [ ] Varying platform heights -- elevated platforms to jump onto. Y
      randomization exists (25px band) but no true platforms yet (T)
  [ ] Multi-dimensional scaling -- spawn rate is the only thing that changes.
      Enemy health, speed, behavior, projectile types should also scale (A)
  [ ] Remove 500-point plateau -- difficulty caps and never increases again.
      Score 500 and 5000 play identically (A)
  [ ] Difficulty tiers/labels -- give player sense of progression
      ("Wave 3", "Hard", "Nightmare") (A)
  [ ] Environmental hazards -- spikes, moving platforms, wind. Terrain is
      purely visual right now (A)
  [ ] Fix imperceptible speed ramp -- delta * 0.00001 is effectively zero,
      needs meaningful acceleration (A)

---- Score & Combo ----
  [ ] Combo visual escalation -- x2 looks the same as x10. Scale size,
      shift color, add pulse (A)
  [ ] Combo tier milestones -- bonus points and fanfare at 5x, 10x (A)
  [ ] Combo break feedback -- losing a streak is completely silent,
      needs visual stinger and sound (A)
  [ ] Raise combo cap -- max 10x is too low, skilled players cap fast (A)
  [ ] End-of-run stats -- kill count, max combo, time survived, accuracy
      on game over screen (A)
  [ ] Rethink time score -- +1/sec becomes trivial quickly (A)

---- Meta & Replayability ----
  [ ] Multiple game modes -- timed challenge, wave mode, boss rush (A)
  [ ] Difficulty selection -- easy/hard presets for different skill levels (A)
  [ ] Leaderboard -- top 10 local high scores with dates instead of
      single best (A)
  [ ] Meta-progression -- achievements, unlockables, persistent upgrades (A)

============================================================
CONTENT
============================================================

  [ ] Multiple biomes -- swap bg/ground colors as score increases (T)
  [ ] More sprite assets -- individual powerup icons (rapid fire, giant
      bullet, extra jump), dash/slide animation frames (T)
  [ ] Unlockable kitty skins earned by high scores (T)
  [ ] Collectible coins/gems -- scattered along ground for bonus points (T)

============================================================
POLISH
============================================================

---- Death ----
  [ ] Death animation -- slow-mo, zoom, sound (T)

---- Visual Feedback ----
  [ ] Muzzle flash when shooting -- biggest missing juice element (A)
  [ ] Camera punch on shoot -- kick opposite to aim direction (A)
  [ ] Enemy spawn announcement -- brief flash or portal effect as
      warning (A)
  [ ] Pickup collection animation -- magnet pull-in instead of instant
      collection (A)
  [ ] High-combo screen intensity -- vignette, color shift, particle
      density as combo climbs (A)

---- Particles ----
  [ ] Custom particle textures -- current ones likely use default white
      squares, need colored/shaped textures (A)
  [ ] Improve bullet impact -- 4 particles at 0.15s is nearly invisible,
      needs more count and lifetime (A)
  [ ] Add color variation to particles (A)
  [ ] Missing particle effects -- powerup burst, combo milestone explosion,
      enemy spawn flash, shield break shatter, bullet trails,
      running footstep dust (A)

---- Animation ----
  [ ] Multi-frame falling animation -- currently single frame (A)
  [ ] Multi-frame jumping animation -- ascent/apex/descent phases (A)
  [ ] Idle breathing animation -- standing is a single frame (A)
  [ ] Double jump unique animation -- flip or spin instead of reusing
      dust puff (A)
  [ ] Remove or use crouching animation -- defined but never played (A)

---- Shaders ----
  [ ] Colored flash shader -- current is binary white blend. Support
      blue (shield), orange (giant bullet), bloom/glow (A)
  [ ] Damage distortion -- chromatic aberration or screen warp on
      taking hits (A)
  [ ] Speed lines -- visual motion effects at high speeds or during
      sprint (A)
  [ ] Enable CRT wobble -- wobble_strength is 0.0, subtle amount would
      add authenticity (A)
  [ ] Pixel transition for all scene changes -- currently only used on
      game-over (A)

---- UI ----
  [x] Health as heart sprites -- replace unicode hearts with pixel art
      icons (TA)
  [ ] Distance tracker -- show distance traveled alongside score (T)
  [ ] Button hover/press animations -- menus feel static (A)
  [ ] Richer score/combo popups -- scale, bounce, color gradients instead
      of plain float-and-fade text (A)
  [ ] Reticle -- either implement properly or remove dead code
      (visible = false on crosshair scene) (A)
  [x] Powerup sprite icons -- replace unicode symbols with pixel art (A)

============================================================
AUDIO
============================================================

  [ ] More music tracks -- distinct loops for menu, gameplay, game over.
      MusicManager exists but only has two tracks (TA)
  [ ] Shooting sound -- biggest missing SFX (A)
  [ ] Enemy death sound (TA)
  [ ] Enemy hit/damage sound (A)
  [ ] Bullet impact sound (A)
  [ ] Powerup pickup sound (TA)
  [ ] Shield activate/break sound (A)
  [ ] Combo milestone sound (A)
  [ ] Combo break sound (A)
  [ ] Game over jingle (A)
  [ ] Menu button click/hover sounds (TA)
  [ ] Footstep sounds (A)
  [ ] Ambient/environmental audio (A)

============================================================
CODE QUALITY
============================================================

---- Architecture ----
  [ ] Split kitty.gd god object -- 226 lines, 7+ responsibilities.
      Extract PowerupManager, DamageHandler, InputHandler (A)
  [ ] Centralized spawn helper -- duplicated particle spawn pattern in
      mob.gd, bullet.gd, kitty.gd (instantiate/position/add/timer/free) (A)
  [ ] Remove hardcoded "World/Level" paths -- mob.gd, bullet.gd use
      get_node_or_null("World/Level") which breaks silently if hierarchy
      changes. Use signals or injected references (A)
  [ ] Break circular coupling -- game.gd <-> mob_spawner.gd reference each
      other via has_method() duck-typing (A)
  [ ] Bullet container node -- bullets added to scene root via
      current_scene.add_child(), no way to bulk-manage them (A)

---- State Machine ----
  [ ] Decouple state references from base class -- base State hardcodes
      all 6 sibling states. Adding a state means editing the base. States
      should look up siblings via state_machine (A)
  [ ] Add re-entry guard to change_state() -- doesn't check if already
      in target state (A)
  [ ] Add transition validation -- nothing prevents dead -> jumping (A)
  [ ] Remove unused init() stubs -- empty pass methods in every state (A)

---- Resource Management ----
  [ ] Replace per-frame pickup raycast with Area2D collision -- every
      pickup raycasts each frame until grounded (A)


============================================================
DONE
============================================================

  [x] Combo system -- chain stomps/kills for score multipliers
  [x] Variable double-jump height -- short-hop on quick tap
  [x] Power-up drop system -- 20% chance from killed enemies
  [x] Rapid fire -- halves bullet cooldown for 8s
  [x] Giant bullet -- 2x scale, 3 damage, 15 shots
  [x] Extra jumps -- 3 additional air jumps
  [x] Shield -- absorbs one hit, blue flash
  [x] Health pack -- restores to full HP
  [x] Progressive difficulty -- ground speed increases over time
  [x] Ground gaps -- pits kitty must jump over
  [x] Screen shake on stomp
  [x] Hitstop/freeze frame on stomp
  [x] Squash-stretch on kitty sprite (stomp)
  [x] Stomp sound effect
  [x] Wire stomp kills to add_kill_score
  [x] White flash on mob damage
  [x] Bullet impact particles
  [x] Draw kitty bullets below kitty sprite
  [x] Distinguish enemy bullets visually (red tint)
  [x] Replace string-based collision in bullet.gd
  [x] Landing feedback -- squash + dust puff
  [x] Double jump visual (dust puff)
  [x] Wider mob spawn Y band
  [x] Powerup indicator -- HUD label with countdown/count
  [x] Floating score popups
  [x] Input rebinding
  [x] First-run tutorial hints
  [x] Fullscreen toggle
  [x] Replace static vars on State with instance vars
  [x] Simplify state machine stack (current/previous)
  [x] Remove commented-out debug prints
  [x] Defer settings save (_loading flag)
  [x] Fix hurting knockback direction
  [x] Add missing type annotations (mob.gd follow_path uses := inference)
  [x] Consistent @export usage (intentional -- suffix hints on speeds only)
  [x] Extract magic numbers to named constants (grounds.gd)
  [x] Rename unclear variables (ground -> active_shape in grounds.gd)
  [x] Fix signal leak on scene reload (game.gd disconnects all in _exit_tree)
  [x] Cache find_child() results in options.gd (_binding_buttons dict)
  [x] Add push_warning() on pickup spawn failure (mob.gd)
  [x] Log FileAccess errors in high_score.gd _save() (already has push_warning)
  [x] Check target validity before shoot_component.handle_shoot() (early return)
