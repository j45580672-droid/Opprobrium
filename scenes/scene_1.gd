extends CanvasLayer

@onready var dialogue_box: Control = $DialogueBox
@onready var dialogue_text: Label = $DialogueBox/DialogueText

var sec = 0
var dialogue_lines: Array[String] = []
var current_line_index: int = 0
var is_active: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialogue_box.visible = false
	$DialogueBox/DialogueText.visible_characters = 0
	start_dialogue(["You were a terrible sinner,but better was
	thought of you.", 
	"and much better was said.",
	"You have been here in this prison for 1 month and three days.",
					])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_active:
		sec += 1.1
		if sec >= 1:
			sec -= 1
			$DialogueBox/DialogueText.visible_characters += 1
		if Input.is_action_pressed("Speed"):
			$DialogueBox/DialogueText.visible_characters += 3
	print(rad_to_deg(asin(0.312)))

func start_dialogue(lines: Array[String]):

	#get_tree().paused = true
	$DialogueBox/DialogueText.visible_characters = 0
	$DialogueBox/DialogueText.visible_characters += 2
	dialogue_lines = lines
	current_line_index = 0
	is_active = true
	dialogue_box.visible = true
	dialogue_text.text = dialogue_lines[current_line_index]



func _input(event):
	if not is_active:
		return
	if event.is_action_pressed("interact"):
		advance_dialogue()


func advance_dialogue():
	if current_line_index < dialogue_lines.size () -1:
		current_line_index += 1
		dialogue_text.text = dialogue_lines[current_line_index]
		$DialogueBox/DialogueText.visible_characters = 0
	else:
		is_active = false
		dialogue_box.visible
