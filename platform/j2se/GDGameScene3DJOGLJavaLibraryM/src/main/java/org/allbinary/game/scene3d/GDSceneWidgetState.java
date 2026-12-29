package org.allbinary.game.scene3d;

import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;

/** Shared picking, input and screen geometry for Scene3D widgets. */
class GDSceneWidgetState<Actor extends GDSceneBody> extends GDSceneEventState.WidgetBindings<Actor> {
    static class Painter {
        void image(final String name, final double x, final double y, final double width, final double height) {}
        void label(final String name, final String value, final double x, final double y) {}
    }

    private static final class Bar {
        final String background;
        final String fill;
        final double width;
        final double height;
        final double initial;
        final double maximum;
        final double duration;
        final double[] padding;
        double unitWidth;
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

    private final GDSceneDisplayState<Actor> scene;
    private final HashMap<String,Bar> bars=new HashMap<>();
    private final HashSet<String> labelNames=new HashSet<>();
    private final HashMap<Actor,Actor> links=new HashMap<>();
    private final HashMap<String,String[]> sliders=new HashMap<>();

    GDSceneWidgetState(final GDSceneDisplayState<Actor> scene) {
        super(scene);
        this.scene=scene;
    }

    void slider(final String name,final String track,final String fill,final String thumb,final double x,final double y,
            final double width,final double height,final double min,final double max,final double step,final double initial) {
        this.scene.overlayProxy(name,x,y,width,height);
        final Actor p=this.scene.last();
        p.visible=true;
        p.variables.put("Max",max);
        p.variables.put("Min",min);
        p.variables.put("Step",step);
        p.variables.put("Value",initial);
        this.sliders.put(name,new String[]{track,fill,thumb});
    }

    boolean dragging(final String name) { return false; }

    void activateSlider(final String name, final boolean enabled) {
        final Actor slider=this.scene.first(name);
        slider.variables.put("Disabled",enabled ? 0.0 : 1.0);
        if (!enabled) { slider.variables.put("Dragging",0.0); }
    }

    void setSlider(final String name, final double value) {
        final Actor p=this.scene.first(name);
        final double min=p.variables.get("Min");
        final double step=p.variables.get("Step");
        final double snapped=step>0 ? min+Math.round((value-min)/step)*step : value;
        p.variables.put("Value",Math.max(min,Math.min(p.variables.get("Max"),snapped)));
    }

    boolean dragging(final String name, final double pointerX, final double pointerY,
            final boolean pressed, final boolean justPressed) {
        final Actor p=this.scene.first(name);
        final double x=pointerX-p.x;
        final double y=pointerY-p.y;
        if (!pressed || p.variables.getOrDefault("Disabled",0.0)!=0) { p.variables.put("Dragging",0.0); return false; }
        if (justPressed && x>=0 && x<=p.width && y>=0 && y<=p.height) { p.variables.put("Dragging",1.0); }
        if (p.variables.getOrDefault("Dragging",0.0)==0) { return false; }
        final double min=p.variables.get("Min");
        final double max=p.variables.get("Max");
        final double range=(max-min)*(x-p.height*0.5)/Math.max(1,p.width-p.height);
        this.setSlider(name,min+range);
        return true;
    }

    boolean enabled() { return !this.bars.isEmpty(); }
    void define(final String name,final String background,final String fill,final double width,final double height,
            final double initial,final double maximum,final double duration,final double[] padding) {
        this.bars.put(name,new Bar(background,fill,width,height,initial,maximum,duration,padding));
    }

    void define(final String name,final String background,final String fill,final double width,final double height,
            final double initial,final double maximum,final double duration,final double[] padding,final double unitWidth) {
        this.define(name,background,fill,width,height,initial,maximum,duration,padding);
        this.bars.get(name).unitWidth=unitWidth;
    }
    void label(final String name, final String font, final double size, final String color) throws Exception {
        this.labelNames.add(name);
    }

    void collect(final Collection<String> assets) {
        for (final String[] parts : this.sliders.values()) {
            for (final String asset : parts) { assets.add(asset); }
        }
        for (final Bar bar : this.bars.values()) {
            if (!bar.background.isEmpty()) { assets.add(bar.background); }
            assets.add(bar.fill);
        }
    }

