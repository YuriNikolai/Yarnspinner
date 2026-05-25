extends Node

#Special characters will break if csv is edited without making sure it's saved as UTF-8, for example with a quick Excel edit
@onready var data : Resource = preload("res://databases/unmemberstates.csv")
@onready var text_edit_read_only : Node = $"../ColorRect/TextReadOnly"
var output : String
var array2d = []
var array1d = []

func _ready():
	array2d = data.records
	array_flatten()
	output = str(array1d[166]) #add-on converts CSVs to an array of string arrays, so we need to access this as a 2D array or flatten it

	text_edit_read_only.editable = false
	text_edit_read_only.placeholder_text = "Selectable result shows up here..."
	text_edit_read_only.text = output


func array_flatten():
	for i in array2d.size():
		array1d = array1d + array2d[i]
	print_rich(array1d)
