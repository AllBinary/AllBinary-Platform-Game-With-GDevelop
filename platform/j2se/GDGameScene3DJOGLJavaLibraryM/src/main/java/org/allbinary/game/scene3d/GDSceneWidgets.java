package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import java.awt.image.BufferedImage;
import java.util.HashMap;
import java.util.HashSet;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Per-instance panel meters and event-created text on the two-dimensional layers. */
final class GDSceneWidgets {
    private static final class Bar {
        final String background;
        final String fill;
        final double width;
        final double height;
        final double initial;
        final double maximum;
        final double duration;
        final double[] padding;
        Bar(final String background,final String fill,final double width,final double height,final double initial,
                final double maximum,final double duration,final double[] padding) {
            this.background=background;
            this.fill=fill;
            this.width=width;
            this.height=height;
            this.initial=initial;
            this.maximum=maximum;
            this.duration=duration;
            this.padding=padding;
        }
    }
    private final GDJoglScene scene;
    private final HashMap<String,Bar> bars=new HashMap<>();
    private final HashMap<String,GDSceneLabel> labels=new HashMap<>();
    private final HashMap<Piece,Piece> links=new HashMap<>();
    private final HashMap<String,String[]> sliders=new HashMap<>();
    void slider(final String name,final String track,final String fill,final String thumb,final double x,final double y,
            final double width,final double height,final double min,final double max,final double step,final double initial) {
        this.scene.overlayProxy(name,x,y,width,height);
        final Piece p=this.scene.last();
        p.visible=true;
        p.variables.put("Max",max);
        p.variables.put("Min",min);
        p.variables.put("Step",step);
        p.variables.put("Value",initial);
        this.sliders.put(name,new String[]{track,fill,thumb});
    }

