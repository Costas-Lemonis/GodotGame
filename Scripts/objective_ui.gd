# OBJECTIVES UI
# Shows the two goals (painting and statue) and marks them "DONE" when finished..
extends CanvasLayer

@onready var painting_label: Label = $Panel/VBoxContainer/PaintingObjective
@onready var statue_label: Label = $Panel/VBoxContainer/StatueObjective

var painting_completed = false
var statue_completed = false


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

	if painting_completed and statue_completed:
		print("ALL OBJECTIVES COMPLETED!")
