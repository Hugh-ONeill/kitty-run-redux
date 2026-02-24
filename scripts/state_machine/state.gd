# Base class for all character states (State Pattern)
#
# The State Pattern lets each behavior (standing, running, jumping, etc.) live
# in its own class instead of a giant if/else chain. Each state decides:
#   - what happens when it starts (enter)
#   - what happens each frame (process / process_physics)
#   - how to react to input (handle_input)
#   - what to clean up when leaving (exit)
#
# Returning a different State from any handler triggers a transition.
# Returning null means "stay in this state."
#
# Each concrete state looks up only the siblings it needs via
# state_machine.get_state() during init(). This means adding a new state
# doesn't require editing the base class.
class_name State
extends Node

# set by StateMachine.init() so every state can access the player
var kitty: Kitty
# set by StateMachine.init() so states can read shared data (direction, jump buffer)
var state_machine: StateMachine


# called once after the state machine registers all states.
# use this to cache sibling references via state_machine.get_state()
# and for any one-time setup that needs kitty or state_machine to exist.
func init() -> void:
	pass


# called when transitioning INTO this state
func enter() -> void:
	pass


# called when transitioning OUT of this state
func exit() -> void:
	pass


# called on unhandled input events (keyboard/gamepad presses).
# return a State to transition, or null to stay.
func handle_input(event: InputEvent) -> State:
	return null


# called every visual frame. use for non-physics logic (animation, timers).
# return a State to transition, or null to stay.
func process(delta: float) -> State:
	return null


# called every physics tick (default 60hz). use for movement and collision.
# return a State to transition, or null to stay.
func process_physics(delta: float) -> State:
	return null
