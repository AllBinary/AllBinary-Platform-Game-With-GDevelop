package org.allbinary.game.scene3d;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.util.Log;
import android.view.MotionEvent;
import java.nio.FloatBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import javax.microedition.khronos.opengles.GL10;
import org.allbinary.game.scene3d.GDGlesScene.GlesActor;

/** Scene-authored overlays, reticles, bars and interactive sliders. */
final class GDGlesWidgets extends GDSceneEventState.WidgetBindings<GlesActor> {
    private final GDGlesScene scene;
    private final ArrayList<Slider> sliders=new ArrayList<>();
    boolean enabled;

    private static final class Bar {
        final GlesActor background;
        final GlesActor fill;
        final double initial;
        final double maximum;
        final double duration;
        final double[] padding;
        double unitWidth;

        Bar(final String name,final String border,final String image,final double width,final double height,
                final double initial,final double maximum,final double duration,final double[] padding) {
            this.initial=initial;
            this.maximum=maximum;
            this.duration=duration;
            this.padding=padding;
            this.background=new GlesActor(name,border,new String[0],false,false,false,0,0,0,width,height,0,0,0);
            this.fill=new GlesActor(name,image,new String[0],false,false,false,0,0,0,width,height,0,0,0);
        }
    }

    private final HashMap<String,Bar> bars=new HashMap<>();
    private final HashMap<GlesActor,GlesActor> links=new HashMap<>();
    private final HashMap<String,GDGlesLabel> definitions=new HashMap<>();
    private final HashMap<GlesActor,GDGlesLabel> labels=new HashMap<>();
    private int nextId;
    private final HashMap<String,HashMap<String,GlesActor>> sprites=new HashMap<>();
    private final HashMap<String,GlesActor> recent=new HashMap<>();
    private final FloatBuffer cross=GDGlesMesh.floats(8);
    private float[] tint={1,1,1};
    private String reticleLayer="";
    private boolean crossVisible;
    private boolean followsPointer;
    private double reticleX;
    private double reticleY;

    void reticle(final double x,final double y,final String color,final boolean follow,final String layer) {
        this.reticleX=x;
        this.reticleY=y;
        this.tint=GDGlesScene.color(color);
        this.reticleLayer=layer;
        this.crossVisible=true;
        this.followsPointer=follow;
        this.cross.rewind();
        this.cross.put(new float[]{3,-1,11,-1,3,1,11,1});
        this.cross.rewind();
    }

    void sprite(final String name,final String pose,final String asset,final double width,final double height) {
        if (!this.sprites.containsKey(name)) { this.sprites.put(name,new HashMap<>()); }
        this.sprites.get(name).put(pose,new GlesActor(name,asset,new String[0],false,false,false,0,0,0,width,height,0,0,0));
    }

    void create(final String name,final double x,final double y,final String layer) {
        this.create(name,x,y,layer,0,0);
        final GlesActor actor=this.scene.selection.remove(name);
        this.recent.put(name,actor);
        if (this.sprites.containsKey(name) && this.sprites.get(name).containsKey("")) { this.value(name,""); }
    }

    void value(final String name,final String value) {
        final GlesActor actor=this.recent.get(name);
        if (this.labels.containsKey(actor)) { this.text(actor,value); return; }
        if (!this.sprites.containsKey(name)) { return; }
        final GlesActor pose=this.sprites.get(name).get(value);
        if (pose==null) { return; }
        actor.textureKey=pose.textureKey;
        actor.resize(pose.width,pose.height);
        actor.move(actor.x-pose.width/2,actor.y-pose.height/2);
        Log.d(GDGlesScene.TAG,"Sprite "+name+" "+value+" at "+actor.x+","+actor.y);
    }

    void define(final String name,final String background,final String fill,final double width,final double height,
            final double initial,final double maximum,final double duration,final double[] padding) {
        this.bars.put(name,new Bar(name,background,fill,width,height,initial,maximum,duration,padding));
    }

