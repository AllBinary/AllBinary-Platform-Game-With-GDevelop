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
    private void image(final GL2 gl,final String name,final double x,final double y,final double width,
            final double height,final BufferedImage image) {
        if (width<=0 || height<=0) { return; }
        gl.glPushMatrix();
        gl.glTranslated(x,y,0);
        gl.glScaled(width/image.getWidth(),height/image.getHeight(),1);
        this.scene.overlay(gl,name,image.getWidth()/2.0,image.getHeight()/2.0);
        gl.glPopMatrix();
    }
    void draw(final GL2 gl,final HashMap<String,Integer> textures,final HashMap<String,BufferedImage> images) {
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
