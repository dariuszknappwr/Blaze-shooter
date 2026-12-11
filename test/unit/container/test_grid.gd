extends GutTest

var widths = [[10],[-1]]
#func test_grid_gets_wdith(params=use_parameters(widths)):
#	var grid = Grid.new(params[0],10)
#	assert_eq(grid.get_width(), params[0])
#
#func test_grid_does_not_exist_with_0_or_negative_dimensions():
#	var grid = Grid.new(-1,10)
#	assert_push_error(grid.are_dimensions_valid(-1,10), "Width and length must be greater than 0!")
