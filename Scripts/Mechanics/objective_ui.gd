# OBJECTIVES UI
# Shows the two goals (painting and statue) and marks them "DONE" when finished..
extends CanvasLayer

@onready var painting_label: Label = $Panel/VBoxContainer/PaintingObjective
@onready var statue_label: Label = $Panel/VBoxContainer/StatueObjective
@onready var generator_label: Label = $Panel/VBoxContainer/GeneratorObjective

var painting_completed = false
var statue_completed = false
var generator_completed = false


func _ready() -> void:
	# Group lets placement spots find this UI
	add_to_group("objective_ui")
	update_objectives()


# Called by a placement spot when its item is placed
func complete_objective(objective_id: String) -> void:

	match objective_id:
		"painting":
			painting_completed = true

		"statue":
			statue_completed = true
			
		"generator":
			generator_completed = true
	update_objectives()


# Refreshes the label texts
func update_objectives() -> void:

	if painting_completed:
		painting_label.text = "Restore the Painting - DONE"
	else:
		painting_label.text = "Restore the Painting"

	if statue_completed:
		statue_label.text = "Restore the Statue - DONE"
	else:
		statue_label.text = "Restore the Statue"
	
	if generator_completed:
		generator_label.text = "Activate the Generator - DONE"
	else:
		generator_label.text = "Activate the Generator"	

	if painting_completed and statue_completed and generator_completed:
		print("ALL OBJECTIVES COMPLETED!")
