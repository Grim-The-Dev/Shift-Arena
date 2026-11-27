extends ProgressBar

var parent
var max_value_amount
var min_value_amount


func _ready() -> void:
	parent = get_parent()
	max_value_amount = parent.health
	min_value_amount = 0
	self.max_value = max_value_amount


func _process(_delta: float) -> void:
	self.value = parent.health
	if parent.health != max_value_amount:
		self.visible = true
		if parent.health == min_value_amount:
			self.visible = false
	else:
		self.visible = false
