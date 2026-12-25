@tool
class_name ControllerPrompt
extends HBoxContainer

enum ExtraPrompt {
	NONE,
	HOLD,
	MASH,
}

const EXTRA_PROMPTS: Dictionary[ExtraPrompt, String] = {
	ExtraPrompt.HOLD: "(HOLD)",
	ExtraPrompt.MASH: "(MASH)",
}

@export var prompt: String:
	set(value):
		prompt = value
		_update()

@export var icon: ControllerIconTexture:
	set(value):
		icon = value
		_update()

@export var extra_prompt: ExtraPrompt:
	set(value):
		extra_prompt = value
		_update()

@export_category("Show for Inputs")

## Should this prompt be shown on keyboard?
@export var show_for_keyboard: bool = true:
	set(value):
		show_for_keyboard = value
		_update()

## Should this prompt be shown on controller?
@export var show_for_controller: bool = true:
	set(value):
		show_for_controller = value
		_update()


@onready var prompt_icon: TextureRect = %PromptIcon
@onready var prompt_label: Label = %PromptLabel
@onready var extra_prompt_label: Label = %ExtraPromptLabel

func _ready() -> void:
	_update()
	
	if Engine.is_editor_hint():
		return
	
	ControllerIcons.input_type_changed.connect(_on_input_type_changed)

func _update() -> void:
	if not is_node_ready():
		return
	
	_on_input_type_changed(ControllerIcons.get_last_input_type(), 1)
	
	if icon:
		prompt_icon.show()
		prompt_icon.texture = icon
	else:
		prompt_icon.hide()
		
	if prompt:
		prompt_label.show()
		prompt_label.text = prompt
	else:
		prompt_label.hide()
	
	if extra_prompt == ExtraPrompt.NONE:
		extra_prompt_label.hide()
	else:
		extra_prompt_label.show()
		extra_prompt_label.text = EXTRA_PROMPTS.get(extra_prompt)

func _on_input_type_changed(input_type: ControllerIcons.InputType, _controller: int) -> void:
	if Engine.is_editor_hint():
		return
	
	var last_input_was_controller: bool = (
		input_type == ControllerIcons.InputType.CONTROLLER
	)
	var last_input_was_keyboard: bool = (
		input_type == ControllerIcons.InputType.KEYBOARD_MOUSE
	)
	
	if show_for_keyboard and show_for_controller:
		visible = true
	elif show_for_keyboard:
		visible = last_input_was_keyboard
	elif show_for_controller:
		visible = last_input_was_controller
