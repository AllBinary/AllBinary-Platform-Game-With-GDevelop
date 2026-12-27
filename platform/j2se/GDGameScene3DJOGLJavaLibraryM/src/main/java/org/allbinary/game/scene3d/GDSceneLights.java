package org.allbinary.game.scene3d;

/** Linear light attenuation and opaque box shadows shared by desktop GLSL and GLSL ES. */
class GDSceneLights {
    private static final int MAX_LIGHTS=8;
    private static final String LIGHTING =
            "uniform vec4 light[8], power[8], cone[8], params[8], lo[SHAPE_COUNT], hi[SHAPE_COUNT];\n" +
            "uniform int lights, shapes; uniform vec3 ambient;\n" +
            "bool blocked(vec3 origin,vec3 direction,float reach){\n" +
            " vec3 inverseDir=1.0/(direction+vec3(1e-7));\n" +
            " for(int j=0;j<SHAPE_COUNT;j++){ if (j>=shapes) break;\n" +
            "  vec3 d0=(lo[j].xyz-origin)*inverseDir; vec3 d1=(hi[j].xyz-origin)*inverseDir;\n" +
            "  vec3 nearPlane=min(d0,d1), farPlane=max(d0,d1);\n" +
            "  float first=max(max(nearPlane.x,nearPlane.y),nearPlane.z);\n" +
            "  float last=min(min(farPlane.x,farPlane.y),farPlane.z);\n" +
            "  if(first>0.0 && first<reach && first<=last) return true;\n" +
            " } return false;\n" +
            "}\n" +
            "vec3 illumination(vec3 pos,vec3 surfaceNormal){\n" +
            " vec3 N=normalize(surfaceNormal); vec3 amount=ambient;\n" +
            " for(int i=0;i<8;i++){ if (i>=lights) break;\n" +
            "  bool sun=light[i].w<0.0; vec3 delta=sun?light[i].xyz:light[i].xyz-pos;\n" +
            "  float distanceToLight=sun?100000.0:max(0.001,length(delta));\n" +
            "  vec3 L=normalize(delta); float cosine=max(dot(L,N),0.0); if(cosine<=0.0) continue;\n" +
            "  float strength=power[i].w*cosine;\n" +
            "  if(!sun){\n" +
            "   float range=light[i].w; if(range>0.0 && distanceToLight>=range) continue;\n" +
            "   float fade=range>0.0 ? max(0.0,1.0-pow(distanceToLight/range,4.0)) : 1.0;\n" +
            "   strength*=fade*fade/(3.14159265*max(pow(distanceToLight*0.01,params[i].x),0.01));\n" +
            "   if(cone[i].w>0.0){\n" +
            "    float c=dot(-L,cone[i].xyz); float edge=cos(cone[i].w);\n" +
            "    strength*=smoothstep(edge,max(edge+0.0001,cos(cone[i].w*(1.0-params[i].y))),c);\n" +
            "   }\n" +
            "  }\n" +
            "  if(strength>0.0 && !(params[i].z>0.5 && blocked(pos+N*0.08,L,distanceToLight))) amount+=power[i].rgb*strength;\n" +
            " }\n" +
            " return pow(max(amount,vec3(0.0)),vec3(1.0/2.2));\n" +
            "}\n";
    private static final String FRAGMENT =
            "#version 120\n" + GDSceneLights.LIGHTING +
            "uniform vec2 fogDistances; uniform vec3 fogColor; uniform float density;\n" +
            "uniform int textured; uniform sampler2D surface;\n" +
            "varying vec3 point, normal; varying vec4 tint;\n" +
            "void main(){\n" +
            " vec4 base=tint; if(textured!=0) base*=texture2D(surface,gl_TexCoord[0].xy);\n" +
            " vec3 lit=base.rgb*illumination(point,normal);\n" +
            " if(fogDistances.y>fogDistances.x) lit=mix(lit,fogColor,smoothstep(fogDistances.x,fogDistances.y,1.0/gl_FragCoord.w));\n" +
            " if(density>0.0) lit=mix(lit,fogColor,1.0-exp(-pow(density/gl_FragCoord.w,2.0)));\n" +
            " gl_FragColor=vec4(lit,base.a);\n" +
            "}\n";

    final float[] positions=new float[GDSceneLights.MAX_LIGHTS*4];
    final float[] colors=new float[GDSceneLights.MAX_LIGHTS*4];
    final float[] cones=new float[GDSceneLights.MAX_LIGHTS*4];
    final float[] parameters=new float[GDSceneLights.MAX_LIGHTS*4];
    int count;

    static float[] color(final String source) {
        final String[] parts=source.split(";");
        return new float[]{Float.parseFloat(parts[0])/255,Float.parseFloat(parts[1])/255,Float.parseFloat(parts[2])/255};
    }

    void add(final double x,final double y,final double z,final double range,final String color,final double intensity,
            final double decay,final boolean shadow,final double angle,final double pitch,final double radius,final double softness) {
        if (this.count>=GDSceneLights.MAX_LIGHTS) { throw new IllegalArgumentException("Too many native lights"); }
        final int index=this.count++*4;
        this.positions[index]=(float)x;
        this.positions[index+1]=(float)-y;
        this.positions[index+2]=(float)z;
        this.positions[index+3]=(float)range;
        final float[] rgb=GDSceneLights.color(color);
        for (int k=0;k<3;k++) { this.colors[index+k]=(float)Math.pow(rgb[k],2.2); }
        this.colors[index+3]=(float)intensity;
        this.parameters[index]=(float)decay;
        this.parameters[index+1]=(float)softness;
        this.parameters[index+2]=shadow?1:0;
        final double rotation=Math.toRadians(angle);
        final double elevation=Math.toRadians(pitch);
        this.cones[index]=(float)(Math.cos(rotation)*Math.cos(elevation));
        this.cones[index+1]=(float)(-Math.sin(rotation)*Math.cos(elevation));
        this.cones[index+2]=(float)-Math.sin(elevation);
        this.cones[index+3]=(float)Math.toRadians(radius);
    }


    static String lighting(final int capacity) {
        return GDSceneLights.LIGHTING.replace("SHAPE_COUNT", String.valueOf(capacity));
    }

    static String fragment(final int capacity,final boolean mobile) {
        final String shader=GDSceneLights.FRAGMENT.replace("SHAPE_COUNT",String.valueOf(capacity));
        if (!mobile) { return shader; }
        return shader.replace("#version 120","#version 300 es\nprecision highp float;\nin vec2 uv; out vec4 result;")
                .replace("varying ","in ").replace("texture2D(surface,gl_TexCoord[0].xy)","texture(surface,uv)")
                .replace("gl_FragColor","result");
    }
}
