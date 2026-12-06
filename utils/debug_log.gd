extends RefCounted
class_name DebugLog

static func debug(message: String) -> void:
	print(Time.get_datetime_string_from_system() + " || " + message)

static func warning(message: String) -> void:
	print_rich("[color=goldenrod]%s[/color]" % [Time.get_datetime_string_from_system() + " || " + message]) 

static func error(message: String) -> void:
	print_rich("[color=dark_red]%s[/color]" % [Time.get_datetime_string_from_system() + " || " + message]) 
