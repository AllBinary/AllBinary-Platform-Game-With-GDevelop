package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;

/** Native scene state that generated event blocks access on both backends. */
public class GDSceneEventState<Actor extends GDSceneBody> {
    public final ArrayList<Actor> pieces=new ArrayList<>();
    public final HashMap<String,Double> numbers=new HashMap<>();
    protected final HashMap<String,Actor> selection=new HashMap<>();
    protected final HashSet<String> hiddenLayers=new HashSet<>();
    protected final GDSceneDynamics<Actor> events=new GDSceneDynamics<>(this);
    protected double cameraX;
    protected double cameraY;
    protected double cameraZ;
    protected double yaw;
    protected double pitch;
    protected double elapsed;
    protected final HashMap<String,Boolean> layerShake=new HashMap<>();
    protected double shakeX;
    protected double shakeY;
    protected final HashMap<String,double[]> overlayShakes=new HashMap<>();

    protected void shakeOverlay(final String name,final double seconds,final double x,final double y) {
        this.overlayShakes.put(name,new double[]{this.elapsed+seconds,x,y});
    }
    protected double shakeOffset(final String name,final int axis) {
        if (!this.overlayShakes.containsKey(name)) { return 0; }
        final double[] values=this.overlayShakes.get(name);
        if (this.elapsed>=values[0]) { return 0; }
        return values[axis]*Math.sin((axis==1 ? 110 : 130)*this.elapsed);
    }
    protected final HashMap<String,String> strings=new HashMap<>();

    protected double numberValue(final String text) {
        try { return Double.parseDouble(text); } catch (final NumberFormatException invalid) { return 0; }
    }
    protected int childCount(final String name) {
        final String prefix=name+"[";
        int size=0;
        for (final String key : this.numbers.keySet()) {
            if (key.startsWith(prefix)) { size=Math.max(size,1+Integer.parseInt(key.substring(prefix.length(),key.indexOf(']',prefix.length())))); }
        }
        for (final String key : this.strings.keySet()) {
            if (key.startsWith(prefix)) { size=Math.max(size,1+Integer.parseInt(key.substring(prefix.length(),key.indexOf(']',prefix.length())))); }
        }
        return size;
    }
    public int forces;

    protected void forceToward(final Actor piece,final double magnitude,final double x,final double y,final double z,final double dt) {
        final double dx=x-piece.centerX();
        final double dy=y-piece.centerY();
        final double dz=z-piece.z;
        final double length=Math.sqrt(dx*dx+dy*dy+dz*dz);
        final double mass=piece.massOverride>0 ? piece.massOverride
                : piece.width*piece.height*piece.depth*piece.density/Math.pow(piece.worldScale,3);
        if (!(length>0 && mass>0) || !piece.pushable) { return; }
        final double speed=magnitude*piece.worldScale*dt/(length*mass);
        piece.vx+=dx*speed;
        piece.vy+=dy*speed;
        piece.falling-=dz*speed;
        this.forces++;
    }

    protected void facePosition(final String name,final double x,final double y,final boolean selected) {
        for (final Actor piece : this.pieces) {
            if (!piece.matches(name) || (selected && piece!=this.selection.get(name))) { continue; }
            final double dx=x-piece.centerX();
            final double dy=y-piece.centerY();
            if (dx!=0 || dy!=0) { piece.angle=Math.toDegrees(Math.atan2(dy,dx)); }
        }
    }
    private final ArrayList<Actor> blockedModels=new ArrayList<>();

    public int occluders() { return this.blockedModels.size(); }
    protected boolean occluded(final Actor model) { return this.blockedModels.contains(model); }

    protected void cameraObstacles(final Actor target) {
        final double x=this.cameraX-target.x;
        final double y=this.cameraY-target.y;
        final double distance=Math.hypot(x,y);
        this.blockedModels.clear();
        // Check a small cross on the target so an edge of a bush cannot hide the
        // character while a single centre ray passes just above the foliage.
        final double rise=this.cameraZ-target.centerZ();
        final double span=Math.hypot(distance,rise);
        if (span>1) {
            final double[] eye={this.cameraX,this.cameraY,this.cameraZ};
            final double side=distance>0 ? 0.35*Math.min(target.width,target.height)/distance : 0;
            final double height=0.35*target.depth;
            final double[][] rays={{-x,-y,-rise},{-x,-y,-rise+height},{-x,-y,-rise-height},
                    {-x+y*side,-y-x*side,-rise},{-x-y*side,-y+x*side,-rise}};
            for (final Actor model:this.pieces) {
                if (!model.model || !model.visible || model==target || model.pushable || model.kinematic) { continue; }
                if (Math.abs(model.x-target.x)>distance+model.width+model.height
                        || Math.abs(model.y-target.y)>distance+model.width+model.height) { continue; }
                for (final double[] ray:rays) {
                    if (model.hit(eye,ray)<=1) {
                        this.blockedModels.add(model);
                        break;
                    }
                }
            }
        }
    }


    protected int width=1280;
    protected int height=720;
    public int contacts;
    public int restarts;
    public int jumps;
    public int landings;
    protected boolean pointerLocked;
    protected double deltaX;
    protected double deltaY;
    protected double targetAngle;
    protected boolean targeted;
    protected double elevationOffset;
    public double viewAngle() { return Math.toDegrees(this.yaw)+90; }
    protected void targetAngle(final double value) {
        this.targetAngle=value;
        this.targeted=true;
    }

    public boolean key(final String name) { return false; }
    double axis(final boolean horizontal) { return 0; }
    boolean jumpingButton() { return false; }
    void touch(final Actor other) {}
    public double terrainZ(final double x,final double y) { return Double.NEGATIVE_INFINITY; }

    protected double timeFromStart() { return this.elapsed; }
    protected double variable(final String name) { return this.numbers.getOrDefault(name,0.0); }
    protected double lerp(final double from,final double to,final double amount) { return from+(to-from)*amount; }
    protected void orbit(final double x,final double y,final double distance,final double rotation,final double elevation) {
        this.yaw=Math.toRadians(rotation-90);
        this.pitch=Math.toRadians(elevation);
        final double range=distance*Math.cos(this.pitch);
        this.cameraX=x-range*Math.cos(this.yaw);
        this.cameraY=y-range*Math.sin(this.yaw);
        this.cameraZ=distance*Math.sin(this.pitch);
    }

    protected boolean occupied(final String name,final double x,final double y) {
        for (final Actor piece : this.pieces) {
            if (piece.matches(name) && piece.x==x && piece.y==y) { return true; }
        }
        return false;
    }

    public double viewPitch() { return 90-Math.toDegrees(this.pitch); }
}
