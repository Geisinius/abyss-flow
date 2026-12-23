#version 440
layout(location=0) in vec2 qt_TexCoord0;
layout(location=0) out vec4 color;
layout(std140,binding=0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float ratio;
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
    vec4 spark0, spark1, spark2, spark3, spark4, spark5, spark6, spark7;
    vec4 spark8, spark9, spark10, spark11, spark12, spark13, spark14, spark15;
};
float pulse(vec4 s, vec2 p, float contour) {
    vec2 delta = p-s.xy;
    return s.z == contour ? max(0.,1.-dot(delta,delta)*29.)*s.w : 0.;
}
void main() {
    vec2 p = qt_TexCoord0 * vec2(ratio,1.) * 10. + vec2(driftX,driftY);
    p += 1.6*vec2(cos(phase),sin(phase)) + .45*sin(.65*p.yx + vec2(2.,-3.)*phase);
    vec2 q = p + .72*sin(p.yx*1.41 + vec2(1.,3.)) + .21*cos(p*2.7+p.yx);
    float h = sin(q.x+q.y*.61+morph)+cos(q.y*1.72-q.x*.35-morph)
              +.56*sin(q.x*2.1-q.y*.7)+.21*cos(p.x*3.1+p.y*2.3);
    float level = h*1.92*density;
    float d = abs(fract(level+.5)-.5);
    float w = thickness*clamp(length(vec2(dFdx(level),dFdy(level))),.009,.095);
    float line = exp(-1.3*d*d/(w*w));
    float c = floor(level+.5);
    float flash = 0.;
    if (glowMode < .5) {
        float a = sin(p.x*1.45+p.y*1.1+phase*6.) + cos(p.y*1.9-p.x*.76-phase*8.)
                  + .51*sin(q.x*3.+q.y*2.+phase*4.);
        flash = smoothstep(1.82,2.48,a);
    } else if (glowMode < 1.5) {
        // A shared moving front, slightly delayed on neighboring contours.
        float along = 1.65*p.x + .83*p.y + .56*sin(p.y*1.2 + morph);
        float wave = cos(along + .24*c - phase*16.);
        float envelope = sin(1.31*p.y - .62*p.x + phase*3. + .4*sin(q.x));
        flash = smoothstep(.72,.995,wave)*smoothstep(-.48,.76,envelope);
    } else if (d < 7.*w) {
        vec4 sparks[16] = vec4[](spark0,spark1,spark2,spark3,spark4,spark5,spark6,spark7,
                                  spark8,spark9,spark10,spark11,spark12,spark13,spark14,spark15);
        for (int i=0;i<16;++i) flash=max(flash,pulse(sparks[i],p,c));
        flash = smoothstep(0.,1.,flash);
    }
    float intensity = flash*(1.1*line+.19*exp(-.10*d*d/(w*w)));
    vec3 neon = mix(accentA.rgb,accentB.rgb,smoothstep(.32,.98,intensity));
    vec3 base = baseTint.rgb*(.68+.32*sin(h+p.y));
    vec3 rgb = brightness*(base*line + glow*neon*intensity);
    // Keep the gaps fully black, including on high-bit-depth outputs.
    if (d >= 7.*w || max(max(rgb.r,rgb.g),rgb.b) < .5/255.)
        rgb = vec3(0.);
    color = vec4(rgb,1.)*qt_Opacity;
}
