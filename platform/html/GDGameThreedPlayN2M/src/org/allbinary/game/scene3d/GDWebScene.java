package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import playn.core.CoreSound;
import playn.core.Platform;
import playn.core.Pointer;
import react.Slot;

/** Browser services used by generated native Scene3D events. */
public class GDWebScene extends GDSceneEventState<GDWebScene.Actor> {
    protected String title = "";
    protected float[] background = {0, 0, 0};
    protected double fov = 45;
    protected double near = 1;
    protected double far = 10000;
    protected double ambient = 1;
    protected double direct;
    protected double sunElevation;
    protected double sunRotation;
    protected final HashMap<String, String> effects = new HashMap<>();
    protected final HashMap<String, Double> intensity = new HashMap<>();
    protected final HashMap<String, Actor> templates = new HashMap<>();
    private final HashMap<String, HashSet<String>> members = new HashMap<>();
    private final GDScenePointer pointer = new GDScenePointer();
    private final ArrayList<Actor> grab = new ArrayList<>();
    private final GDSceneTweenTracks<Actor> tracks = new GDSceneTweenTracks<>();
    private final HashMap<String, Float> pendingSounds = new HashMap<>();
    private final HashMap<String, CoreSound> sounds = new HashMap<>();
    private double previousTime;

    protected static class Button { }

    protected final class Actor extends GDSceneBody {
        final String asset;
        final String[] groups;
        final boolean draggable;
        final boolean repeat;
        boolean fit;
        boolean eye;
        boolean casts;
        boolean solid;
        boolean front;
        boolean transparent;
        boolean topRepeat;
        double tileScale = 1;
        String leftTexture = "";
        String rightTexture = "";
        String topTexture = "";
        float[] tint = {1, 1, 1};
        private String zTrack = "";

        Actor(final String name, final String asset, final String[] groups, final boolean model,
                final boolean draggable, final boolean repeat, final double x, final double y, final double z,
                final double width, final double height, final double depth, final double angle, final double rotationY) {
            super(name, model, angle);
            this.asset = asset;
            this.groups = groups;
            this.draggable = draggable;
            this.repeat = repeat;
            this.move(x, y);
            this.z = z;
            this.width = width;
            this.height = height;
            this.depth = depth;
            this.angle = angle;
            this.rotationY = rotationY;
        }

        @Override
        boolean matches(final String target) {
            if (this.name.equals(target)) { return true; }
            for (final String group : this.groups) {
                if (target.equals(group)) { return true; }
            }
            return GDWebScene.this.members.containsKey(target) && GDWebScene.this.members.get(target).contains(this.name);
        }

        void snap(final double dx, final double dy, final double originX, final double originY) {
            this.move(originX + Math.round((this.x - originX) / dx) * dx,
                    originY + Math.round((this.y - originY) / dy) * dy);
        }

        void removeTween(final String key) {
            GDWebScene.this.tracks.cancel(this, key);
            if (this.zTrack.equals(key)) { this.zTrack = ""; }
        }

        void tweenZ(final String key, final double z, final String easing, final double duration) {
            if (!this.zTrack.isEmpty()) { this.removeTween(this.zTrack); }
            this.zTrack = key;
            GDWebScene.this.tracks.start(this, key, "Z", z, easing, duration);
        }

        void finishTween() {
            if (!this.zTrack.isEmpty() && GDWebScene.this.tracks.progress(this, this.zTrack) >= 1) {
                final String key = this.zTrack;
                this.removeTween(key);
                GDWebScene.this.completed(this, key);
            }
        }
    }

    protected static float[] color(final String rgb) {
        final String[] values = rgb.split(";");
        return new float[]{Float.parseFloat(values[0]) / 255f, Float.parseFloat(values[1]) / 255f,
                Float.parseFloat(values[2]) / 255f};
    }

    protected void addToGroup(final String group, final String member) {
        if (!this.members.containsKey(group)) { this.members.put(group, new HashSet<String>()); }
        this.members.get(group).add(member);
    }

    protected void registerIllumination(final String name, final String kind, final double amount) {
        this.effects.put(name, kind);
        this.intensity.put(name, amount);
    }

    protected void light(final double elevation, final double rotation) {
        this.sunElevation = elevation;
        this.sunRotation = rotation;
    }

    protected void fitModel(final Actor piece) { piece.fit = true; }

