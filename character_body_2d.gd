extends CharacterBody2D

@export var speed = 400
@export var push_force = 100.0

var screen_size

func _ready():
    screen_size = get_viewport_rect().size

func _physics_process(_delta):
    var input_velocity = Vector2.ZERO
    if Input.is_action_pressed("ui_right"):
        input_velocity.x += 1
    if Input.is_action_pressed("ui_left"):
        input_velocity.x -= 1
    if Input.is_action_pressed("ui_down"):
        input_velocity.y += 1
    if Input.is_action_pressed("ui_up"):
        input_velocity.y -= 1
    
    if input_velocity.length() <= 0:
        return

    var collision = move_and_collide(input_velocity.normalized() * speed * _delta)
    if collision:
        print(collision.get_collider().name)
        var collider = collision.get_collider()
        if collider is RigidBody2D:
             # 向碰撞的反方向施加力，实现“推动”效果
            collider.apply_central_impulse(-collision.get_normal() * push_force)
