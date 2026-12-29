package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;

/** Camera, input and event operations shared by the desktop and browser scenes. */
public class GDSceneDisplayState<Actor extends GDSceneBody> extends GDSceneEventState<Actor> {
    protected void cameraPose(final double x,final double y,final double z,final double rotationX,final double rotationZ) {
        this.cameraX=x;
        this.cameraY=y;
        this.cameraZ=z;
        this.cameraConfigured=true;
        this.pitch=Math.toRadians(90-rotationX);
        this.yaw=Math.toRadians(rotationZ-90);
    }
    protected final ArrayList<Pending> scheduled=new ArrayList<>();
    protected boolean linearFog=true;
    protected boolean exponentialFog=true;
    protected double hemisphere;
    public int lightChanges;
    public int callbacks;

    private static final class Pending {
        final double time;
        final Runnable resume;
        Pending(final double time,final Runnable resume) {
            this.time=time;
            this.resume=resume;
        }
    }

    protected void delay(final double seconds,final Runnable callback) {
        this.scheduled.add(new Pending(this.elapsed+Math.max(0,seconds),this.withSelection(callback)));
    }

    protected void resumeDue() {
        int size=this.scheduled.size();
        for (int i=0;i<size;i++) {
            final Pending pending=this.scheduled.get(i);
            if (pending.time<=this.elapsed) {
                this.scheduled.remove(i);
                size--;
                i--;
                this.callbacks++;
                pending.resume.run();
            }
        }
    }
    final HashMap<String,Actor> bounds=new HashMap<>();
    final HashMap<String,GDSceneTerrainData> grounds=new HashMap<>();
    GDSceneCharacter3D<Actor> controller(final Actor p) {
        for (final GDSceneCharacter3D<Actor> movement : this.controllers) {
            if (movement.actor==p) { return movement; }
        }
        throw new IllegalArgumentException("No 3D character controller for "+p.name);
    }
    protected final ArrayList<GDSceneCharacter3D<Actor>> controllers=new ArrayList<>();
    public int rayHits;

    public double rayX;
    public double rayY;
    public double rayZ;
    public double rayDistance;
    void selectRay(final Actor piece) {
        this.picked.clear();
        this.picked.add(piece);
        this.selection.put(piece.name,piece);
    }
    protected final ArrayList<Actor> picked=new ArrayList<>();
    protected static class Caption {
        final String name;
        double x;
        double y;
        double size;
        final double width;
        String rgb;
        void setColor(final String color) { this.rgb=color; }
        void setFontSize(final double size) { this.size=size; }
        String text;
        boolean centered;
        String layer = "";
        boolean visible = true;

        // The canvas text renderer uses a fallback font until bitmap atlas drawing is available.
        Caption(final String name, final double x, final double y, final String font, final String atlas,
                final int scale, final String color, final String value) {
            this(name, x, y, font, 19.0 * scale, color, value);
        }

        Caption(final String name, final double x, final double y, final String font, final double size,
                final String color, final String value) {
            this(name, x, y, font, size, color, value, 0, false);
        }

        Caption(final String name, final double x, final double y, final String font, final double size,
                final String color, final String value, final double width, final boolean centered) {
            this.name = name;
            this.x = x;
            this.y = y;
            this.size = size;
            this.width = width;
            this.rgb = color;
            this.text = value;
            this.centered = centered;
        }

        void update(final String value) { this.text = value; }
    }

    protected boolean cameraConfigured;
    protected static final class Stick {
        final HashSet<String> groups=new HashSet<>();
        final String name;
        final String identifier;
        int controller=1;
        boolean visible=true;
        boolean enabled=true;
        boolean followPointer;
        String layer="";
        double x;
        double y;
        final double dead;
        final String base;
        final String thumb;
        double dx;
        double dy;
        boolean held;
        Stick(final String name, final String identifier, final double x, final double y, final double dead,
                final String base, final String thumb) {
            this.name=name;
            this.identifier=identifier;
            this.x=x;
            this.y=y;
            this.dead=dead;
            this.base=base;
            this.thumb=thumb;
        }
        boolean move(final double x, final double y, final boolean start, final boolean stop) {
            final double length = Math.sqrt(x * x + y * y);
            if (start && length <= 1) { this.held = true; }
            if (!this.held) { return false; }
            if (stop) {
                this.held = false;
                if (this.followPointer) { this.visible = false; }
            }
            final double scale = this.held && length > this.dead ? 1 / Math.max(1, length) : 0;
            this.dx = x * scale;
            this.dy = y * scale;
            return true;
        }

