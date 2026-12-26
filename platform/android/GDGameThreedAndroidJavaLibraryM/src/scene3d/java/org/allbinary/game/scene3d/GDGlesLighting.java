package org.allbinary.game.scene3d;

import android.graphics.Bitmap;
import android.opengl.GLES30;
import android.opengl.GLUtils;
import android.opengl.Matrix;
import android.util.Log;
import java.io.IOException;
import java.util.ArrayList;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.HashMap;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.game.scene3d.GDGlesScene.GlesActor;

/** Shader backend for lit Scene3D volumes. The fragment calculation is shared with JOGL. */
final class GDGlesLighting extends GDSceneLights {
    private static final String VERTEX="#version 300 es\n"
            +"layout(location=0) in vec3 position; layout(location=1) in vec3 direction;\n"
            +"layout(location=2) in vec2 texcoord; layout(location=3) in vec4 color;\n"
            +"uniform mat4 projectionView, model; uniform vec3 multiplier;\n"
            +"out vec3 point, normal; out vec4 tint; out vec2 uv;\n"
            +"void main(){ vec4 p=model*vec4(position,1.0); gl_Position=projectionView*p;\n"
            +"point=p.xyz; normal=normalize(transpose(inverse(mat3(model)))*direction);\n"
            +"tint=color*vec4(multiplier,1.0); uv=texcoord; }\n";

    private final float[] projection=new float[16];
    private final float[] overlayProjection=new float[16];
    private final float[] view=new float[16];
    private final float[] combined=new float[16];
    private final float[] model=new float[16];
    private final HashMap<String,Integer> names=new HashMap<>();
    private int program;
    private final ArrayList<GDGlesMesh> sky=new ArrayList<>();

    static int compile(final int type,final String source) {
        final int shader=GLES30.glCreateShader(type);
        GLES30.glShaderSource(shader,source);
        GLES30.glCompileShader(shader);
        final int[] status=new int[1];
        GLES30.glGetShaderiv(shader,GLES30.GL_COMPILE_STATUS,status,0);
        if (status[0]==0) { throw new IllegalStateException(GLES30.glGetShaderInfoLog(shader)); }
        return shader;
    }

    private int uniform(final String key) {
        if (!this.names.containsKey(key)) { this.names.put(key,GLES30.glGetUniformLocation(this.program,key)); }
        return this.names.get(key);
    }

