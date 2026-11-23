extends GutTest

var pathEmptyFile = "res://test/test_files/empty_test_file.txt"
var pathFileNotExisting = "res://test/test_files/fileThatDoesNotExist.txt"
var pathWhiteCharactersFile = "res://test/test_files/white_characters_test_file.txt"
var loader = null

func before_all():
	loader = FileLoader.new()
	var file = FileAccess.open(pathFileNotExisting, FileAccess.READ)
	if file != null:
		gut.p("error - file exists before starting the test!")

func test_loadFile_when_emptyFileLoaded():
	var grid = loader.loadFile(pathEmptyFile)
	assert_push_error("File is empty!")

func test_pushErrorFileNotFound_when_fileDoesNotExist():
	loader.loadFile(pathFileNotExisting)
	assert_push_error("File does not exist!")

func test_loadFile_when_whiteCharactersFileLoaded():
	loader.loadFile(pathWhiteCharactersFile)
	assert_push_error("File not valid")
