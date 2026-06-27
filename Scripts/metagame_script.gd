class_name MetagameSetter extends Node

func meta_game_complete(gameId: String) -> void:
	if OS.has_feature("web"):
		JavaScriptBridge.eval("localStorage.setItem(\"%s\", new Date().toJSON());" % gameId)

func _ready() -> void:
	meta_game_complete("CuriousBlobfish/SpinningSquirrel")
