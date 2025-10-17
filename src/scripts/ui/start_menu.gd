extends Control


@export var menu : NinePatchRect
@export var inventory: NinePatchRect
@export var party: NinePatchRect

@export var animation_player: AnimationPlayer

@export var description: NinePatchRect
@export var party_description: NinePatchRect

enum STATE { MENU, INVENTORY, PARTY }
var ui_state = STATE.MENU

func _input(event):
  if event.is_action_pressed("ui_cancel") and not animation_player.is_playing():
    match ui_state:
      STATE.INVENTORY:
        ui_state = STATE.MENU
        toggle_visibility("inventory", "menu")
      STATE.PARTY:
        ui_state = STATE.MENU
        toggle_visibility("party", "menu")
      STATE.MENU:
        if menu.visible:
          animation_player.play("hide_menu")
        else:
          animation_player.play("show_menu")
  pass

func set_description(item: Item):
  description.find_child("Name").text = item.title
  description.find_child("Icon").texture = item.icon
  description.find_child("Description").text = item.description

func set_party_description(character: CharacterItem):
  party_description.find_child("Icon").texture = character.texture
  party_description.find_child("Description").text = character.description


func toggle_visibility(first: String, second: String):
  animation_player.play("hide_" + first)
  await animation_player.animation_finished
  animation_player.play("show_" + second)
  pass

func _on_inventory_pressed() -> void:
  ui_state = STATE.INVENTORY
  toggle_visibility("menu", "inventory")
  pass


func _on_party_pressed() -> void:
  ui_state = STATE.PARTY
  toggle_visibility("menu", "party")
  pass


func _on_quit_pressed() -> void:
  get_tree().quit()
  pass
