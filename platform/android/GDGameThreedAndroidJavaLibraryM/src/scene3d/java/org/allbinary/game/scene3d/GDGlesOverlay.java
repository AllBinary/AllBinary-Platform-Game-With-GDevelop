package org.allbinary.game.scene3d;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.opengl.GLES30;
import android.opengl.GLUtils;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import org.allbinary.game.scene3d.GDSceneEventState.Emitter;
import org.allbinary.game.scene3d.GDSceneEventState.Particle;
import org.allbinary.game.scene3d.GDGlesScene.GlesButton;
import org.allbinary.game.scene3d.GDGlesScene.GlesStick;

/** Screen-space layer for GLES 3. Upload only when a label or a button changes. */
final class GDGlesOverlay {
    private static final String VERTEX="#version 300 es\n"
            +"out vec2 uv; void main(){ uv=vec2(float(gl_VertexID&1), float(gl_VertexID>>1));"
            +"gl_Position=vec4(uv.x*2.-1.,1.-uv.y*2.,0.,1.); }";
    private static final String FRAGMENT="#version 300 es\nprecision highp float;\n"
            +"uniform sampler2D overlayImage;uniform float time,noiseAmount,darkening;in vec2 uv;out vec4 result;\n"
            +"void main(){vec4 pixel=texture(overlayImage,uv);"
            +"float grain=fract(sin(dot(floor(gl_FragCoord.xy/2.),vec2(12.9898,78.233))+time)*43758.5453);"
            +"float scan=.7+.3*sin(gl_FragCoord.y*1.57);float a=clamp(noiseAmount+darkening,0.,1.);"
            +"result=vec4(pixel.rgb+(1.-pixel.a)*grain*scan*noiseAmount,pixel.a+(1.-pixel.a)*a);}";
    private final HashMap<String,Bitmap> icons=new HashMap<>();
    private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final RectF box=new RectF();
    private final Paint particlePaint=new Paint(Paint.FILTER_BITMAP_FLAG);
    private Bitmap frame=Bitmap.createBitmap(1,1,Bitmap.Config.ARGB_8888);
    private Canvas canvas=new Canvas(this.frame);
    private int program;
    private int texture;
    private String previous="";

    private Bitmap load(final GDGlesScene scene,final String key) throws IOException {
        if (!this.icons.containsKey(key)) {
            try (final InputStream input=scene.assets.open(GDGlesScene.ROOT+key)) {
                final Bitmap icon=BitmapFactory.decodeStream(input);
                if (icon==null) { throw new IOException("Invalid overlay image "+key); }
                this.icons.put(key,icon);
            }
        }
        return this.icons.get(key);
    }