    protected void camera(final Actor actor) {
        actor.eye = true;
        this.cameraX = actor.centerX();
        this.cameraY = actor.centerY();
        this.cameraZ = actor.z;
        this.yaw = Math.toRadians(actor.angle);
        this.pitch = Math.toRadians(actor.rotationY);
    }

    protected double randomStep(final double low, final double high, final double step) {
        if (step <= 0) { return low; }
        return low + step * Math.floor(Math.random() * (1 + Math.floor((high - low) / step)));
    }

    protected void sound(final String file, final double volume, final double rate) {
        final int dot = file.lastIndexOf('.');
        this.pendingSounds.put("wav/" + (dot < 0 ? file : file.substring(0, dot)), (float)Math.max(0, Math.min(1, volume / 100)));
    }

    protected GDWebScene nextScene(final int index) throws Exception { return this; }
    protected void start() { }
    protected void clicked(final Button button) { }
    protected void frame(final double seconds) { }
    protected void dragged(final Actor picked) { }
    protected void dropped(final Actor picked) { }
    protected void completed(final Actor picked, final String key) { }

    private void input(final Pointer.Event event) {
        final boolean hit = this.pointer.point(event.x(), event.y());
        if (event.kind == Pointer.Event.Kind.START && hit && this.grab.isEmpty()) {
            for (int index = this.pieces.size() - 1; index >= 0; index--) {
                final Actor actor = this.pieces.get(index);
                if (actor.draggable && actor.visible && actor.enabled
                        && this.pointer.grab(actor.x, actor.y, actor.z, actor.width, actor.height, actor.depth)) {
                    this.grab.add(actor);
                    this.dragged(actor);
                    return;
                }
            }
        } else if (!this.grab.isEmpty()) {
            final Actor actor = this.grab.get(0);
            if (hit && event.kind != Pointer.Event.Kind.CANCEL) {
                actor.move(this.pointer.dragX(), this.pointer.dragY());
            }
            if (event.kind.isEnd) {
                this.grab.clear();
                this.dropped(actor);
            }
        }
    }

    public boolean launch(final Platform platform) {
        if (this.pieces.isEmpty()) { return false; }
        final GDWebSceneRenderer renderer = new GDWebSceneRenderer(platform.graphics().gl);
        for (final Actor actor : this.pieces) {
            if (actor.fit) { renderer.fitModel(actor, actor.asset); }
        }
        this.start();
        final Pointer events = new Pointer(platform);
        events.events.connect(new Slot<Pointer.Event>() {
            @Override public void onEmit(final Pointer.Event event) { GDWebScene.this.input(event); }
        });
        this.previousTime = platform.time();
        platform.frame.connect(new Slot<Platform>() {
            @Override public void onEmit(final Platform current) { GDWebScene.this.render(current, renderer); }
        });
        return true;
    }

    private void render(final Platform platform, final GDWebSceneRenderer renderer) {
        final double now = platform.time();
        final double delta = Math.max(0, Math.min(0.1, (now - this.previousTime) / 1000));
        this.previousTime = now;
        this.elapsed += delta;
        this.tracks.advance(delta);
        for (final Actor actor : this.pieces) { actor.finishTween(); }
        this.frame(delta);
        for (final String name : this.pendingSounds.keySet()) {
            if (!this.sounds.containsKey(name)) { this.sounds.put(name, platform.assets().getSound(name)); }
            final CoreSound sound = this.sounds.get(name);
            sound.setVolume(this.pendingSounds.get(name));
            sound.play();
        }
        this.pendingSounds.clear();
        final int w = Math.round(platform.graphics().viewWidth());
        final int h = Math.round(platform.graphics().viewHeight());
        if (w <= 0 || h <= 0) { return; }
        final double focal = GDScenePointer.focalLength(w, h, this.width, this.height, this.fov);
        this.pointer.camera(this.cameraX, this.cameraY, this.cameraZ, this.yaw, this.pitch, w, h, focal);
        final double vertical = Math.toDegrees(2 * Math.atan(h / (2 * focal)));
        renderer.begin(w, h, this.cameraX, this.cameraY, this.cameraZ, this.yaw, this.pitch, vertical, this.near, this.far);
        for (final Actor actor : this.pieces) {
            if (actor.visible && !actor.eye && !this.hiddenLayers.contains(actor.layer)) {
                renderer.draw(actor, actor.asset, GDWebScene.NO_FACES, actor.model, actor.repeat, actor.tileScale);
            }
        }
        renderer.end();
    }

    private static final String[] NO_FACES = new String[0];
}
