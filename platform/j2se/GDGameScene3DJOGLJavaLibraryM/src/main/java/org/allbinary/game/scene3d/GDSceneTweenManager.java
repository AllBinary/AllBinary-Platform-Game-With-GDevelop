package org.allbinary.game.scene3d;

import com.jogamp.opengl.GL2;
import java.awt.image.BufferedImage;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import org.allbinary.game.scene3d.GDJoglScene.Button;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Value tweens shared by legacy and current event actions. */
final class GDSceneTweenManager {
    private static final class Channel {
        final Piece piece;
        final String key;
        final String field;
        final double from;
        final double to;
        final String easing;
        final double seconds;
        double elapsed;
        Channel(final Piece piece, final String key, final String field, final double from,
                final double to, final String easing, final double seconds) {
            this.piece=piece;
            this.key=key;
            this.field=field;
            this.from=from;
            this.to=to;
            this.easing=easing;
            this.seconds=seconds;
        }
        double fraction() { return this.seconds<=0?1:Math.min(1,this.elapsed/this.seconds); }
    }

    private static final class View {
        final double width;
        final double height;
        double opacity=255;
        final float[] color={1,1,1};
        View(final double width, final double height) {
            this.width=width;
            this.height=height;
        }
    }

    private final ArrayList<Channel> active=new ArrayList<>();
    private final HashMap<Piece,View> views=new HashMap<>();
    private final HashMap<Button,Piece> sprites=new HashMap<>();
    private final HashMap<Piece,GDSceneLabel> texts=new HashMap<>();
    private final GDJoglScene scene;
    boolean enabled;

    GDSceneTweenManager(final GDJoglScene scene) { this.scene=scene; }

    void sprite(final Button button,final double width,final double height) {
        this.scene.overlayProxy(button.name,button.x,button.y,width,height);
        final Piece sprite=this.scene.last();
        this.sprites.put(button,sprite);
        this.views.put(sprite,new View(width,height));
    }

    void label(final String name, final double x, final double y, final GDSceneLabel label, final double size) {
        this.scene.overlayProxy(name,x,y,Math.max(1,label.textWidth(label.text)),size);
        final Piece p=this.scene.last();
        this.texts.put(p,label);
        this.views.put(p,new View(p.width,size));
    }

    void text(final String name, final String value) {
        for (final Piece p : this.texts.keySet()) {
            if (p.matches(name) && (!this.scene.selection.containsKey(name) || this.scene.selection.get(name)==p)) {
                this.texts.get(p).update(value);
            }
        }
    }

    void collect(final HashSet<String> assets,final HashMap<String,BufferedImage> images) {
        for (final GDSceneLabel text : this.texts.values()) { assets.add(text.name); images.put(text.name,text.bitmap); }
    }

    boolean draw(final GL2 gl, final Button button, final BufferedImage image) {
        if (!this.sprites.containsKey(button)) { return false; }
        final Piece p=this.sprites.get(button);
        final View view=this.views.get(p);
        if (p.width>0 && p.height>0 && view.opacity>0) {
            gl.glPushMatrix();
            gl.glTranslated(p.x+p.width/2,p.y+p.height/2,0);
            gl.glRotated(p.angle,0,0,1);
            gl.glScaled(p.width/image.getWidth(),p.height/image.getHeight(),1);
            gl.glColor4f(view.color[0],view.color[1],view.color[2],(float)(view.opacity/255));
            this.scene.overlay(gl,button.image,0,0);
            gl.glColor4f(1,1,1,1);
            gl.glPopMatrix();
        }
        return true;
    }

    void drawLabels(final GL2 gl, final HashMap<String,Integer> textures) {
        for (final Piece p : this.texts.keySet()) {
            if (!this.scene.pieces.contains(p)) { continue; }
            final GDSceneLabel text=this.texts.get(p);
            text.refresh(gl,textures.get(text.name));
            final double scale=p.height/this.views.get(p).height;
            gl.glPushMatrix();
            gl.glTranslated(p.x,p.y,0);
            gl.glScaled(scale,scale,1);
            this.scene.overlay(gl,text.name,text.bitmap.getWidth()/2.0,text.bitmap.getHeight()/2.0);
            gl.glPopMatrix();
        }
    }
    boolean click(final String group) {
        if (!this.enabled || !this.scene.releasedLeft || !this.scene.clickName.isEmpty() && !this.scene.belongs(this.scene.clickName,group)) { return false; }
        for (final Piece p : this.views.keySet()) {
            if (this.scene.belongs(p.name,group) && this.scene.pointerOnLayerX()>=p.x
                    && this.scene.pointerOnLayerX()<p.x+p.width && this.scene.pointerOnLayerY()>=p.y
                    && this.scene.pointerOnLayerY()<p.y+p.height) {
                this.scene.selection.put(group,p);
                return true;
            }
        }
        return this.scene.cursorRay(group,100000);
    }

