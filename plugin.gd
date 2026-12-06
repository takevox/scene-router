@tool
extends EditorPlugin

const AUTOLOAD_NAME := "SceneRouter"

# 自動読み込みは、プラグインを有効・無効にしたときだけ足す・消す。
# _enter_tree・_exit_tree で行うと、エディタを閉じるたびに project.godot から消え、
# ほかのプラグインが閉じるときに保存すると、消えた状態がファイルに残る（waspada#65）。
func _enable_plugin() -> void:
	add_autoload_singleton(AUTOLOAD_NAME, get_script().get_path().get_base_dir().path_join("scene_router.gd"))

func _disable_plugin() -> void:
	remove_autoload_singleton(AUTOLOAD_NAME)
