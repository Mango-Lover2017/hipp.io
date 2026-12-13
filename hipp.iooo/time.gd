extends Label
@onready var label: Label = $"."
@onready var timer: Timer = $"../../../monsta spawna/Timer"
var somin: float = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	somin = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if BlobalData.player_start == true:
		if label:
			somin += delta
			label.text = str(somin)
