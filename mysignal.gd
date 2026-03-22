extends Button

signal mysignal(a, b)

func _ready():
	connect("mysignal", Callable(self, "onmysignal"))
	connect("pressed", Callable(self, "onbutton"))


func onmysignal(a, b):
	print("a:" + str(a))
	print("b:" + str(b)) 


func onbutton():
	emit_signal("mysignal", 1, 2)
