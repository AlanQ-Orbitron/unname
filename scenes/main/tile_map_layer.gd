extends TileMapLayer

@export var noiseHeightTextures: NoiseTexture2D
var noise: Noise
var noiseVauleArray: Array[float] = []

var width: int = 300
var height: int = 300

func _ready() -> void:
	noise = noiseHeightTextures.noise
	generateWorld()

func generateWorld() -> void:
	for x: int in range(width):
		for y: int in range(height):
			var noiseValue: float = noise.get_noise_2d(x, y)
			var distance: float = Vector2(x, y).distance_to(Vector2(width, height) / 2)
			var falloff: float = distance / 300
			noiseValue -= falloff / 3
			if noiseValue > 0.02:
				set_cell(Vector2(x, y), 0, Vector2(1, 0), 0)
			else:
				set_cell(Vector2(x, y), 0, Vector2(0, 0), 0)
