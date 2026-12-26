package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import org.allbinary.game.scene3d.GDJoglScene.Piece;

/** Shared event state for object selections and scene camera/variable tweens. */
final class GDSceneDynamics {
    private final GDJoglScene scene;
    private final HashMap<String,ArrayList<Piece>> groups=new HashMap<>();
    private final HashMap<String,Tween> tweens=new HashMap<>();
    private final ArrayList<Piece> initial=new ArrayList<>();
    private final HashMap<String,Double> values=new HashMap<>();
    private final HashSet<String> hidden=new HashSet<>();
    final HashSet<String> released=new HashSet<>();
    final HashSet<Integer> visited=new HashSet<>();
    private double initialZ;
    private double initialPitch;
    private double initialYaw;

    GDSceneDynamics(final GDJoglScene scene) { this.scene=scene; }

    void save() {
        this.initial.addAll(this.scene.pieces);
        this.values.putAll(this.scene.numbers);
        this.hidden.addAll(this.scene.hiddenLayers);
        this.initialZ=this.scene.cameraZ;
        this.initialPitch=this.scene.pitch;
        this.initialYaw=this.scene.yaw;
    }

    void restore() {
        this.scene.pieces.clear();
        this.scene.pieces.addAll(this.initial);
        this.scene.numbers.clear();
        this.scene.numbers.putAll(this.values);
        this.scene.hiddenLayers.clear();
        this.scene.hiddenLayers.addAll(this.hidden);
        this.scene.cameraZ=this.initialZ;
        this.scene.pitch=this.initialPitch;
        this.scene.yaw=this.initialYaw;
        this.tweens.clear();
        this.groups.clear();
        this.released.clear();
        for (final Piece piece : this.initial) {
            piece.angle=piece.startAngle;
            piece.strings.clear();
        }
    }

    ArrayList<Piece> selected(final String name) {
        if (this.groups.containsKey(name)) { return this.groups.get(name); }
        final ArrayList<Piece> result=new ArrayList<>();
        for (final Piece piece : this.scene.pieces) {
            if (piece.matches(name)) { result.add(piece); }
        }
        return result;
    }

    void all(final String name) {
        this.groups.remove(name);
        this.scene.selection.remove(name);
    }

    void remove(final String name) {
        if (this.scene.selection.containsKey(name)) {
            this.scene.pieces.remove(this.scene.selection.remove(name));
        } else {
            this.scene.pieces.removeAll(this.selected(name));
        }
        this.groups.remove(name);
    }

    boolean pickText(final String name,final String variable,final String expected) {
        final ArrayList<Piece> filtered=new ArrayList<>();
        for (final Piece piece : this.selected(name)) {
            if (expected.equals(piece.strings.getOrDefault(variable,""))) { filtered.add(piece); }
        }
        this.groups.put(name,filtered);
        return !filtered.isEmpty();
    }

    void text(final String name,final String variable,final String value) {
        for (final Piece piece : this.selected(name)) { piece.strings.put(variable,value); }
    }

    boolean withinDistance(final String name,final String other,final double distance) {
        this.all(name);
        this.all(other);
        final ArrayList<Piece> picked=new ArrayList<>();
        final ArrayList<Piece> nearby=new ArrayList<>();
        for (final Piece a : this.scene.pieces) {
            if (!a.matches(name)) { continue; }
            for (final Piece b : this.scene.pieces) {
                if (!b.matches(other) || a==b) { continue; }
                final double x=GDJoglScene.centerX(a)-GDJoglScene.centerX(b);
                final double y=GDJoglScene.centerY(a)-GDJoglScene.centerY(b);
                final double z=a.centerZ()-b.centerZ();
                if (x*x+y*y+z*z<=distance*distance) {
                    if (!picked.contains(a)) { picked.add(a); }
                    if (!nearby.contains(b)) { nearby.add(b); }
                }
            }
        }
        if (picked.isEmpty()) { return false; }
        this.groups.put(name,picked);
        if (!name.equals(other)) { this.groups.put(other,nearby); }
        return true;
    }

    boolean overlap(final String name,final String other) {
        this.all(name);
        this.all(other);
        for (final Piece a : this.scene.pieces) {
            if (!a.matches(name)) { continue; }
            for (final Piece b : this.scene.pieces) {
                if (!b.matches(other) || a==b) { continue; }
                final double dx=Math.abs(GDJoglScene.centerX(a)-GDJoglScene.centerX(b));
                final double dy=Math.abs(GDJoglScene.centerY(a)-GDJoglScene.centerY(b));
                if (dx>=(a.width+b.width)/2 || dy>=(a.height+b.height)/2) { continue; }
                this.select(name,a);
                this.select(other,b);
                return true;
            }
        }
        return false;
    }

    private void select(final String name,final Piece piece) {
        this.scene.selection.put(name,piece);
        final ArrayList<Piece> one=new ArrayList<>();
        one.add(piece);
        this.groups.put(name,one);
    }

    void release(final String key) { this.released.add(key); }

    private static final class Tween {
        final double start;
        final double duration;
        final String property;
        final double from;
        final double to;
        boolean applied;
        Tween(final String property,final double start,final double duration,final double from,final double to) {
            this.property=property;
            this.start=start;
            this.duration=duration;
            this.from=from;
            this.to=to;
        }
    }

    void tween(final String key,final String property,final double value,final double milliseconds) {
        this.tweens.put(key,new Tween(property,this.scene.timeFromStart(),milliseconds/1000,this.read(property),value));
    }

    boolean playing(final String key) {
        final Tween tween=this.tweens.get(key);
        return tween!=null && this.scene.timeFromStart()-tween.start<tween.duration;
    }

    boolean finished(final String key) { return this.tweens.containsKey(key) && !this.playing(key); }

    private double read(final String property) {
        switch (property) {
            case "@x": return this.scene.cameraX;
            case "@y": return this.scene.cameraY;
            case "@angle": return Math.toDegrees(this.scene.yaw)+90;
            default: return this.scene.variable(property);
        }
    }

    private void set(final String property,final double value) {
        switch (property) {
            case "@x": this.scene.cameraX=value; break;
            case "@y": this.scene.cameraY=value; break;
            case "@angle": this.scene.yaw=Math.toRadians(value-90); break;
            default: this.scene.numbers.put(property,value);
        }
    }

    void update() {
        this.visited.clear();
        this.groups.clear();
        for (final Tween tween : this.tweens.values()) {
            final double elapsed=this.scene.timeFromStart()-tween.start;
            if (!tween.applied) {
                this.set(tween.property,this.scene.lerp(tween.from,tween.to,tween.duration==0 ? 1 : Math.min(1,elapsed/tween.duration)));
                if (elapsed>=tween.duration) { tween.applied=true; }
            }
        }
    }
}
