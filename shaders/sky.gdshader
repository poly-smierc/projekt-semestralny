shader_type canvas_item;

uniform float darken : hint_range(0.0, 1.0, 0.01);
uniform float transition : hint_range(0.0, 1.0, 0.01);
uniform float desaturation : hint_range(0.0, 1.0, 0.01);

vec3 desaturate(vec3 input, float mul) 
{
	float gray = dot(input, vec3(0.11, 0.55, 0.33));
    return mix(vec3(gray), input, 1.0-mul);
}

void fragment() {
	COLOR.rgb -= mix(vec3(0), vec3(darken), transition);
	COLOR.rgb = desaturate(COLOR.rgb, transition*desaturation);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
