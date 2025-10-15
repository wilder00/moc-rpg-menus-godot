extends NinePatchRect

@export var character : CharacterItem:
  set(value):
    character = value
    $Name.text = value.title
    $Icon.texture = value.icon


func _on_mouse_entered() -> void:
  if character != null:
    owner.set_party_description(character)
  pass
