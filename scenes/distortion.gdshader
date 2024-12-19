shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE: hint_screen_texture;
uniform sampler2D distortionTexture;

void fragment() {
	vec2 distortedUV = SCREEN_UV * 0.95 + texture(distortionTexture, UV).rg * 0.05;
	//vec2 distortedUV = SCREEN_UV + texture(distortionTexture, UV).b * 0.4;
	vec4 screenColour = texture(SCREEN_TEXTURE, distortedUV);
	COLOR = screenColour;
}

//void light() {
	// Called for every pixel for every light affecting the CanvasItem.
	// Uncomment to replace the default light processing function with this one.
//}
