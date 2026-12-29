package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;

/** Frame-independent tween channels used by both native Scene3D renderers. */
class GDSceneTweenTracks<Piece extends GDSceneBody> {
    private final class Channel {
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

    static final class View {
        final double width;
        final double height;
        double opacity=255;
        final float[] color;
        View(final double width, final double height) {
            this(width,height,new float[]{1,1,1});
        }
        View(final double width, final double height,final float[] color) {
            this.width=width;
            this.height=height;
            this.color=color;
        }
    }

    private final ArrayList<Channel> active=new ArrayList<>();
    final HashMap<Piece,View> views=new HashMap<>();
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
            case "bounce": case "easeOutBounce": return GDSceneTweenTracks.bounce(t);
            case "bouncePast": return t*2.75<1?GDSceneTweenTracks.bounce(t):2-GDSceneTweenTracks.bounce(t);
            case "easeInQuad": return t*t;
            case "easeInCubic": return t*t*t;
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

    void cancel(final Piece piece, final String key) {
        for (int index = this.active.size() - 1; index >= 0; index--) {
            final Channel channel = this.active.get(index);
            if (channel.piece == piece && channel.key.equals(key)) { this.active.remove(index); }
        }
    }

    void start(final Piece p, final String key, final String field, final double to, final String easing, final double seconds) {
        this.active.removeIf(c -> c.piece==p && c.key.equals(key) && c.field.equals(field));
        this.active.add(new Channel(p,key,field,this.value(p,field),to,easing,seconds));
    }

    void modelTint(final Piece p,final float[] color,final String key,final String rgb,final String easing,final double seconds) {
        if (!this.views.containsKey(p)) { this.views.put(p,new View(p.width,p.height,color)); }
        this.tint(p,key,rgb,easing,seconds);
    }

    void tint(final Piece p,final String key,final String rgb,final String easing,final double seconds) {
        final String[] channels=rgb.split(";");
        final float[] color={Float.parseFloat(channels[0])/255,Float.parseFloat(channels[1])/255,Float.parseFloat(channels[2])/255};
        this.start(p,key,"Red",color[0],easing,seconds);
        this.start(p,key,"Green",color[1],easing,seconds);
        this.start(p,key,"Blue",color[2],easing,seconds);
    }

    void advance(final double seconds) {
        for (final Channel c : this.active) {
            if (c.fraction()>=1 && c.elapsed>0) { continue; }
            c.elapsed+=seconds;
            final double factor=GDSceneTweenTracks.ease(c.easing,c.fraction());
            this.update(c.piece,c.field,c.from+(c.to-c.from)*factor);
        }
    }
}