    static int texture(final Bitmap image,final boolean repeat) throws IOException {
        if (image==null) { throw new IOException("Invalid scene texture"); }
        final int[] id=new int[1];
        GLES30.glGenTextures(1,id,0);
        GLES30.glBindTexture(GLES30.GL_TEXTURE_2D,id[0]);
        final int mode=repeat ? GLES30.GL_REPEAT : GLES30.GL_CLAMP_TO_EDGE;
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_WRAP_S,mode);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_WRAP_T,mode);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_MIN_FILTER,GLES30.GL_LINEAR_MIPMAP_LINEAR);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_MAG_FILTER,GLES30.GL_LINEAR);
        GLUtils.texImage2D(GLES30.GL_TEXTURE_2D,0,image,0);
        GLES30.glGenerateMipmap(GLES30.GL_TEXTURE_2D);
        image.recycle();
        return id[0];
    }

    void initialize(final GDGlesScene scene,final GL10 gl) throws Exception {
        final ArrayList<GlesActor> occluders=new ArrayList<>();
        for (final GlesActor actor:scene.pieces) {
            if (actor.visible && actor.casts && !actor.model) { occluders.add(actor); }
            if (!actor.asset.isEmpty()) { scene.prepare(gl,actor); }
        }
        scene.prepareTemplates(gl);
        for (final GDGlesTerrain terrain:scene.surfaces) { terrain.uploadLit(scene.assets); }
        scene.vegetation.uploadLit();
        this.sky.clear();
        if (scene.sky.size()==6) {
            final GDGlesSky textures=new GDGlesSky(scene.assets,scene.sky);
            for (int i=0;i<6;i++) { this.sky.add(new GDGlesMesh(textures.texture(i))); }
        }
        final int n=occluders.size();
        final float[] low=new float[4*n];
        final float[] high=new float[4*n];
        for (int i=0;i<n;i++) {
            final GlesActor actor=occluders.get(i);
            low[4*i]=(float)actor.x;
            low[4*i+1]=(float)(-actor.y-actor.height);
            low[4*i+2]=(float)actor.z;
            high[4*i]=(float)(actor.x+actor.width);
            high[4*i+1]=(float)-actor.y;
            high[4*i+2]=(float)(actor.z+actor.depth);
        }
        this.names.clear();
        this.program=GLES30.glCreateProgram();
        final int vs=GDGlesLighting.compile(GLES30.GL_VERTEX_SHADER,GDGlesLighting.VERTEX);
        final int[] limit=new int[1];
        GLES30.glGetIntegerv(GLES30.GL_MAX_FRAGMENT_UNIFORM_VECTORS,limit,0);
        final boolean atlas=2*n+48>limit[0];
        String fragment=GDSceneLights.fragment(Math.max(1,n),true);
        if (!this.sky.isEmpty()) {
            fragment=fragment.replace("void main(){","uniform int sky; void main(){ if (sky!=0) { result=texture(surface,uv); return; }");
        }
        if (atlas) {
            fragment=fragment.replace(", lo["+n+"], hi["+n+"]","; uniform highp sampler2D shadowAtlas")
                    .replace("lo[j].xyz","texelFetch(shadowAtlas,ivec2(0,j),0).xyz")
                    .replace("hi[j].xyz","texelFetch(shadowAtlas,ivec2(1,j),0).xyz");
        }
        final int fs=GDGlesLighting.compile(GLES30.GL_FRAGMENT_SHADER,fragment);
        GLES30.glAttachShader(this.program,vs);
        GLES30.glAttachShader(this.program,fs);
        GLES30.glLinkProgram(this.program);
        GLES30.glDeleteShader(vs);
        GLES30.glDeleteShader(fs);
        final int[] linked=new int[1];
        GLES30.glGetProgramiv(this.program,GLES30.GL_LINK_STATUS,linked,0);
        if (linked[0]==0) { throw new IllegalStateException(GLES30.glGetProgramInfoLog(this.program)); }
        GLES30.glUseProgram(this.program);
        GLES30.glEnable(GLES30.GL_DEPTH_TEST);
        GLES30.glClearColor(scene.background[0],scene.background[1],scene.background[2],1);
        GLES30.glUniform1i(this.uniform("lights"),this.count);
        GLES30.glUniform1i(this.uniform("shapes"),n);
        GLES30.glUniform1i(this.uniform("surface"),0);
        if (atlas) {
            final FloatBuffer data=ByteBuffer.allocateDirect(32*n).order(ByteOrder.nativeOrder()).asFloatBuffer();
            for (int i=0;i<n;i++) { data.put(low,4*i,4).put(high,4*i,4); }
            data.rewind();
            final int[] texture=new int[1];
            GLES30.glActiveTexture(GLES30.GL_TEXTURE1);
            GLES30.glGenTextures(1,texture,0);
            GLES30.glBindTexture(GLES30.GL_TEXTURE_2D,texture[0]);
            GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_MIN_FILTER,GLES30.GL_NEAREST);
            GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_MAG_FILTER,GLES30.GL_NEAREST);
            GLES30.glTexImage2D(GLES30.GL_TEXTURE_2D,0,GLES30.GL_RGBA32F,2,n,0,GLES30.GL_RGBA,GLES30.GL_FLOAT,data);
            GLES30.glUniform1i(this.uniform("shadowAtlas"),1);
            GLES30.glActiveTexture(GLES30.GL_TEXTURE0);
        } else if (n>0) {
            GLES30.glUniform4fv(this.uniform("lo"),n,low,0);
            GLES30.glUniform4fv(this.uniform("hi"),n,high,0);
        }
        GLES30.glUniform4fv(this.uniform("light"),this.count,this.positions,0);
        GLES30.glUniform4fv(this.uniform("power"),this.count,this.colors,0);
        GLES30.glUniform4fv(this.uniform("cone"),this.count,this.cones,0);
        GLES30.glUniform4fv(this.uniform("params"),this.count,this.parameters,0);
        final float ambient=(float)scene.ambient;
        GLES30.glUniform3f(this.uniform("ambient"),ambient,ambient,ambient);
        Log.i(GDGlesScene.TAG,scene.title+" lights="+this.count+" occluders="+n+" meshes="+scene.meshes.size());
    }

    void resize(final int width,final int height,final double fov,final double near,final double far) {
        GLES30.glViewport(0,0,width,height);
        Matrix.perspectiveM(this.projection,0,(float)fov,(float)width/height,(float)near,(float)far);
    }

    void draw(final GDGlesScene scene,final float x,final float y,final float z,final float a,
            final float b,final float c,final float s) {
        GLES30.glUseProgram(this.program);
        GLES30.glUniform1i(this.uniform("lights"),this.count);
        final float ambient=(float)scene.ambient;
        GLES30.glUniform3f(this.uniform("ambient"),ambient,ambient,ambient);
        GLES30.glUniform4fv(this.uniform("light"),this.count,this.positions,0);
        GLES30.glUniform4fv(this.uniform("power"),this.count,this.colors,0);
        GLES30.glUniform4fv(this.uniform("cone"),this.count,this.cones,0);
        GLES30.glUniform2f(this.uniform("fogDistances"),scene.fogNear,scene.fogActive ? scene.fogFar : 0);
        GLES30.glUniform3fv(this.uniform("fogColor"),1,scene.fogColor,0);
        GLES30.glUniform1f(this.uniform("density"),scene.fogActive ? (float)scene.fogDensity : 0);
        GLES30.glClear(GLES30.GL_COLOR_BUFFER_BIT|GLES30.GL_DEPTH_BUFFER_BIT);
        Matrix.setLookAtM(this.view,0,x,y,z,x+a*c,y+b*c,z-s,a*s,b*s,c);
        Matrix.multiplyMM(this.combined,0,this.projection,0,this.view,0);
        GLES30.glUniformMatrix4fv(this.uniform("projectionView"),1,false,this.combined,0);
        if (!this.sky.isEmpty()) {
            GLES30.glDisable(GLES30.GL_DEPTH_TEST);
            GLES30.glUniform1i(this.uniform("sky"),1);
            final float radius=(float)(scene.far*0.4);
            for (int i=0;i<this.sky.size();i++) {
                Matrix.setIdentityM(this.model,0);
                Matrix.translateM(this.model,0,x,y,z);
                Matrix.scaleM(this.model,0,radius,radius,radius);
                if (i<4) { Matrix.rotateM(this.model,0,-90*i,0,0,1); }
                else { Matrix.rotateM(this.model,0,i==4 ? 90 : -90,1,0,0); }
                GLES30.glUniformMatrix4fv(this.uniform("model"),1,false,this.model,0);
                this.sky.get(i).drawLit(this.uniform("textured"));
            }
            GLES30.glUniform1i(this.uniform("sky"),0);
            GLES30.glEnable(GLES30.GL_DEPTH_TEST);
        }
        if (!scene.surfaces.isEmpty()) {
            Matrix.setIdentityM(this.model,0);
            GLES30.glUniformMatrix4fv(this.uniform("model"),1,false,this.model,0);
            GLES30.glUniform3f(this.uniform("multiplier"),1,1,1);
            for (final GDGlesTerrain terrain:scene.surfaces) { terrain.drawLit(this.uniform("textured")); }
            scene.vegetation.drawLit(this.uniform("textured"));
        }
        boolean foreground=false;
        for (int pass=0;pass<3;pass++) {
            if (pass==2) {
                GLES30.glDisable(GLES30.GL_BLEND);
                GLES30.glDepthMask(true);
            }
            if (pass==1) {
                GLES30.glEnable(GLES30.GL_BLEND);
                GLES30.glBlendFunc(GLES30.GL_SRC_ALPHA,GLES30.GL_ONE_MINUS_SRC_ALPHA);
                GLES30.glDepthMask(false);
            }
            for (final GlesActor actor:scene.pieces) {
                if (!actor.hasFace || !actor.visible || !scene.layerVisible(actor.layer) || actor.eye || actor.asset.isEmpty()) { continue; }
                if (pass==2) {
                    if (!actor.model || actor.overlayFov<=0) { continue; }
                    if (!foreground) {
                        foreground=true;
                        GLES30.glClear(GLES30.GL_DEPTH_BUFFER_BIT);
                        GLES30.glUniform1i(this.uniform("lights"),0);
                        GLES30.glUniform1f(this.uniform("density"),0);
                        GLES30.glUniform2f(this.uniform("fogDistances"),0,0);
                    }
                    final float intensity=(float)actor.overlayAmbient;
                    GLES30.glUniform3f(this.uniform("ambient"),intensity,intensity,intensity);
                    Matrix.perspectiveM(this.overlayProjection,0,(float)actor.overlayFov,(float)scene.screenAspect(),(float)scene.near,(float)scene.far);
                    Matrix.translateM(this.overlayProjection,0,-scene.width/2f,scene.height/2f,(float)-scene.overlayDistance(actor));
                    GLES30.glUniformMatrix4fv(this.uniform("projectionView"),1,false,this.overlayProjection,0);
                } else {
                    if (actor.overlayFov>0 || actor.transparent!=(pass==1)) { continue; }
                    if (!actor.transparent && actor.encloses(x,-y,z)) { continue; }
                }
                final GDGlesMesh mesh=scene.meshes.get(actor.textureKey);
                Matrix.setIdentityM(this.model,0);
                Matrix.translateM(this.model,0,(float)actor.x,(float)-actor.y,(float)actor.z);
                if (!actor.model) { Matrix.translateM(this.model,0,(float)actor.width/2,(float)-actor.height/2,(float)actor.depth/2); }
                final double shake=actor.shakeUntil>scene.timeFromStart() ? 4*Math.sin(380*scene.timeFromStart()) : 0;
                Matrix.rotateM(this.model,0,(float)(-actor.angle+shake),0,0,1);
                Matrix.rotateM(this.model,0,(float)actor.rotationY,0,1,0);
                Matrix.rotateM(this.model,0,(float)actor.rotationX,1,0,0);
                Matrix.rotateM(this.model,0,(float)actor.modelRotationZ,0,0,1);
                Matrix.rotateM(this.model,0,(float)actor.modelRotationX,1,0,0);
                if (!actor.model) { Matrix.translateM(this.model,0,(float)-actor.width/2,(float)actor.height/2,(float)-actor.depth/2); }
                mesh.transform(this.model,actor);
                GLES30.glUniformMatrix4fv(this.uniform("model"),1,false,this.model,0);
                GLES30.glUniform3fv(this.uniform("multiplier"),1,actor.tint,0);
                mesh.drawLit(this.uniform("textured"));
            }
        }
        GLES30.glDisable(GLES30.GL_BLEND);
        GLES30.glDepthMask(true);
    }
}
