//codigo feito com auxilio de ia e principalemnte por este guia https://godotshaders.com/shader/wobble-shake-with-adjustable-speed-and-amplitude/
shader_type canvas_item;

uniform sampler2D tela : hint_screen_texture, filter_nearest;
uniform float forca : hint_range(0.0, 0.02) = 0.003;
uniform float velocidade = 2.0;
uniform float frequencia = 20.0;

void fragment() {
	vec2 uv = SCREEN_UV;
	uv.x += sin(SCREEN_UV.y * frequencia + TIME * velocidade) * forca;
	uv.y += cos(SCREEN_UV.y * frequencia + TIME * velocidade) * forca;
	COLOR = texture(tela, uv);
}