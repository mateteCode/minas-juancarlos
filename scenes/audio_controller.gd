extends Node
# Referencias a los reproductores de audio
@onready var music_player = $MusicPlayer
@onready var sfx_player = $SfxPlayer

# Diccionarios para almacenar los archivos de audio
# Esto es más escalable que tener variables individuales
var music_dict = {}
var sfx_dict = {}

# Variables para controlar el volumen
var music_volume = 0.5
var sfx_volume = 0.8

# Puedes usar estas variables para almacenar los nombres de archivos de música/SFX
# @export var music_paths: Dictionary
# @export var sfx_paths: Dictionary

var current_music_name_is_playing : String

func _ready():
	# Carga los archivos de audio al inicio del juego.
	# Ajusta las rutas según tu proyecto.
	load_audio_files()

func load_audio_files():
	# Carga toda la música y SFX.
	# Puedes usar un archivo JSON o un array para automatizar esto.
	music_dict["main_theme"] = preload("res://art/music/along-the-wayside.mp3")
	
	#sfx_dict["hit"] = preload("res://assets/audio/sfx/hit.wav")
	#sfx_dict["jump"] = preload("res://assets/audio/sfx/jump.wav")
	#sfx_dict["coin"] = preload("res://assets/audio/sfx/coin.wav")
	
	# También puedes cargarlos dinámicamente si no usas 'preload'.
	# music_dict["main_theme"] = load("res://assets/audio/music/main_theme.ogg")

### Funciones de Música ###
func play_music(music_name: String):
	if music_player.playing and music_name == current_music_name_is_playing:
		print("Ya se está reproduciendo la misma música")
		return
	if music_dict.has(music_name):
		music_player.stream = music_dict[music_name]
		music_player.stream
		music_player.play()
		current_music_name_is_playing = music_name
	else:
		print("Música no encontrada: " + music_name)

func stop_music():
	music_player.stop()

func set_music_volume(volume: float):
	music_volume = clamp(volume, 0.0, 1.0)
	music_player.volume_db = linear_to_db(music_volume)

### Funciones de SFX ###
func play_sfx(sfx_name: String):
	if sfx_dict.has(sfx_name):
		sfx_player.stream = sfx_dict[sfx_name]
		sfx_player.play()
	else:
		print("SFX no encontrado: " + sfx_name)

func set_sfx_volume(volume: float):
	sfx_volume = clamp(volume, 0.0, 1.0)
	sfx_player.volume_db = linear_to_db(sfx_volume)
