package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;

/** Native scene state that generated event blocks access on both backends. */
public class GDSceneEventState<Actor extends GDSceneBody> {

    static class OverlayState {
        static final class Frame {
            final String image;
            final double x;
            final double y;
            Frame(final String image,final double x,final double y) {
                this.image=image;
                this.x=x;
                this.y=y;
            }
        }
        static final class Instance {
            final String name;
            final String layer;
            final double x;
            final double y;
            String value="";
            Instance(final String name,final String layer,final double x,final double y) {
                this.name=name;
                this.layer=layer;
                this.x=x;
                this.y=y;
            }
        }
        boolean enabled;
        final HashMap<String,LinkedHashMap<String,Frame>> sprites=new HashMap<>();
        final HashSet<String> labelNames = new HashSet<>();
        final ArrayList<Instance> instances=new ArrayList<>();

        void sprite(final String name,final String animation,final String image,final double ox,final double oy) {
            this.sprites.computeIfAbsent(name,key -> new LinkedHashMap<>()).put(animation,new Frame(image,ox,oy));
        }
        void create(final String name,final double x,final double y,final String layer) {
            final Instance instance=new Instance(name,layer,x,y);
            if (this.sprites.containsKey(name)) { instance.value=this.sprites.get(name).keySet().iterator().next(); }
            this.instances.add(instance);
        }
        void value(final String name,final String value) {
            for (int i=this.instances.size()-1;i>=0;i--) {
                final Instance item=this.instances.get(i);
                if (item.name.equals(name)) { item.value=value; return; }
            }
        }
        String valueAt(final String name,final int index) {
            int found=0;
            for (final Instance item : this.instances) {
                if (item.name.equals(name) && found++==index) { return item.value; }
            }
            return "";
        }
        boolean delete(final String name) {
            if (!this.sprites.containsKey(name) && !this.labelNames.contains(name)) { return false; }
            this.instances.removeIf(item -> item.name.equals(name));
            return true;
        }
    }

    protected static final class Button {
        String pressedImage="";
        final String name;
        final String animation;
        final String image;
        double x;
        double y;
        boolean outlined;
        boolean centered;
        boolean interactive=true;
        boolean flippedX;
        int order;
        String hover="";
        String layer="";
        boolean visible=true;
        boolean jumpControl;
        String checked="";
        final double width;
        final double height;
        final double originX;
        final double originY;
        Button(final String name, final String animation, final String image, final double x, final double y,
                final double width, final double height, final double originX, final double originY) {
            this.width=width;
            this.height=height;
            this.originX=originX;
            this.originY=originY;
            this.name=name;
            this.animation=animation;
            this.image=image;
            this.x=x;
            this.y=y;
        }
    }
    protected static final class Marker {
        final HashMap<String,String> frames=new HashMap<>();
        String animation="";
        boolean visible=true;
        double x;
        double y;
        double z;
        double width;
        double height;
        Marker(final double x,final double y,final double z) {
            this.x=x;
            this.y=y;
            this.z=z;
        }
        void pose(final String animation,final String image) {
            if (this.animation.isEmpty()) { this.animation=animation; }
            this.frames.put(animation,image);
        }
        double centerX() { return this.x+this.width/2; }
        double centerY() { return this.y+this.height/2; }
        void snap(final double w,final double h,final double dx,final double dy) {
            this.x=w*Math.round((this.x-dx)/w)+dx;
            this.y=h*Math.round((this.y-dy)/h)+dy;
        }
    }
    protected final ArrayList<Button> buttons = new ArrayList<>();
    protected final HashMap<String, Marker> markers = new HashMap<>();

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
    static class Dialog {
        final String name;
        final String layer;
        final int x;
        final int y;
        final int width;
        final int height;
        final int[] yes;
        final int[] no;
        int choice=-1;

        Dialog(final String name,final String layer,final int x,final int y,final int width,final int height,
                final int[] positive,final int[] negative) {
            this.name=name;
            this.layer=layer;
            this.x=x;
            this.y=y;
            this.width=width;
            this.height=height;
            this.yes=positive;
            this.no=negative;
        }

        private static boolean contains(final int[] box,final double x,final double y) {
            return x>=box[0] && x<box[0]+box[2] && y>=box[1] && y<box[1]+box[3];
        }

        void release(final double x,final double y) {
            if (Dialog.contains(this.yes,x-this.x,y-this.y)) { this.choice=0; }
            else if (Dialog.contains(this.no,x-this.x,y-this.y)) { this.choice=1; }
        }
    }

