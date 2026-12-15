extends Node
## Global application state for Astro_Nuit
## Holds current mode, selected object, camera state, etc.

enum AppMode {
	SPLASH,
	SKY_VIEW,
	SOLAR_SYSTEM,
	ENCYCLOPEDIA,
	CALENDAR,
	SEARCH,
	SETTINGS,
	PLANET_CUTAWAY,
	AR_MODE
}

enum CameraMode {
	FREE_SKY,
	SURFACE_VIEW,
	SOLAR_OVERVIEW,
	OBJECT_FOCUS,
	FOLLOW_BODY
}

signal mode_changed(new_mode: AppMode)
signal object_selected(object_id: String)
signal time_changed(jd: float)

var current_mode: AppMode = AppMode.SPLASH
var camera_mode: CameraMode = CameraMode.FREE_SKY
var selected_object_id: String = ""
var last_sky_position: Vector3 = Vector3.ZERO
var is_time_playing: bool = true
var time_speed: float = 1.0  # multiplier of real time

func set_mode(mode: AppMode) -> void:
	if current_mode != mode:
		current_mode = mode
		mode_changed.emit(mode)

func select_object(id: String) -> void:
	selected_object_id = id
	object_selected.emit(id)

func _ready() -> void:
	print("[AppState] Astro_Nuit foundation initialized")