    boolean dragging(final String name) {
        final Piece p=this.scene.first(name);
        final double x=this.scene.pointerOnLayerX()-p.x;
        final double y=this.scene.pointerOnLayerY()-p.y;
        if (!this.scene.pressed) { p.variables.put("Dragging",0.0); return false; }
        if (this.scene.justPressed && x>=0 && x<=p.width && y>=0 && y<=p.height) { p.variables.put("Dragging",1.0); }
        if (p.variables.getOrDefault("Dragging",0.0)==0) { return false; }
        final double min=p.variables.get("Min");
        final double max=p.variables.get("Max");
        final double step=p.variables.get("Step");
        final double range=(max-min)*(x-p.height*0.5)/Math.max(1,p.width-p.height);
        p.variables.put("Value",Math.max(min,Math.min(max,min+(step>0?Math.round(range/step)*step:range))));
        return true;
    }
    GDSceneWidgets(final GDJoglScene scene) { this.scene=scene; }
    boolean enabled() { return !this.bars.isEmpty(); }
    void define(final String name,final String background,final String fill,final double width,final double height,
            final double initial,final double maximum,final double duration,final double[] padding) {
        this.bars.put(name,new Bar(background,fill,width,height,initial,maximum,duration,padding));
    }
    void label(final String name,final String font,final double size,final String color) throws Exception {
        this.labels.put(name,new GDSceneLabel(name,0,0,font,size,color,""));
    }
    void collect(final HashSet<String> assets,final HashMap<String,BufferedImage> images) {
        for (final String[] parts : this.sliders.values()) {
            for (final String asset : parts) { assets.add(asset); }
        }
        for (final Bar bar : this.bars.values()) { assets.add(bar.background); assets.add(bar.fill); }
        for (final GDSceneLabel label : this.labels.values()) { assets.add(label.name); images.put(label.name,label.bitmap); }
    }
    void create(final String name,final double x,final double y,final String layer,final double width,final double height) {
        this.scene.overlayProxy(name,x,y,width,height);
        final Piece p=this.scene.last();
        p.visible=true;
        p.layer=layer;
        if (this.bars.containsKey(name)) {
            final Bar bar=this.bars.get(name);
            p.resize(width>0?width:bar.width,height>0?height:bar.height);
            p.variables.put("Value",bar.initial);
            p.variables.put("Displayed",bar.initial);
        }
        this.scene.selection.put(name,p);
    }
    void link(final Piece actor,final Piece widget) {
        this.links.put(actor,widget);
        this.scene.selection.remove(widget.name);
    }
    boolean pick(final String name,final Piece actor) {
        if (!this.links.containsKey(actor) || !this.links.get(actor).matches(name)) { return false; }
        this.scene.selection.put(name,this.links.get(actor));
        return true;
    }
    void set(final Piece widget,final double value) { widget.variables.put("Value",value); }
    void text(final Piece widget,final String value) {
        final GDSceneLabel label=this.labels.get(widget.name);
        widget.strings.put("Text",value);
        widget.resize(label.textWidth(value),label.bitmap.getHeight());
        this.scene.selection.remove(widget.name);
    }
    boolean hit(final String name,final double x,final double y) {
        if (!this.labels.containsKey(name)) { return false; }
        for (final Piece p : this.scene.pieces) {
            if (name.equals(p.name) && p.visible && this.scene.visibleLayer(p.layer)
                    && p.x<=x && p.y<=y && x<p.x+p.width && y<p.y+p.height) {
                this.scene.selection.put(name,p);
                return true;
            }
        }
        return false;
    }
    void update(final double seconds) {
        if (this.bars.isEmpty()) { return; }
        for (final Piece p : this.scene.pieces) {
            if (!this.bars.containsKey(p.name)) { continue; }
            final Bar bar=this.bars.get(p.name);
            final double old=p.variables.get("Displayed");
            final double fraction=bar.duration<=0?1:Math.min(1,seconds/bar.duration);
            p.variables.put("Displayed",old+(p.variables.get("Value")-old)*fraction);
        }
    }
    void image(final GL2 gl,final String name,final double x,final double y,final double width,
            final double height,final BufferedImage image) {
        if (width<=0 || height<=0) { return; }
        gl.glPushMatrix();
        gl.glTranslated(x,y,0);
        gl.glScaled(width/image.getWidth(),height/image.getHeight(),1);
        this.scene.overlay(gl,name,image.getWidth()/2.0,image.getHeight()/2.0);
        gl.glPopMatrix();
    }
    void draw(final GL2 gl,final HashMap<String,Integer> textures,final HashMap<String,BufferedImage> images) {
        for (final String name : this.sliders.keySet()) {
            final String[] parts=this.sliders.get(name);
            final Piece p=this.scene.first(name);
            if (!p.visible || !this.scene.visibleLayer(p.layer)) { continue; }
            final double min=p.variables.get("Min");
            final double range=p.variables.get("Max")-min;
            final double ratio=range>0 ? (p.variables.get("Value")-min)/range : 0;
            this.image(gl,parts[0],p.x,p.y,p.width,p.height,images.get(parts[0]));
            this.image(gl,parts[1],p.x+6,p.y+6,(p.width-12)*ratio,p.height-12,images.get(parts[1]));
            this.image(gl,parts[2],p.x+(p.width-p.height)*ratio,p.y,p.height,p.height,images.get(parts[2]));
        }
        if (this.bars.isEmpty() && this.labels.isEmpty()) { return; }
        for (final Piece p : this.scene.pieces) {
            if (!p.visible || !this.scene.visibleLayer(p.layer)) { continue; }
            if (this.labels.containsKey(p.name)) {
                final GDSceneLabel label=this.labels.get(p.name);
                label.update(p.text("Text"));
                label.refresh(gl,textures.get(p.name));
                this.scene.overlay(gl,p.name,p.x+label.bitmap.getWidth()/2.0,p.y+label.bitmap.getHeight()/2.0);
            } else if (this.bars.containsKey(p.name)) {
                final Bar bar=this.bars.get(p.name);
                final double ratio=Math.max(0,Math.min(1,p.variables.get("Displayed")/bar.maximum));
                final double[] pad=bar.padding;
                this.image(gl,bar.background,p.x,p.y,p.width,p.height,images.get(bar.background));
                this.image(gl,bar.fill,p.x+pad[0],p.y+pad[1],(p.width-pad[0]-pad[2])*ratio,
                        p.height-pad[1]-pad[3],images.get(bar.fill));
            }
        }
    }
}
