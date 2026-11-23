extends GutTest

var pathNonEmptyFile = "res://test/test_files/non_empty_test_file.txt"

var loader = null

func before_all():
	loader =  GridLoader.new()

func test_loadFile_when_nonEmptyFileLoaded():
	var grid = loader.load_from_file(pathNonEmptyFile)
	assert_not_null(grid)