    void initialize(final GDGlesScene scene) throws IOException {
        this.frame.recycle();
        this.frame=Bitmap.createBitmap(scene.width,scene.height,Bitmap.Config.ARGB_8888);
        this.canvas=new Canvas(this.frame);
        this.previous="";
        for (final Emitter emitter:scene.emitters.values()) { this.load(scene,emitter.image); }
        for (final GlesButton button:scene.buttons) {
            final Bitmap icon=this.load(scene,button.asset);
            if (button.width<=0) { button.width=icon.getWidth(); }
            if (button.height<=0) { button.height=icon.getHeight(); }
            if (!button.hover.isEmpty()) { this.load(scene,button.hover); }
            if (!button.checked.isEmpty()) { this.load(scene,button.checked); }
            if (!button.originApplied) {
                button.move(button.x-button.originX*button.width/icon.getWidth(),
                        button.y-button.originY*button.height/icon.getHeight());
                button.originApplied=true;
            }
        }
        for (final GlesStick stick:scene.sticks) {
            final Bitmap base=this.load(scene,stick.base.asset);
            final Bitmap thumb=this.load(scene,stick.thumb.asset);
            stick.base.resize(base.getWidth(),base.getHeight());
            stick.thumb.resize(thumb.getWidth(),thumb.getHeight());
            stick.move(stick.x,stick.y);
        }
        scene.buttons.sort((a,b) -> Integer.compare(a.order,b.order));
        final int vertex=GDGlesLighting.compile(GLES30.GL_VERTEX_SHADER,GDGlesOverlay.VERTEX);
        final int fragment=GDGlesLighting.compile(GLES30.GL_FRAGMENT_SHADER,GDGlesOverlay.FRAGMENT);
        this.program=GLES30.glCreateProgram();
        GLES30.glAttachShader(this.program,vertex);
        GLES30.glAttachShader(this.program,fragment);
        GLES30.glLinkProgram(this.program);
        GLES30.glDeleteShader(vertex);
        GLES30.glDeleteShader(fragment);
        final int[] status=new int[1];
        GLES30.glGetProgramiv(this.program,GLES30.GL_LINK_STATUS,status,0);
        if (status[0]==0) { throw new IllegalStateException(GLES30.glGetProgramInfoLog(this.program)); }
        GLES30.glGenTextures(1,status,0);
        this.texture=status[0];
        GLES30.glBindTexture(GLES30.GL_TEXTURE_2D,this.texture);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_MIN_FILTER,GLES30.GL_LINEAR);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_MAG_FILTER,GLES30.GL_LINEAR);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_WRAP_S,GLES30.GL_CLAMP_TO_EDGE);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D,GLES30.GL_TEXTURE_WRAP_T,GLES30.GL_CLAMP_TO_EDGE);
        GLUtils.texImage2D(GLES30.GL_TEXTURE_2D,0,this.frame,0);
    }

    private void compose(final GDGlesScene scene,final int hit) {
        this.frame.eraseColor(Color.TRANSPARENT);
        for (final Particle particle:scene.particles) {
            final float x=(float)scene.project(particle.x,particle.y,particle.z,true);
            final float y=(float)scene.project(particle.x,particle.y,particle.z,false);
            if (x<0 || y<0 || x>scene.width || y>scene.height) { continue; }
            final Emitter emitter=particle.emitter;
            final float radius=(float)emitter.size/2;
            final double progress=particle.age/particle.life;
            final int color=Color.rgb(
                    (int)(255*scene.lerp(emitter.startColor[0],emitter.endColor[0],progress)),
                    (int)(255*scene.lerp(emitter.startColor[1],emitter.endColor[1],progress)),
                    (int)(255*scene.lerp(emitter.startColor[2],emitter.endColor[2],progress)));
            this.particlePaint.setColorFilter(new PorterDuffColorFilter(color,PorterDuff.Mode.SRC_IN));
            this.particlePaint.setAlpha((int)(255*(1-progress)));
            this.box.set(x-radius,y-radius,x+radius,y+radius);
            final Bitmap image=this.icons.get(emitter.image);
            this.canvas.drawBitmap(image,new Rect(0,0,image.getWidth(),image.getHeight()),this.box,this.particlePaint);
        }
        scene.widgets.drawReticle(this.canvas,this.paint);
        for (int i=0;i<scene.buttons.size();i++) {
            final GlesButton button=scene.buttons.get(i);
            if (!button.visible || !scene.layerVisible(button.layer)) { continue; }
            final boolean checked=!button.checked.isEmpty() && scene.tool(button.name).equals(button.animation);
            final String normal=checked ? button.checked : button.asset;
            final Bitmap icon=this.icons.get(hit==i && !button.hover.isEmpty() ? button.hover : normal);
            this.box.set((float)button.x,(float)button.y,(float)(button.x+button.width),(float)(button.y+button.height));
            this.canvas.save();
            if (button.flippedX) { this.canvas.scale(-1,1,this.box.centerX(),this.box.centerY()); }
            this.canvas.drawBitmap(icon,new Rect(0,0,icon.getWidth(),icon.getHeight()),this.box,this.paint);
            this.canvas.restore();
        }
        for (final GDGlesLabel label:scene.labels.values()) {
            if (!label.visible || !scene.layerVisible(label.layer)) { continue; }
            final Bitmap text=label.render(scene.assets);
            this.canvas.drawBitmap(text,(float)label.x,(float)label.y,this.paint);
            text.recycle();
        }
        for (final GlesStick stick:scene.sticks) {
            if (!stick.visible || !scene.layerVisible(stick.layer)) { continue; }
            this.canvas.drawBitmap(this.icons.get(stick.base.asset),(float)stick.base.x,(float)stick.base.y,this.paint);
            this.canvas.drawBitmap(this.icons.get(stick.thumb.asset),(float)stick.thumb.x,(float)stick.thumb.y,this.paint);
        }
        GLUtils.texSubImage2D(GLES30.GL_TEXTURE_2D,0,0,0,this.frame);
    }

    void draw(final GDGlesScene scene,final int hit,final double elapsed) {
        GLES30.glUseProgram(this.program);
        GLES30.glBindTexture(GLES30.GL_TEXTURE_2D,this.texture);
        final StringBuilder signature=new StringBuilder().append(hit).append(scene.hiddenLayers);
        for (final GlesButton button:scene.buttons) { signature.append(button.visible).append(scene.tool(button.name)); }
        for (final GlesStick stick:scene.sticks) {
            signature.append(stick.visible).append((int)stick.thumb.x).append(',').append((int)stick.thumb.y);
        }
        for (final GDGlesLabel label:scene.labels.values()) { signature.append('|').append(label.visible).append(label.value); }
        if (!scene.particles.isEmpty()) { signature.append('|').append(elapsed); }
        final String next=signature.toString();
        if (!next.equals(this.previous)) {
            this.previous=next;
            this.compose(scene,hit);
        }
        GLES30.glUniform1f(GLES30.glGetUniformLocation(this.program,"time"),(float)elapsed);
        GLES30.glUniform1f(GLES30.glGetUniformLocation(this.program,"noiseAmount"),scene.filter("CRT"));
        GLES30.glUniform1f(GLES30.glGetUniformLocation(this.program,"darkening"),scene.filter("Glow"));
        GLES30.glDisable(GLES30.GL_DEPTH_TEST);
        GLES30.glEnable(GLES30.GL_BLEND);
        GLES30.glBlendFunc(GLES30.GL_ONE,GLES30.GL_ONE_MINUS_SRC_ALPHA);
        for (int i=0;i<4;i++) { GLES30.glDisableVertexAttribArray(i); }
        GLES30.glDrawArrays(GLES30.GL_TRIANGLE_STRIP,0,4);
        GLES30.glDisable(GLES30.GL_BLEND);
        GLES30.glEnable(GLES30.GL_DEPTH_TEST);
    }
}
