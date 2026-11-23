extends RefCounted
class_name FileLoader

func loadFile(path: String):
	if( !FileAccess.file_exists(path) ):
		push_error("File does not exist!")
		return null
		
	var file = FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("Cannot open file: " + path + ". Check if file exists and is correct")
		return null
	
	var text  = file.get_as_text()
	file.close()
	
	if (text.is_empty()):
		push_error("File is empty!")
		return null