    void create(final String name,final double x,final double y,final String layer,final double width,final double height) {
        this.scene.overlayProxy(name,x,y,width,height);
        final Actor p=this.scene.last();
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
    void link(final Actor actor,final Actor widget) {
        this.links.put(actor,widget);
        this.scene.selection.remove(widget.name);
    }
    boolean pick(final String name,final Actor actor) {
        if (!this.links.containsKey(actor) || !this.links.get(actor).matches(name)) { return false; }
        this.scene.selection.put(name,this.links.get(actor));
        return true;
    }
    void set(final Actor widget,final double value) {
        final double limit=widget.variables.getOrDefault("Maximum",this.bars.get(widget.name).maximum);
        widget.variables.put("Value",Math.max(0,Math.min(limit,value)));
    }
    void text(final Actor widget, final String value) {
        this.text(widget, value, widget.width, widget.height);
    }

    void text(final Actor widget, final String value, final double width, final double height) {
        widget.strings.put("Text",value);
        widget.resize(width,height);
        this.scene.selection.remove(widget.name);
    }

    boolean visibleLayer(final String layer) { return true; }

    boolean hit(final String name,final double x,final double y) {
        if (!this.labelNames.contains(name) && !this.cursorAreas.contains(name)) { return false; }
        for (final Actor p : this.scene.pieces) {
            if (name.equals(p.name) && p.visible && this.visibleLayer(p.layer)
                    && p.x<=x && p.y<=y && x<p.x+p.width && y<p.y+p.height) {
                this.scene.selection.put(name,p);
                return true;
            }
        }
        return false;
    }
    void update(final double seconds) {
        if (this.bars.isEmpty()) { return; }
        for (final Actor p : this.scene.pieces) {
            if (!this.bars.containsKey(p.name)) { continue; }
            final Bar bar=this.bars.get(p.name);
            final double old=p.variables.get("Displayed");
            final double fraction=bar.duration<=0?1:Math.min(1,seconds/bar.duration);
            p.variables.put("Displayed",old+(p.variables.get("Value")-old)*fraction);
        }
    }

    private static void image(final Painter painter, final String name, final double x, final double y,
            final double width, final double height) {
        if (width>0 && height>0) { painter.image(name,x,y,width,height); }
    }

    void draw(final Painter painter) {
        for (final String name : this.sliders.keySet()) {
            final String[] parts=this.sliders.get(name);
            final Actor p=this.scene.first(name);
            if (!p.visible || !this.visibleLayer(p.layer)) { continue; }
            final double min=p.variables.get("Min");
            final double range=p.variables.get("Max")-min;
            final double ratio=range>0 ? (p.variables.get("Value")-min)/range : 0;
            GDSceneWidgetState.image(painter,parts[0],p.x,p.y,p.width,p.height);
            GDSceneWidgetState.image(painter,parts[1],p.x+6,p.y+6,(p.width-12)*ratio,p.height-12);
            GDSceneWidgetState.image(painter,parts[2],p.x+(p.width-p.height)*ratio,p.y,p.height,p.height);
        }
        if (this.bars.isEmpty() && this.labelNames.isEmpty()) { return; }
        for (final Actor p : this.scene.pieces) {
            if (!p.visible || !this.visibleLayer(p.layer)) { continue; }
            if (this.labelNames.contains(p.name)) {
                painter.label(p.name,p.text("Text"),p.x,p.y);
            } else if (this.bars.containsKey(p.name)) {
                final Bar bar=this.bars.get(p.name);
                final double maximum=p.variables.getOrDefault("Maximum",bar.maximum);
                final double ratio=maximum>0 ? Math.max(0,Math.min(1,p.variables.get("Displayed")/maximum)) : 0;
                final double[] pad=bar.padding;
                if (!bar.background.isEmpty()) { GDSceneWidgetState.image(painter,bar.background,p.x,p.y,p.width,p.height); }
                if (bar.unitWidth>0) {
                    final int count=(int)Math.floor(ratio*bar.maximum);
                    for (int unit=0;unit<count;unit++) {
                        GDSceneWidgetState.image(painter,bar.fill,p.x+unit*bar.unitWidth,p.y,bar.unitWidth,p.height);
                    }
                    continue;
                }
                GDSceneWidgetState.image(painter,bar.fill,p.x+pad[0],p.y+pad[1],(p.width-pad[0]-pad[2])*ratio,
                        p.height-pad[1]-pad[3]);
            }
        }
    }
}
