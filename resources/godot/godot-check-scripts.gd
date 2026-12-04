# Source : gamedev-skills/awesome-gamedev-agent-skills,
# skills/godot/godot-gdscript/assets/check_scripts_compile.gd (licence Apache-2.0).
extends SceneTree

func _initialize() -> void:
	var own_path: String = get_script().resource_path
	var broken := 0
	var total := 0
	for path in gd_files("res://"):
		if path == own_path:
			continue
		total += 1
		var script := load(path) as Script
		if script == null or not (script.can_instantiate() or script.is_abstract()):
			broken += 1
			printerr("BROKEN ", path)
	print("scripts checked: %d, broken: %d" % [total, broken])
	quit(1 if broken > 0 else 0)

func gd_files(dir: String) -> PackedStringArray:
	var out := PackedStringArray()
	if FileAccess.file_exists(dir.path_join(".gdignore")):
		return out
	for file in DirAccess.get_files_at(dir):
		if file.get_extension() == "gd":
			out.append(dir.path_join(file))
	for sub in DirAccess.get_directories_at(dir):
		if not sub.begins_with("."):
			out.append_array(gd_files(dir.path_join(sub)))
	return out
