@abstract
extends Node2D
class_name CombatScript

var combat: CombatHandler

@abstract func primary() -> void
@abstract func secondary() -> void

@abstract func primary_release() -> void
@abstract func secondary_release() -> void