        boolean points(final String direction) {
            if (Math.abs(this.dy)>Math.abs(this.dx)) { return (this.dy<0 ? "Up" : "Down").equals(direction); }
            if (this.dx!=0) { return (this.dx<0 ? "Left" : "Right").equals(direction); }
            return false;
        }
    }

    protected final ArrayList<Stick> sticks=new ArrayList<>();
    protected final ArrayList<String> sky=new ArrayList<>();
    protected final ArrayList<Actor> tracked=new ArrayList<>();
    private double trackOffsetZ;
    protected double trackAhead;
    protected boolean followElevation=true;
    protected double angleOffset;
    protected double rotationHalf;
    private double pitchHalf;
    private double zHalf;
    private double focusZ;
    protected boolean holdingStick(final String name) {
        for (final Stick stick : this.sticks) {
            if (stick.held && stick.enabled && stick.visible
                    && (stick.name.equals(name) || stick.identifier.equals(name) || stick.groups.contains(name))) { return true; }
        }
        return false;
    }
    protected Stick stick(final String name) {
        for (final Stick stick : this.sticks) {
            if (stick.name.equals(name) || stick.identifier.equals(name)) { return stick; }
        }
        throw new IllegalArgumentException("Missing joystick "+name);
    }
    protected void addStick(final String name,final String identifier,final double x,final double y,final double dead,
            final String base,final String thumb) {
        this.sticks.add(new Stick(name,identifier,x,y,dead,base,thumb));
    }
    protected void activateCamera(final Actor actor,final boolean enable) {
        if (!enable) {
            this.tracked.remove(actor);
            return;
        }
        final double[] config=actor.cameraConfig;
        if (config.length!=9) { throw new IllegalStateException("No camera on "+actor.name); }
        this.trackAhead=config[0];
        this.followElevation=config[1]!=0;
        this.targeted=false;
        this.track(actor,config[2],config[3],config[4],config[5],config[6],config[7],config[8]);
    }

    protected void track(final Actor piece, final double distance, final double elevation, final double rotation,
            final double yawHalf, final double elevationHalf, final double zHalf,final double offsetZ) {
        this.tracked.clear();
        this.tracked.add(piece);
        this.cameraConfigured=true;
        this.trackOffsetZ=offsetZ;
        this.targetAngle=piece.angle;
        this.elevationOffset=elevation;
        this.angleOffset=rotation;
        this.rotationHalf=yawHalf;
        this.pitchHalf=elevationHalf;
        this.zHalf=zHalf;
        piece.distance=distance;
        this.yaw=Math.toRadians(piece.angle+rotation);
        this.pitch=Math.toRadians(piece.rotationY+elevation);
        this.focusZ=piece.z;
    }

    private static double fraction(final double seconds,final double half) {
        return half<=0 ? 1 : 1-Math.pow(0.5,seconds/half);
    }

    protected void follow(final double seconds) {
        final Actor piece=this.tracked.get(0);
        if (!piece.carControllers.isEmpty()) { this.pitch=piece.carControllers.get(0).restorePitch(this.pitch); }
        final double diff=Math.toRadians((this.targeted ? this.targetAngle : piece.angle)+this.angleOffset)-this.yaw;
        this.yaw+=Math.atan2(Math.sin(diff),Math.cos(diff))*GDSceneDisplayState.fraction(seconds,this.rotationHalf);
        this.pitch=this.lerp(this.pitch,Math.toRadians((this.followElevation ? piece.rotationY : 0)+this.elevationOffset),GDSceneDisplayState.fraction(seconds,this.pitchHalf));
        this.focusZ=this.lerp(this.focusZ,piece.z,GDSceneDisplayState.fraction(seconds,this.zHalf));
        final double range=piece.distance*Math.cos(this.pitch)-this.trackAhead;
        this.cameraX=piece.x-range*Math.cos(this.yaw);
        this.cameraY=piece.y-range*Math.sin(this.yaw);
        this.cameraZ=this.focusZ+this.trackOffsetZ+piece.distance*Math.sin(this.pitch);
        if (!piece.carControllers.isEmpty()) {
            final GDSceneCar3D car=piece.carControllers.get(0);
            car.clearView(this.cameraX,this.cameraY,this.cameraZ,this.pitch,seconds);
            this.cameraZ=car.cameraHeight;
            this.pitch=car.cameraPitch;
        }
        this.cameraObstacles(piece);
    }

    double axis(final boolean horizontal) {
        return this.axis(horizontal,"Primary");
    }
    public double axis(final boolean horizontal,final String id) {
        return this.axis(horizontal,id,1);
    }
    public double axis(final boolean horizontal,final String id,final int controller) {
        for (final Stick stick : this.sticks) {
            if (stick.controller==controller && stick.held && stick.enabled && !this.hiddenLayers.contains(stick.layer) && id.equals(stick.identifier)) {
                return horizontal ? stick.dx : stick.dy;
            }
        }
        return 0;
    }

