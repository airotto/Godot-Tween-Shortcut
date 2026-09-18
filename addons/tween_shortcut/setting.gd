extends "editor_settings_helper_base.gd"

func _add_settings_initialized() -> void:
	##下限と上限はCurveTextureによるもの。
	add_setting("graph_pixel_size", 64, TYPE_INT, PROPERTY_HINT_RANGE, "32, 4096, 1")
	set_description("graph_pixel_size", "en",
"Graph detail level.
Since changing this setting doesn't seem to make much of a difference, you might want to lower it.
You don't need to match it to [code]graph_size[/code].")
	set_description("graph_pixel_size", "ja",
"グラフの詳細レベル。
この設定を変えてもあまり違いが出ないようなので、下げたほうがいいかもしれません。
[code]graph_size[/code]に合わせる必要はありません。")
	
	add_setting("graph_size", Vector2(90, 100), TYPE_VECTOR2, PROPERTY_HINT_RANGE, "1, 200, 1, or_greater")
	set_description("graph_size", "en", "Graph Display Size")
	set_description("graph_size", "ja", "グラフの表示サイズ")
	
	add_setting("preview_size", Vector2.ONE * 200, TYPE_VECTOR2, PROPERTY_HINT_RANGE, "1, 400, 1, or_greater")
	set_description("preview_size", "en", "The size of the preview displayed in the right-hand panel when you right-click a graph")
	set_description("preview_size", "ja", "グラフを右クリックしたときに右側のパネルで見れるプレビューのサイズ")
	

func get_setting_graph_pixel_size() -> int: return get_setting("graph_pixel_size")
func get_setting_graph_size() -> Vector2: return get_setting("graph_size")
func get_setting_preview_size() -> Vector2: return get_setting("preview_size")
