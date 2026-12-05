extends SceneTree
## 0.42 native GLES3 cold-start cache policy smoke test.
## This is a configuration test; Android emulator Kaltstarts validate runtime.
var passed := 0
var failed := 0
func check(value: bool, label: String) -> void:
	if value: passed += 1; print("PASS ",label)
	else: failed += 1; push_error("FAIL " + label)
func run() -> void:
	var key := "rendering/shader_compiler/shader_cache/enabled"
	check(ProjectSettings.has_setting(key + ".android"), "Explicit Android-only GLES3 shader cache policy exists")
	check(ProjectSettings.get_setting(key + ".android", true) == false, "Android persistent GLES3 shader binary cache disabled")
	var actual: bool = bool(ProjectSettings.get_setting_with_override(key))
	check(actual == (not OS.has_feature("android")), "Feature override leaves desktop shader caching on and Android caching off")
	var version: String=str(ProjectSettings.get_setting("application/config/version",""))
	var parts: PackedStringArray=version.split(".")
	check(parts.size()==3 and parts[0].is_valid_int() and parts[1].is_valid_int() and parts[2].is_valid_int(),"Release version remains numeric without pinning a patch series")
	check(str(ProjectSettings.get_setting("application/config/name",""))=="SkiZones","The project name that identifies local saves remains SkiZones")
	var presets:=ConfigFile.new()
	var loaded: bool=presets.load("res://export_presets.cfg")==OK
	check(loaded,"The checked-in Android export presets are readable")
	if loaded:
		var arm_code: int=int(presets.get_value("preset.0.options","version/code",0))
		var emu_code: int=int(presets.get_value("preset.2.options","version/code",0))
		check(arm_code>0 and arm_code==emu_code,"ARM and emulator presets agree on a positive Android version code")
		for section in ["preset.0.options","preset.2.options"]:
			check(str(presets.get_value(section,"version/name",""))==version,"Android preset matches the project release version: "+section)
			check(str(presets.get_value(section,"package/unique_name",""))=="cloud.kosch.skizones","Android preset preserves installed application identity: "+section)
	print("RESULT: %d passed; %d failed" % [passed,failed])
	quit(1 if failed else 0)
func _init() -> void: call_deferred("run")