    void define(final String name,final String background,final String fill,final double width,final double height,
            final double initial,final double maximum,final double duration,final double[] padding,final double unitWidth) {
        this.define(name,background,fill,width,height,initial,maximum,duration,padding);
        this.bars.get(name).unitWidth=unitWidth;
    }

    void label(final String name,final String font,final double size,final String color) {
        this.definitions.put(name,new GDGlesLabel(name,0,0,font,size,color,""));
    }

    boolean hasBars() { return !this.bars.isEmpty(); }

    boolean hasLabel(final String name) { return this.definitions.containsKey(name) || this.cursorAreas.contains(name); }

    void create(final String name,final double x,final double y,final String layer,final double width,final double height) {
        final GlesActor actor=new GlesActor(name,"",new String[0],false,false,false,x,y,0,width,height,0,0,0);
        actor.overlay=true;
        actor.layer=layer;
        if (this.bars.containsKey(name)) {
            final Bar bar=this.bars.get(name);
            actor.resize(width>0 ? width : bar.background.width,height>0 ? height : bar.background.height);
            actor.variables.put("Value",bar.initial);
            actor.variables.put("Displayed",bar.initial);
        }
        if (this.definitions.containsKey(name)) {
            final GDGlesLabel sample=this.definitions.get(name);
            this.labels.put(actor,new GDGlesLabel(name+"/"+this.nextId++,x,y,sample.font,sample.size,sample.color,""));
        }
        this.scene.add(actor);
        this.scene.selection.put(name,actor);
    }

    void link(final GlesActor actor,final GlesActor widget) {
        this.links.put(actor,widget);
        this.scene.selection.remove(widget.name);
    }

    boolean pick(final String name,final GlesActor actor) {
        if (!this.links.containsKey(actor) || !this.links.get(actor).matches(name)) { return false; }
        this.scene.selection.put(name,this.links.get(actor));
        return true;
    }

    void set(final GlesActor widget,final double value) {
        final double limit=widget.variables.getOrDefault("Maximum",this.bars.get(widget.name).maximum);
        widget.variables.put("Value",Math.max(0,Math.min(limit,value)));
    }
    void text(final GlesActor widget,final String value) {
        final GDGlesLabel label=this.labels.get(widget);
        label.update(value);
        widget.strings.put("Text",value);
        widget.resize(label.measure(),label.size);
        this.scene.selection.remove(widget.name);
        Log.d(GDGlesScene.TAG,"Label "+widget.name+" "+value);
    }

    boolean hit(final String name,final double x,final double y) {
        for (final GlesActor item:this.scene.matching(name)) {
            if (item.visible && this.scene.layerVisible(item.layer) && x>=item.x && x<item.x+item.width
                    && y>=item.y && y<item.y+item.height) {
                this.scene.selection.put(name,item);
                return true;
            }
        }
        return false;
    }

    void update(final double seconds) {
        for (final GlesActor actor:this.scene.pieces) {
            if (!this.bars.containsKey(actor.name)) { continue; }
            final Bar bar=this.bars.get(actor.name);
            final double before=actor.variables.get("Displayed");
            final double target=actor.variables.get("Value");
            final double step=bar.duration<=0 ? Double.POSITIVE_INFINITY : seconds*bar.maximum/bar.duration;
            actor.variables.put("Displayed",before+Math.max(-step,Math.min(step,target-before)));
        }
    }

