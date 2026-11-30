//codigo feito com auxilio de ia

shader_type canvas_item;

uniform sampler2D tela : hint_screen_texture, filter_nearest;
uniform vec3 tom = vec3(1.0);
uniform float intensidade : hint_range(0.0, 1.0) = 0.35;
uniform float brilho : hint_range(1.0, 4.0) = 2.0;

const vec3 paleta[11] = vec3[](
	vec3(0.000, 0.000, 0.000),  // #000000
	vec3(1.000, 1.000, 1.000),  // #FFFFFF
	vec3(1.000, 0.820, 0.224),  // #FFD139
	vec3(1.000, 0.922, 0.749),  // #FFEBBF
	vec3(0.949, 0.365, 0.208),  // #F25D35
	vec3(0.992, 0.690, 0.678),  // #FDB0AD
	vec3(0.541, 0.788, 0.549),  // #8AC98C
	vec3(0.537, 0.718, 0.843),  // #89B7D7
	vec3(0.388, 0.612, 0.690),  // #639CB0
	vec3(0.659, 0.612, 0.690),  // #A89CB0
	vec3(0.388, 0.412, 0.675)   // #6369AC
);

void fragment() {
	vec3 cor = texture(tela, SCREEN_UV).rgb / max(tom, vec3(0.01));
	vec3 cor_clara = min(cor * brilho, vec3(1.0));

	vec3 mais_proxima = paleta[0];
	float menor_distancia = distance(cor, paleta[0]);

	for (int i = 1; i < 11; i++) {
		float d = distance(cor_clara, paleta[i]);
		if (d < menor_distancia) {
			menor_distancia = d;
			mais_proxima = paleta[i];
		}
	}

	COLOR = vec4(mix(cor, mais_proxima, intensidade) * tom, 1.0);
}