    void flag(final String group,final String field,final boolean enabled) {
        if (this.scene.selection.containsKey(group)) {
            this.scene.selection.get(group).variables.put(field,enabled?1.0:0.0);
        } else {
            for (final Piece p : this.scene.pieces) {
                if (this.scene.belongs(p.name,group)) { p.variables.put(field,enabled?1.0:0.0); }
            }
        }
    }

    private static double bounce(final double value) {
        final double t=2.75*value;
        if (t<1) { return t*t; }
        if (t<2) { return (t-1.5)*(t-1.5)+0.75; }
        if (t<2.5) { return (t-2.25)*(t-2.25)+0.9375; }
        return (t-2.625)*(t-2.625)+0.984375;
    }

    private static double ease(final String name, final double t) {
        if (t<=0 || t>=1) { return t; }
        switch (name) {
            case "bounce": case "easeOutBounce": return GDSceneTweenManager.bounce(t);
            case "bouncePast": return t*2.75<1?GDSceneTweenManager.bounce(t):2-GDSceneTweenManager.bounce(t);
            case "easeOutQuad": return 1-(1-t)*(1-t);
            case "easeOutCubic": return 1-Math.pow(1-t,3);
            case "easeOutQuart": return 1-Math.pow(1-t,4);
            case "easeOutSine": return Math.sin(t*Math.PI/2);
            case "easeInSine": return 1-Math.cos(t*Math.PI/2);
            case "easeInOutSine": return (1-Math.cos(t*Math.PI))/2;
            case "easeInOutQuint": return t<0.5?16*Math.pow(t,5):1-16*Math.pow(1-t,5);
            case "elastic": return 1+Math.pow(4,-8*t)*Math.sin((t*6-1)*Math.PI);
            case "linear": return t;
            default: throw new IllegalArgumentException("Unsupported tween curve "+name);
        }
    }

    private double value(final Piece p,final String field) {
        switch (field) {
            case "X": return p.x;
            case "Y": return p.y;
            case "Z": return p.z;
            case "RotationX": return p.rotationX;
            case "RotationY": return p.rotationY;
            case "Angle": return p.angle;
            case "Depth": return p.depth;
            case "Width": return p.width;
            case "Height": return p.height;
            case "ScaleX": return p.width/this.views.get(p).width;
            case "ScaleY": return p.height/this.views.get(p).height;
            case "Scale": return p.currentScale();
            case "Opacity": return this.views.get(p).opacity;
            case "Red": return this.views.get(p).color[0];
            case "Green": return this.views.get(p).color[1];
            case "Blue": return this.views.get(p).color[2];
            default: return p.variables.getOrDefault(field,0.0);
        }
    }

    private void update(final Piece p,final String field,final double value) {
        switch (field) {
            case "X": p.x=value; break;
            case "Y": p.y=value; break;
            case "Z": p.z=value; break;
            case "RotationX": p.rotationX=value; break;
            case "RotationY": p.rotationY=value; break;
            case "Angle": p.angle=value; break;
            case "Depth": p.depth=Math.max(0,value); break;
            case "Width": p.width=Math.max(0,value); break;
            case "Height": p.height=Math.max(0,value); break;
            case "ScaleX": p.width=Math.max(0,value*this.views.get(p).width); break;
            case "ScaleY": p.height=Math.max(0,value*this.views.get(p).height); break;
            case "Scale": p.scaleTo(Math.max(0.001,value),true); break;
            case "Opacity": this.views.get(p).opacity=value; break;
            case "Red": this.views.get(p).color[0]=(float)value; break;
            case "Green": this.views.get(p).color[1]=(float)value; break;
            case "Blue": this.views.get(p).color[2]=(float)value; break;
            default: p.variables.put(field,value); break;
        }
    }
    boolean playing(final Piece p, final String key) {
        for (final Channel c : this.active) {
            if (c.piece==p && c.key.equals(key) && c.fraction()<1) { return true; }
        }
        return false;
    }

    double progress(final Piece p, final String key) {
        for (final Channel c : this.active) {
            if (c.piece==p && c.key.equals(key)) { return c.fraction(); }
        }
        return 0;
    }

    void start(final Piece p, final String key, final String field, final double to, final String easing, final double seconds) {
        this.active.removeIf(c -> c.piece==p && c.key.equals(key) && c.field.equals(field));
        this.active.add(new Channel(p,key,field,this.value(p,field),to,easing,seconds));
    }

    void tint(final Piece p,final String key,final String rgb,final String easing,final double seconds) {
        final float[] color=GDLighting3D.color(rgb);
        this.start(p,key,"Red",color[0],easing,seconds);
        this.start(p,key,"Green",color[1],easing,seconds);
        this.start(p,key,"Blue",color[2],easing,seconds);
    }

    void advance(final double seconds) {
        for (final Channel c : this.active) {
            if (c.fraction()>=1 && c.elapsed>0) { continue; }
            c.elapsed+=seconds;
            final double factor=GDSceneTweenManager.ease(c.easing,c.fraction());
            this.update(c.piece,c.field,c.from+(c.to-c.from)*factor);
        }
    }
}
