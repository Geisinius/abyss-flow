#version 440
layout(location=0) in vec2 qt_TexCoord0;
layout(location=0) out vec4 color;
layout(std140,binding=0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec2 span;
    float phase;
    float thickness;
    float density;
    float brightness;
    float glow;
    vec4 baseTint;
    vec4 accentA;
    vec4 accentB;
    float driftX;
    float driftY;
    float morph;
    float glowMode;
    float originX;
    float originY;
    float orbitX;
    float orbitY;
    vec4 spark0, spark1, spark2, spark3, spark4, spark5, spark6, spark7;
    vec4 spark8, spark9, spark10, spark11, spark12, spark13, spark14, spark15;
};
float pulse(vec4 s, vec2 p, float contour) {
    vec2 delta = p-s.xy;
    return s.z == contour ? max(0.,1.-dot(delta,delta)*29.)*s.w : 0.;
}
void main() {
    vec2 p = qt_TexCoord0 * span + vec2(originX,originY) + vec2(driftX,driftY);
    p += vec2(orbitX,orbitY) + .45*sin(.65*p.yx + vec2(2.,-3.)*phase);
    vec2 q = p + .72*sin(p.yx*1.41 + vec2(1.,3.)) + .21*cos(p*2.7+p.yx);
    float h = sin(q.x+q.y*.61+morph)+cos(q.y*1.72-q.x*.35-morph)
              +.56*sin(q.x*2.1-q.y*.7)+.21*cos(p.x*3.1+p.y*2.3);
    float level = h*1.92*density;
    float c = floor(level+.5);
    float d = abs(level-c);
    // Both falloffs use squared distance. Keep width squared throughout.
    vec2 gradient = vec2(dFdx(level),dFdy(level));
    float width2 = thickness*thickness*clamp(dot(gradient,gradient),.009*.009,.095*.095);
    // Keep derivatives above the branch. Outside this radius even the
    // widest halo was clipped to black in the original shader.
    color = vec4(0.,0.,0.,qt_Opacity);
    if (d*d >= 49.*width2) return;
    float r2 = d*d/width2;
    float flash = 0.;
    if (glow <= 0.) {
        flash = 0.;
    } else if (glowMode < .5) {
        float a = sin(p.x*1.45+p.y*1.1+phase*6.) + cos(p.y*1.9-p.x*.76-phase*8.)
                  + .51*sin(q.x*3.+q.y*2.+phase*4.);
        flash = smoothstep(1.82,2.48,a);
    } else if (glowMode < 1.5) {
        // A shared moving front, slightly delayed on neighboring contours.
        float along = 1.65*p.x + .83*p.y + .56*sin(p.y*1.2 + morph);
        float wave = cos(along + .24*c - phase*16.);
        if (wave > .72) {
            float envelope = sin(1.31*p.y - .62*p.x + phase*3. + .4*sin(q.x));
            flash = smoothstep(.72,.995,wave)*smoothstep(-.48,.76,envelope);
        }
    } else {
        vec4 sparks[16] = vec4[](spark0,spark1,spark2,spark3,spark4,spark5,spark6,spark7,
                                  spark8,spark9,spark10,spark11,spark12,spark13,spark14,spark15);
        for (int i=0;i<16;++i) flash=max(flash,pulse(sparks[i],p,c));
        flash = smoothstep(0.,1.,flash);
    }
    // At 3 widths the bare line is below the black cutoff even at 250%.
    if (flash == 0. && r2 >= 9.) return;
    float line = exp(-1.3*r2);
    vec3 base = baseTint.rgb*(.68+.32*sin(h+p.y));
    vec3 rgb = base*line;
    if (flash > 0.) {
        float intensity = flash*(1.1*line+.19*exp(-.10*r2));
        vec3 neon = mix(accentA.rgb,accentB.rgb,smoothstep(.32,.98,intensity));
        rgb += glow*neon*intensity;
    }
    rgb *= brightness;
    // Keep the gaps fully black, including on high-bit-depth outputs.
    if (max(max(rgb.r,rgb.g),rgb.b) >= .5/255.)
        color = vec4(rgb,1.)*qt_Opacity;
}