    protected Actor first(final String name) {
        if (this.selection.containsKey(name)) { return this.selection.get(name); }
        for (final Actor actor : this.pieces) {
            if (actor.matches(name)) { return actor; }
        }
        throw new IllegalArgumentException("Missing object " + name);
    }

    protected void smoothFollow(final double seconds) {
        for (final Actor piece : this.pieces) {
            if (piece.smoothEnabled && piece.smooth>0) {
                final double weight=1-Math.pow(1-Math.min(1,piece.smooth),seconds);
                if (piece.followX) { this.cameraX=this.lerp(this.cameraX,piece.x+piece.offsetX,weight); }
                if (piece.followY) { this.cameraY=this.lerp(this.cameraY,piece.y+piece.offsetY,weight); }
            }
        }
    }

    protected void restartClock(final String name,final String clock) {
        this.first(name).clocks.put(clock,this.elapsed);
    }
    protected double clock(final String name,final String clock) {
        final Actor piece=this.first(name);
        piece.clocks.putIfAbsent(clock,this.elapsed);
        return this.elapsed-piece.clocks.get(clock);
    }

    protected double clockScale=1;

    protected final HashMap<String,Double> timers=new HashMap<>();
    protected final HashSet<Integer> triggered=new HashSet<>();

    protected void removeTimer(final String name) { this.timers.remove(name); }
    protected void resetTimer(final String name) { this.timers.put(name,this.elapsed); }
    protected double timer(final String name) {
        if (!this.timers.containsKey(name)) { this.resetTimer(name); }
        return this.elapsed-this.timers.get(name);
    }
    protected boolean once(final int node,final boolean enabled) {
        this.events.visited.add(node);
        if (!enabled) { this.triggered.remove(node); return false; }
        return this.triggered.add(node);
    }

    protected String displayNumber(final double value) {
        return value==Math.rint(value) ? Long.toString((long)value) : Double.toString(value);
    }

    protected String clickName="";

    protected void flag(final String name,final String key,final boolean value) {
        final double flag=value ? 1.0 : 0.0;
        if (this.selection.containsKey(name)) { this.selection.get(name).variables.put(key,flag); }
        else {
            for (final Actor piece : this.events.selected(name)) { piece.variables.put(key,flag); }
        }
    }

    protected void separate(final String name,final String obstacle) {
        final Actor moving=this.first(name);
        for (final Actor wall : this.pieces) {
            if (!wall.matches(obstacle)) { continue; }
            final double dx=moving.centerX()-wall.centerX();
            final double dy=moving.centerY()-wall.centerY();
            final double overlapX=(moving.width+wall.width)/2-Math.abs(dx);
            final double overlapY=(moving.height+wall.height)/2-Math.abs(dy);
            if (overlapX<=0 || overlapY<=0) { continue; }
            if (overlapX<overlapY) {
                moving.x+=Math.copySign(overlapX,dx);
                moving.vx=0;
            } else {
                moving.y+=Math.copySign(overlapY,dy);
                moving.vy=0;
            }
        }
    }

    protected void opacity(final String name,final double value) {
        for (final Button button : this.buttons) {
            if (this.belongs(button.name,name)) { button.opacity=(float)Math.max(0,Math.min(1,value/255)); }
        }
    }

    protected void activatePanel(final String name,final boolean active) {
        for (final Button button : this.buttons) {
            if (this.belongs(button.name,name)) { button.interactive=active; }
        }
    }

    protected boolean activePanel(final String name) {
        for (final Button button : this.buttons) {
            if (button.interactive && this.belongs(button.name,name)) { return true; }
        }
        return false;
    }

    protected void controlFrame(final String name,final String animation) {
        this.strings.put("$frame."+name,animation);
        for (final Button button : this.buttons) {
            if (button.name.equals(name)) { button.visible=button.animation.equals(animation) && this.variable("$hidden."+name)==0; }
        }
    }

    protected void moveControl(final String prefix,final Iterable<? extends Caption> labels,final String key,
            final double coordinate,final boolean horizontal) {
        final double delta=coordinate-this.variable(key);
        this.numbers.put(key,coordinate);
        for (final Button element : this.buttons) {
            if (!element.name.startsWith(prefix)) { continue; }
            if (horizontal) { element.x+=delta; } else { element.y+=delta; }
        }
        for (final Caption element : labels) {
            if (!element.name.startsWith(prefix)) { continue; }
            if (horizontal) { element.x+=delta; } else { element.y+=delta; }
        }
    }

    protected int pendingScene=-1;
}
