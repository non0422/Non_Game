extends Node2D

func _ready() -> void:


    
    # Create Button2 programmatically since it is not in the scene tree
    var button2 = Button.new()
    button2.text = "Button 2"
    button2.position = Vector2(50, 100)
    add_child(button2)
    button2.connect("pressed", Callable(self, "onButton2"))

    
    var sprite = Sprite2D.new()
    var icon =preload("res://icon.svg")
    sprite.set_texture(icon)
    sprite.name = "Icon"
    sprite.position = Vector2(300, 300)
    add_child(sprite)
    
func _process(_delta):
    var sprite = $"Icon"
    sprite.rotation += 0.01



func _on_button_pressed() -> void:
    print("Button pressed!")


func onButton2():
    print("Button 2 pressed!")



