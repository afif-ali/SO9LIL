shader_type spatial;

uniform sampler2D disp1;
uniform sampler2D disp2;
uniform vec3 color1:source_color;
uniform vec3 color2:source_color;
uniform sampler2D noise1;
uniform sampler2D noise2;
uniform sampler2D normal;


void vertex() {
	VERTEX.y += texture(disp1, UV + TIME * 0.05).r + texture(disp2, UV - TIME * 0.05).r;
}

void fragment() {
	ALBEDO = mix(color1, color2, texture(noise1, UV + TIME * 0.02).r + texture(noise2, UV - TIME * 0.02).r);
	EMISSION = mix(color1, color2, texture(noise1, UV + TIME * 0.02).r + texture(noise2, UV - TIME * 0.02).r);
	NORMAL_MAP = texture(normal, UV).rgb;
}