    private void overlays(final GL10 gl) {
        this.labels.entrySet().removeIf(entry -> {
            if (this.scene.pieces.contains(entry.getKey())) { return false; }
            final String key="#text:"+entry.getValue().name;
            if (this.scene.meshes.containsKey(key)) { this.scene.meshes.remove(key).release(gl); }
            return true;
        });
        for (final GlesActor item:this.scene.pieces) {
            if (!item.visible || !this.scene.layerVisible(item.layer)) { continue; }
            if (item.overlay && this.sprites.containsKey(item.name) && this.scene.meshes.containsKey(item.textureKey)) {
                this.scene.meshes.get(item.textureKey).draw(gl,item);
            }
            if (this.labels.containsKey(item)) {
                final GDGlesLabel label=this.labels.get(item);
                label.x=item.x;
                label.y=item.y;
                label.draw(gl,this.scene);
            }
            if (!this.bars.containsKey(item.name)) { continue; }
            final Bar bar=this.bars.get(item.name);
            final double maximum=item.variables.getOrDefault("Maximum",bar.maximum);
            final double ratio=maximum>0 ? Math.max(0,Math.min(1,item.variables.get("Displayed")/maximum)) : 0;
            final double[] pad=bar.padding;
            bar.background.move(item.x,item.y);
            bar.background.resize(item.width,item.height);
            if (!bar.background.asset.isEmpty()) { this.scene.meshes.get(bar.background.textureKey).draw(gl,bar.background); }
            if (bar.unitWidth>0) {
                bar.fill.resize(bar.unitWidth,item.height);
                for (int unit=0;unit<(int)Math.floor(ratio*bar.maximum);unit++) {
                    bar.fill.move(item.x+unit*bar.unitWidth,item.y);
                    this.scene.meshes.get(bar.fill.textureKey).draw(gl,bar.fill);
                }
                continue;
            }
            bar.fill.move(item.x+pad[0],item.y+pad[1]);
            bar.fill.resize((item.width-pad[0]-pad[2])*ratio,item.height-pad[1]-pad[3]);
            this.scene.meshes.get(bar.fill.textureKey).draw(gl,bar.fill);
        }
    }

    private static final class Slider {
        final GlesActor border;
        final GlesActor fill;
        final GlesActor knob;
        final double minimum;
        final double maximum;
        final double step;
        boolean held;

        Slider(final String name,final String border,final String fill,final String knob,final double x,final double y,
                final double width,final double height,final double minimum,final double maximum,final double step,final double value) {
            this.border=new GlesActor(name,border,new String[0],false,false,false,x,y,0,width,height,0,0,0);
            this.border.overlay=true;
            this.fill=new GlesActor(name,fill,new String[0],false,false,false,x,y,0,width,height,0,0,0);
            this.knob=new GlesActor(name,knob,new String[0],false,false,false,x,y,0,height,height,0,0,0);
            this.minimum=minimum;
            this.maximum=maximum;
            this.step=step;
            this.change(value);
        }

        void change(final double value) {
            final double quantized=this.step>0 ? this.minimum+Math.round((value-this.minimum)/this.step)*this.step : value;
            final double bounded=Math.max(this.minimum,Math.min(this.maximum,quantized));
            this.border.variables.put("Value",bounded);
            final double ratio=(bounded-this.minimum)/(this.maximum-this.minimum);
            this.fill.width=this.border.width*ratio;
            this.knob.x=this.border.x+ratio*(this.border.width-this.knob.width);
        }
    }

    GDGlesWidgets(final GDGlesScene scene) { super(scene); this.scene=scene; }

    void slider(final String name,final String border,final String fill,final String knob,final double x,final double y,
            final double width,final double height,final double minimum,final double maximum,final double step,final double value) {
        final Slider slider=new Slider(name,border,fill,knob,x,y,width,height,minimum,maximum,step,value);
        this.sliders.add(slider);
        this.scene.add(slider.border);
    }

    void prepare(final GL10 gl) throws Exception {
        for (final HashMap<String,GlesActor> poses:this.sprites.values()) {
            for (final GlesActor pose:poses.values()) { this.scene.prepare(gl,pose); }
        }
        for (final Bar bar:this.bars.values()) {
            if (!bar.background.asset.isEmpty()) { this.scene.prepare(gl,bar.background); }
            this.scene.prepare(gl,bar.fill);
        }
        for (final Slider slider:this.sliders) {
            this.scene.prepare(gl,slider.border);
            this.scene.prepare(gl,slider.fill);
            this.scene.prepare(gl,slider.knob);
            slider.change(slider.border.variables.get("Value"));
        }
    }

