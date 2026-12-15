extends Node
## SettingsManager — persistent user settings (offline)

const SETTINGS_PATH := "user://astro_nuit_settings.cfg"

var settings := {
	"location": {
		"use_gps": true,
		"latitude": 48.8566,
		"longitude": 2.3522,
		"altitude": 35.0,
		"city_name": "Paris",
		"timezone_offset": 1.0
	},
	"display": {
		"show_constellation_lines": true,
		"show_constellation_art": true,
		"show_planet_labels": true,
		"show_star_labels": true,
		"show_grid": false,
		"show_ecliptic": true,
		"show_horizon": true,
		"star_magnitude_limit": 6.5,
		"graphics_quality": 1
	},
	"time": {
		"default_speed": 1.0,
		"use_real_time": true
	},
	"sensors": {
		"use_compass": true,
		"use_gyro": true,
		"ar_enabled": false
	},
	"ui": {
		"language": "ru",
		"theme": "dark_space"
	}
}

func _ready() -> void:
	load_settings()
	print("[SettingsManager] Settings loaded")

func load_settings() -> void:
	var cfg = ConfigFile.new()
	var err = cfg.load(SETTINGS_PATH)
	if err != OK:
		save_settings()
		return
	for section in settings.keys():
		for key in settings[section].keys():
			if cfg.has_section_key(section, key):
				settings[section][key] = cfg.get_value(section, key)

func save_settings() -> void:
	var cfg = ConfigFile.new()
	for section in settings.keys():
		for key in settings[section].keys():
			cfg.set_value(section, key, settings[section][key])
	cfg.save(SETTINGS_PATH)

func get_value(section: String, key: String, default = null):
	if settings.has(section) and settings[section].has(key):
		return settings[section][key]
	return default

func set_value(section: String, key: String, value) -> void:
	if not settings.has(section):
		settings[section] = {}
	settings[section][key] = value
	save_settings()

func get_latitude() -> float:
	return get_value("location", "latitude", 0.0)

func get_longitude() -> float:
	return get_value("location", "longitude", 0.0)
