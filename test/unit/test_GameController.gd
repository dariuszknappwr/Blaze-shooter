extends GutTest

var gameController
var loadedGrid
func before_each():
	gameController = GameController.new()
	loadedGrid = gameController.get_next_level_grid()

func test_load_level_getsWidthAndLength():
	var masterSampleGrid = Grid.new(10,11)
	var master_sample_grid_width = masterSampleGrid.get_width()
	var loaded_grid_width = loadedGrid.get_width()
	assert_eq(master_sample_grid_width, loaded_grid_width)
	assert_eq(masterSampleGrid.get_length(), loadedGrid.get_length())

func test_load_level_getsWidthAndLength2():
	var correctGrid = Grid.new(5,12)
	assert_eq(correctGrid.get_width(), loadedGrid.get_width())
	assert_eq(correctGrid.get_length(), loadedGrid.get_length())

func test_load_level_validates_too_small_out_of_bounds_index():
	var index = -7
	var level = gameController.load_next_level()
	var levels = [level]
	gameController.load_level(levels.size())
	assert_push_error("Invalid level index: %d. Out of bounds[0,%d]" % index %levels.size)