    public int forces;
    final GDSceneBombs<Actor> bombs=new GDSceneBombs<>(this);

    void overlayProxy(final String name,final double x,final double y,final double width,final double height) {}
    ArrayList<Actor> matching(final String name) { return this.events.selected(name); }
    protected void add(final Actor actor) { this.pieces.add(actor); }
    protected Actor last() { return this.pieces.get(this.pieces.size()-1); }
    protected boolean overlapPair(final Actor a,final Actor b) {
        return a!=b && Math.abs(a.centerX()-b.centerX())<(a.width+b.width)/2
                && Math.abs(a.centerY()-b.centerY())<(a.height+b.height)/2;
    }
    protected void removeBody(final Actor actor) { this.pieces.remove(actor); }
    void createObject(final String name,final double x,final double y) {}

    protected double directionTo(final Actor source,final double x,final double y) {
        return Math.toDegrees(Math.atan2(y-source.centerY(),x-source.centerX()));
    }

    protected final HashSet<String> fired=new HashSet<>();
    public int shots;
    public int expired;

    protected void fire(final Actor actor,final String projectile,final double x,final double y,final double angle,final double speed) {
        if (actor.nextShot>this.elapsed) { return; }
        actor.nextShot=this.elapsed+actor.shotCooldown;
        this.fired.add(actor.name);
        final int before=this.pieces.size();
        this.createObject(projectile,x,y);
        if (this.pieces.size()<=before) { return; }
        final Actor shot=this.pieces.get(this.pieces.size()-1);
        shot.layer=actor.shotLayer;
        if (actor.rotateShot) { shot.angle=angle; }
        shot.retainForce(angle,speed);
        this.shots++;
    }

    protected void moveToward(final String name,final double x,final double y,final double speed,
            final boolean persistent,final boolean selected,final double seconds) {
        for (final Actor piece : this.pieces) {
            if (!piece.matches(name) || (selected && piece!=this.selection.get(name))) { continue; }
            final double dx=x-piece.centerX();
            final double dy=y-piece.centerY();
            if (dx==0 && dy==0) { continue; }
            final double angle=Math.toDegrees(Math.atan2(dy,dx));
            if (persistent) { piece.retainForce(angle,speed); }
            else { piece.force(angle,speed,seconds); }
        }
    }


    protected void clearForces(final String name) {
        for (final Actor target : this.events.selected(name)) {
            target.persistentX=0;
            target.persistentY=0;
        }
    }
    protected final HashMap<String,Double> layerZoom=new HashMap<>();
    boolean hasProjectileBodies;
    protected double shakeFrequency;
    protected double shakeAmplitude;
    protected double shakeUntil;
    final GDSceneBallistics<Actor> ballistics=new GDSceneBallistics<>(this);

    boolean belongs(final String member,final String group) { return member.equals(group); }
    double terrainZ(final String name,final double x,final double y) { return Double.NEGATIVE_INFINITY; }
    public int impulses;
    protected Runnable withSelection(final Runnable callback) {
        final HashMap<String,Actor> pickedAtWait=new HashMap<>(this.selection);
        return () -> {
            final HashMap<String,Actor> previous=new HashMap<>(this.selection);
            this.selection.clear();
            this.selection.putAll(pickedAtWait);
            try { callback.run(); }
            finally {
                this.selection.clear();
                this.selection.putAll(previous);
            }
        };
    }
    protected void launchImpulse(final Actor piece,final double x,final double y,final double z) {
        this.impulse(piece,x,y,z,piece.centerX(),piece.centerY(),piece.centerZ());
    }

    protected void impulse(final Actor piece,final double x,final double y,final double z,
            final double px,final double py,final double pz) {
        if (!piece.pushable) { return; }
        final double mass=GDSceneBallistics.mass(piece);
        if (!(mass>0)) { return; }
        final double scale=piece.worldScale/mass;
        piece.vx+=x*scale;
        piece.vy+=y*scale;
        piece.falling-=z*scale;
        final double dx=px-piece.centerX();
        final double dy=py-piece.centerY();
        if (!piece.fixedRotation) {
            piece.angularSpeed+=Math.toDegrees(12*scale*(dx*y-dy*x)/(piece.width*piece.width+piece.height*piece.height));
        }
        this.impulses++;
    }

    protected double overlayDistance(final Actor actor) {
        return this.height/(2*Math.tan(Math.toRadians(actor.overlayFov/2))*this.overlayZoom(actor.layer));
    }

