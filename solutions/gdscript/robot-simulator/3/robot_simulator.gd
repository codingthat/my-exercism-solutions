@export var position : Vector2i
@export var direction : Vector2i
# north here is DOWN (positive y value)
var directions = [Vector2i.DOWN, Vector2i.RIGHT, Vector2i.UP, Vector2i.LEFT]

func move(instructions: String):
	for i in len(instructions):
		var cur = instructions[i]
		if cur == "R":
			direction = directions[(directions.find(direction) + 1) % 4]
		elif cur == "L":
			direction = directions[directions.find(direction) - 1]
		else:
			position += direction