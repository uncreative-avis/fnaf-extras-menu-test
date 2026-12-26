extends MarginContainer

@export var characters_list: Array[ExtrasCharacterInfo]

var current_index: int = 0:
	set(new_index):
		current_index = clampi(new_index, 0, characters_list.size() - 1)
		_update_character()

@onready var character_sprite: TextureRect = %CharacterSprite
@onready var character_name: Label = %CharacterName
@onready var character_pronouns: Label = %CharacterPronouns
@onready var character_description: RichTextLabel = %CharacterDescription
@onready var previous_button: Button = %PreviousButton
@onready var next_button: Button = %NextButton

func _ready() -> void:
	_update_character()
	previous_button.pressed.connect(_on_character_changed.bind(-1))
	next_button.pressed.connect(_on_character_changed.bind(1))

func _on_character_changed(index_change: int = 1) -> void:
	current_index += index_change

func _update_character() -> void:
	Input.start_joy_vibration(0, 0.5, 0.0, 0.05)
	
	character_sprite.show()
	character_name.show()
	character_pronouns.show()
	character_description.show()
	
	var current_character: ExtrasCharacterInfo = characters_list.get(current_index)
	
	if current_character.sprite:
		character_sprite.texture = current_character.sprite
	else:
		character_sprite.hide()
	
	if current_character.name:
		character_name.text = current_character.name
	else:
		character_name.hide()
		
	if current_character.pronouns:
		character_pronouns.text = current_character.pronouns
	else:
		character_pronouns.hide()
		
	if current_character.description:
		character_description.text = current_character.description
	else:
		character_description.hide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("tab_previous"):
		_on_character_changed(-1)
	if event.is_action_pressed("tab_next"):
		_on_character_changed(1)