    void activateSlider(final String name,final boolean enabled) {
        for (final Slider slider:this.sliders) {
            if (slider.border.name.equals(name)) {
                slider.border.variables.put("Disabled",enabled ? 0.0 : 1.0);
                if (!enabled) { slider.held=false; }
            }
        }
    }

    void setSlider(final String name,final double value) {
        for (final Slider slider:this.sliders) {
            if (slider.border.name.equals(name)) { slider.change(value); }
        }
    }

    boolean dragging(final String name) {
        for (final Slider slider:this.sliders) {
            if (slider.held && slider.border.name.equals(name)) { return true; }
        }
        return false;
    }

    boolean touch(final int action,final double x,final double y) {
        for (final Slider slider:this.sliders) {
            final GlesActor bar=slider.border;
            if (!bar.visible || !this.scene.layerVisible(bar.layer)) { slider.held=false; continue; }
            if (bar.variables.getOrDefault("Disabled",0.0)!=0) { continue; }
            if (action==MotionEvent.ACTION_DOWN && x>=bar.x && x<=bar.x+bar.width && y>=bar.y && y<=bar.y+bar.height) {
                slider.held=true;
            }
            if (!slider.held) { continue; }
            slider.change(slider.minimum+(x-bar.x)*(slider.maximum-slider.minimum)/bar.width);
            if (action==MotionEvent.ACTION_UP || action==MotionEvent.ACTION_CANCEL) {
                this.scene.frame(0);
                slider.held=false;
                Log.d(GDGlesScene.TAG,"Slider "+bar.name+" "+bar.variables.get("Value"));
            }
            return true;
        }
        return false;
    }

    void drawReticle(final Canvas canvas,final Paint paint) {
        if (!this.crossVisible || !this.scene.layerVisible(this.reticleLayer)) { return; }
        final int saved=paint.getColor();
        paint.setColor(Color.rgb(Math.round(255*this.tint[0]),Math.round(255*this.tint[1]),Math.round(255*this.tint[2])));
        canvas.save();
        canvas.translate((float)(this.followsPointer ? this.scene.pointerX : this.reticleX),
                (float)(this.followsPointer ? this.scene.pointerY : this.reticleY));
        for (int i=0;i<4;i++) {
            canvas.drawRect(3,-1,11,1,paint);
            canvas.rotate(90);
        }
        canvas.restore();
        paint.setColor(saved);
    }

    void draw(final GL10 gl) {
        if (!this.bars.isEmpty() || !this.labels.isEmpty() || !this.sprites.isEmpty()) { this.overlays(gl); }
        if (this.crossVisible && this.scene.layerVisible(this.reticleLayer)) {
            gl.glPushMatrix();
            gl.glTranslatef((float)(this.followsPointer ? this.scene.pointerX : this.reticleX),
                    (float)-(this.followsPointer ? this.scene.pointerY : this.reticleY),0);
            gl.glDisable(GL10.GL_TEXTURE_2D);
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            gl.glDisableClientState(GL10.GL_COLOR_ARRAY);
            gl.glColor4f(this.tint[0],this.tint[1],this.tint[2],1);
            gl.glVertexPointer(2,GL10.GL_FLOAT,0,this.cross);
            for (int axis=0;axis<4;axis++) {
                gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP,0,4);
                gl.glRotatef(90,0,0,1);
            }
            gl.glColor4f(1,1,1,1);
            gl.glPopMatrix();
        }
        for (final Slider slider:this.sliders) {
            if (!slider.border.visible || !this.scene.layerVisible(slider.border.layer)) { continue; }
            this.scene.meshes.get(slider.border.textureKey).draw(gl,slider.border);
            this.scene.meshes.get(slider.fill.textureKey).draw(gl,slider.fill);
            this.scene.meshes.get(slider.knob.textureKey).draw(gl,slider.knob);
        }
    }
}
