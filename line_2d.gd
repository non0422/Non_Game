extends Line2D


@onready var target = $"../Icon"
var last_pos = Vector2.ZERO

func _ready():
	if target:
		last_pos = target.position

func _process(_delta):
	if not target: return
	
	var current_pos = target.position
	var diff = current_pos - last_pos
	
	# 移动时添加点 (阈值设为 2.0 避免极微小移动也加点)
	if diff.length() > 2.0:
		# 简化逻辑：直接反向偏移 60 像素 (约为 Icon 半径)
		# 这样线就会出现在 Icon 的边缘（屁股后面）
		add_point(current_pos - diff.normalized() * 60)
		last_pos = current_pos
	
	# 拖尾消散逻辑：
	# 1. 限制最大长度 (超过20个点就移除旧的)
	# 2. 停止移动时也要移除点，实现“消散”效果
	if get_point_count() > 20:
		remove_point(0)
	elif diff.length() < 1.0 and get_point_count() > 0:
		remove_point(0)