    protected void impulseToward(final Actor piece,final double magnitude,final double x,final double y,final double z) {
        final double dx=x-piece.centerX();
        final double dy=y-piece.centerY();
        final double dz=z-piece.centerZ();
        final double length=Math.sqrt(dx*dx+dy*dy+dz*dz);
        if (length>0) { this.launchImpulse(piece,magnitude*dx/length,magnitude*dy/length,magnitude*dz/length); }
    }

    protected void setZoomShake(final String layer,final double amplitude) {
        this.layerShake.put(layer,true);
        this.layerZoom.put(layer,amplitude);
        this.shakeFrequency=30;
    }
    protected double overlayZoom(final String layer) {
        if (this.elapsed>=this.shakeUntil || !this.layerShake.getOrDefault(layer,false)) { return 1; }
        return 1+0.01*this.layerZoom.getOrDefault(layer,0.0)*Math.sin(this.elapsed*this.shakeFrequency*2*Math.PI);
    }
    public int bursts;

    protected static final class Emitter {
        final String image;
        final double lifeMin;
        final double lifeMax;
        final double speedMin;
        final double speedMax;
        final double gravity;
        final double size;
        final int count;
        float[] startColor={1,1,1};
        float[] endColor={1,1,1};
        double duration;
        double stream;
        double emitted;
        double centerX;
        double centerY;
        double centerZ;
        Emitter(final String image,final double lifeMin,final double lifeMax,final double speedMin,final double speedMax,
                final double gravity,final double size,final int count) {
            this.image=image;
            this.lifeMin=lifeMin;
            this.lifeMax=lifeMax;
            this.speedMin=speedMin;
            this.speedMax=speedMax;
            this.gravity=gravity;
            this.size=size;
            this.count=count;
        }
    }

    protected static final class Particle {
        final Emitter emitter;
        final String name;
        double x;
        double y;
        double z;
        double vx;
        double vy;
        double vz;
        double life;
        double age;
        Particle(final Emitter emitter,final String name,final double x,final double y) {
            this.emitter=emitter;
            this.name=name;
            this.x=x;
            this.y=y;
            this.life=emitter.lifeMin+Math.random()*(emitter.lifeMax-emitter.lifeMin);
            final double angle=Math.random()*Math.PI*2;
            final double elevation=(Math.random()-0.5)*Math.PI;
            final double speed=emitter.speedMin+Math.random()*(emitter.speedMax-emitter.speedMin);
            this.vx=Math.cos(angle)*Math.cos(elevation)*speed;
            this.vy=Math.sin(angle)*Math.cos(elevation)*speed;
            this.vz=Math.sin(elevation)*speed;
        }
    }

    protected final HashMap<String,Emitter> emitters=new HashMap<>();
    protected final ArrayList<Particle> particles=new ArrayList<>();

    protected void emit(final String name,final double x,final double y) {
        final Emitter emitter=this.emitters.get(name);
        for (int i=0;i<emitter.count;i++) { this.particles.add(new Particle(emitter,name,x,y)); }
        emitter.centerX=x;
        emitter.centerY=y;
        emitter.stream=emitter.duration;
        emitter.emitted=0;
        this.bursts++;
    }

    protected void emitterHeight(final String name,final double z) {
        this.emitters.get(name).centerZ=z;
        for (final Particle particle : this.particles) {
            if (particle.age==0 && particle.name.equals(name)) { particle.z=z; }
        }
    }

    protected void advanceParticles(final double seconds) {
        for (final String name : this.emitters.keySet()) {
            final Emitter emitter=this.emitters.get(name);
            if (emitter.stream<=0 || emitter.duration<=1) { continue; }
            emitter.stream-=seconds;
            emitter.emitted+=seconds*emitter.count;
            while (emitter.emitted>=1) {
                final Particle particle=new Particle(emitter,name,emitter.centerX,emitter.centerY);
                particle.z=emitter.centerZ;
                this.particles.add(particle);
                emitter.emitted--;
            }
        }
        for (int i=this.particles.size()-1;i>=0;i--) {
            final Particle p=this.particles.get(i);
            p.age+=seconds;
            p.x+=p.vx*seconds;
            p.y+=p.vy*seconds;
            p.z+=p.vz*seconds-p.emitter.gravity*seconds*seconds/2;
            p.vz-=p.emitter.gravity*seconds;
            if (p.age>=p.life) { this.particles.remove(i); }
        }
    }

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
    public double axis(final boolean horizontal,final String name,final int controller) { return 0; }
    double stickAngle(final String name,final int controller) {
        return Math.toDegrees(Math.atan2(this.axis(false,name,controller),this.axis(true,name,controller)));
    }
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
