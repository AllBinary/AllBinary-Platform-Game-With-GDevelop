package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;

/** Native scene state that generated event blocks access on both backends. */
public class GDSceneEventState<Actor extends GDSceneBody> {
    protected String timerText(final double seconds) {
        final long ms=Math.max(0,Math.round(seconds*1000));
        final long h=ms/3600000;
        final long m=ms/60000%60;
        final long s=ms/1000%60;
        final long rest=ms%1000;
        return (h<10?"0":"")+h+":"+(m<10?"0":"")+m+":"+(s<10?"0":"")+s+"."+(rest<10?"00":rest<100?"0":"")+rest;
    }

    /** Track the primary pointer from press through release in the selected layer's units. */
    protected static final class Swipe {
        private boolean enabled;
        private boolean tracking;
        String layer="";
        private double originX;
        private double originY;
        double distanceX;
        double distanceY;
        boolean ended;
        String direction="";

        void enable(final boolean enabled) {
            this.enabled=enabled;
            this.tracking=false;
            this.ended=false;
            this.distanceX=0;
            this.distanceY=0;
            this.direction="";
        }

        void update(final boolean down,final boolean held,final boolean up,final double worldX,final double worldY,
                final double screenX,final double screenY) {
            if (!this.enabled) { return; }
            this.ended=false;
            final double x=this.layer.length()==0 ? worldX : screenX;
            final double y=this.layer.length()==0 ? worldY : screenY;
            if (down) {
                this.originX=x;
                this.originY=y;
                this.tracking=true;
            }
            if (!this.tracking) { return; }
            if (!held && !up) { this.tracking=false; return; }
            final double dx=x-this.originX;
            final double dy=y-this.originY;
            this.distanceX=Math.abs(dx);
            this.distanceY=Math.abs(dy);
            final double angle=Math.toDegrees(Math.atan2(dy,dx));
            if (dx==0 && dy==0) { this.direction=""; }
            else if (angle>=-45 && angle<45) { this.direction="Right"; }
            else if (angle>=45 && angle<135) { this.direction="Down"; }
            else if (angle>=-135 && angle< -45) { this.direction="Up"; }
            else { this.direction="Left"; }
            if (up) { this.tracking=false; this.ended=true; }
        }
    }

    protected final Swipe swipe=new Swipe();
    private final HashMap<String,Double> floatingRates=new HashMap<String,Double>();
    protected void floatBy(final String name,final double distance,final double seconds) {
        if (seconds>0) { this.floatingRates.put(name,distance/seconds); }
    }
    protected double floatingOffset(final String name,final double age) {
        return (this.floatingRates.containsKey(name) ? this.floatingRates.get(name) : -50.0)*age;
    }
    private final ArrayList<Actor> flock=new ArrayList<Actor>();

    protected boolean inView(final Actor actor,final double margin) {
        return Math.abs(actor.centerX()-this.cameraX)<=(this.width+actor.width)/2+margin
                && Math.abs(actor.centerY()-this.cameraY)<=(this.height+actor.height)/2+margin;
    }

    protected void advanceFlock(final double seconds) {
        this.flock.clear();
        for (final Actor body:this.pieces) {
            if (body.boidEnabled && body.flockSpeed>0) { this.flock.add(body); }
            else { body.steeringX=0; body.steeringY=0; }
        }
        // Accumulate the neighbor forces before changing any velocity or position.
        for (final Actor body:this.flock) {
            for (final Actor other:this.flock) {
                if (body==other) { continue; }
                final double x=other.x-body.x;
                final double y=other.y-body.y;
                final double d=Math.hypot(x,y);
                if (d<1e-8) { continue; }
                if (d<body.separation) {
                    body.steeringX-=x*body.separationWeight/d;
                    body.steeringY-=y*body.separationWeight/d;
                }
                if (d<body.alignment) {
                    body.steeringX+=other.vx*body.alignmentWeight/other.flockSpeed;
                    body.steeringY+=other.vy*body.alignmentWeight/other.flockSpeed;
                }
                if (d<body.cohesion) {
                    body.steeringX+=x*body.cohesionWeight/d;
                    body.steeringY+=y*body.cohesionWeight/d;
                }
            }
        }
        for (final Actor body:this.flock) {
            final double distance=Math.hypot(body.steeringX,body.steeringY);
            if (distance>1e-8) {
                final double dx=body.steeringX*body.flockSpeed/distance-body.vx;
                final double dy=body.steeringY*body.flockSpeed/distance-body.vy;
                final double ratio=Math.min(1,body.flockAcceleration*seconds/Math.max(1e-8,Math.hypot(dx,dy)));
                body.vx+=dx*ratio;
                body.vy+=dy*ratio;
            }
            body.x+=body.vx*seconds;
            body.y+=body.vy*seconds;
            if (body.boidRotates && Math.hypot(body.vx,body.vy)>1e-8) { body.angle=Math.toDegrees(Math.atan2(body.vy,body.vx)); }
            body.steeringX=0;
            body.steeringY=0;
        }
    }

    protected void clampCamera(final double left,final double top,final double right,final double bottom) {
        final double halfW=Math.min((right-left)/2,this.width/2.0);
        final double halfH=Math.min((bottom-top)/2,this.height/2.0);
        this.cameraX=Math.max(left+halfW,Math.min(right-halfW,this.cameraX));
        this.cameraY=Math.max(top+halfH,Math.min(bottom-halfH,this.cameraY));
    }
    protected double globalVolume=100;

    protected final double soundLevel(final double volume) {
        return Math.min(100,Math.max(0,volume))*this.globalVolume/10000;
    }

    /** Primitive GDevelop save values. The project and file lengths separate arbitrary key names. */
    private String storagePrefix="";
    private GDSceneStorage storage = new GDSceneStorage();

    final void bindStorage(final String project, final GDSceneStorage storage) {
        this.storagePrefix="GDScene3D/"+project.length()+"/"+project+"/";
        this.storage=storage;
    }

    private String storageKey(final String file, final String path) {
        return this.storagePrefix+file.length()+"/"+file+"/"+path;
    }

    protected final boolean groupExists(final String file, final String path) {
        final String record=this.storage.get(this.storageKey(file,path));
        return record!=null && record.length()!=0;
    }

    private void writeValue(final String file, final String path, final String record) {
        for (int slash=path.indexOf('/');slash>=0;slash=path.indexOf('/',slash+1)) {
            final String group=path.substring(0,slash);
            if (!this.groupExists(file,group)) { this.storage.put(this.storageKey(file,group),"g"); }
        }
        this.storage.put(this.storageKey(file,path),record);
    }

    protected final void saveNumber(final String file, final String path, final double value) {
        if (!Double.isInfinite(value) && !Double.isNaN(value)) { this.writeValue(file,path,"n"+value); }
    }

    protected final void saveText(final String file, final String path, final String value) {
        this.writeValue(file,path,"s"+value);
    }

    protected final void readNumber(final String file, final String path, final String destination) {
        final String record=this.storage.get(this.storageKey(file,path));
        if (record!=null && record.startsWith("n")) {
            try {
                final double value=Double.parseDouble(record.substring(1));
                if (!Double.isInfinite(value) && !Double.isNaN(value)) { this.numbers.put(destination,value); }
            } catch (final NumberFormatException invalid) {
                // Preserve the scene default when saved numeric data is malformed.
            }
        }
    }

    protected final void readText(final String file, final String path, final String destination) {
        final String record=this.storage.get(this.storageKey(file,path));
        if (record!=null && record.startsWith("s")) { this.strings.put(destination,record.substring(1)); }
    }

    /** Retain each panel's own variables and label across desktop, mobile and browser input. */
    static class WidgetBindings<Actor extends GDSceneBody> {
        private final GDSceneEventState<Actor> owner;

        WidgetBindings(final GDSceneEventState<Actor> owner) {
            this.owner=owner;
        }

        final HashSet<String> cursorAreas=new HashSet<String>();

        void cursorArea(final String name, final double x, final double y, final double width, final double height,
                final String layer) {
            this.owner.overlayProxy(name,x,y,width,height);
            this.owner.last().layer=layer;
            this.owner.last().visible=true;
            this.cursorAreas.add(name);
        }
        private final HashMap<Actor,String> panelLabels=new HashMap<Actor,String>();

        void bindPanel(final Actor panel, final String label) {
            this.panelLabels.put(panel,label);
        }

        String panelLabel(final Actor panel) {
            return this.panelLabels.get(panel);
        }

        boolean pickPanel(final String name, final double x, final double y) {
            boolean bound=false;
            for (final Actor panel : this.owner.pieces) {
                if (!panel.name.equals(name) || !this.panelLabels.containsKey(panel)) { continue; }
                bound=true;
                if (!this.owner.hiddenLayers.contains(panel.layer) && x>=panel.x && x<panel.x+panel.width && y>=panel.y && y<panel.y+panel.height) {
                    this.owner.selection.put(name,panel);
                    return true;
                }
            }
            return !bound;
        }
    }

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
        final HashMap<String,LinkedHashMap<String,Frame> > sprites=new HashMap<String,LinkedHashMap<String,Frame> >();
        final HashSet<String> labelNames = new HashSet<String>();
        final ArrayList<Instance> instances=new ArrayList<Instance>();

        void sprite(final String name,final String animation,final String image,final double ox,final double oy) {
            if (!this.sprites.containsKey(name)) {
                this.sprites.put(name,new LinkedHashMap<String,Frame>());
            }
            this.sprites.get(name).put(animation,new Frame(image,ox,oy));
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
            for (int index = this.instances.size() - 1; index >= 0; index--) {
                if (this.instances.get(index).name.equals(name)) {
                    this.instances.remove(index);
                }
            }
            return true;
        }
    }

    protected static final class Button {
        String pressedImage="";
        final String name;
        final String animation;
        final String image;
        float opacity=1;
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
        final HashMap<String,String> frames=new HashMap<String,String>();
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
            if (this.animation.length()==0) { this.animation=animation; }
            this.frames.put(animation,image);
        }
        double centerX() { return this.x+this.width/2; }
        double centerY() { return this.y+this.height/2; }
        void snap(final double w,final double h,final double dx,final double dy) {
            this.x=w*Math.round((this.x-dx)/w)+dx;
            this.y=h*Math.round((this.y-dy)/h)+dy;
        }
    }
    protected final ArrayList<Button> buttons = new ArrayList<Button>();
    protected final HashMap<String, Marker> markers = new HashMap<String, Marker>();

    public final ArrayList<Actor> pieces=new ArrayList<Actor>();
    public final HashMap<String,Double> numbers=new HashMap<String,Double>();
    protected final HashMap<String,Actor> selection=new HashMap<String,Actor>();
    protected final HashSet<String> hiddenLayers=new HashSet<String>();
    protected final GDSceneDynamics<Actor> events=new GDSceneDynamics<Actor>(this);
    protected double cameraX;
    protected double cameraY;
    protected double cameraZ;
    protected double yaw;
    protected double pitch;
    protected double elapsed;
    protected final HashMap<String,Boolean> layerShake=new HashMap<String,Boolean>();
    protected double shakeX;
    protected double shakeY;
    protected final HashMap<String,double[]> overlayShakes=new HashMap<String,double[]>();

    protected void shakeOverlay(final String name,final double seconds,final double x,final double y) {
        this.overlayShakes.put(name,new double[]{this.elapsed+seconds,x,y});
    }
    protected double shakeOffset(final String name,final int axis) {
        if (!this.overlayShakes.containsKey(name)) { return 0; }
        final double[] values=this.overlayShakes.get(name);
        if (this.elapsed>=values[0]) { return 0; }
        return values[axis]*Math.sin((axis==1 ? 110 : 130)*this.elapsed);
    }
    protected final HashMap<String,String> strings=new HashMap<String,String>();
    protected final HashSet<String> faceAssets=new HashSet<String>();

    protected boolean pickedControl(final String name,final String clicked) {
        for (final Actor piece : this.pieces) {
            if (name.equals(piece.name) && (piece.text("$prefix")+"Button").equals(clicked)) {
                this.selection.put(name,piece);
                return true;
            }
        }
        return false;
    }

    protected String indexedKey(final String prefix,final String index,final double value) {
        if (this.strings.containsKey(index)) { return prefix+"."+this.strings.get(index); }
        return prefix+"["+(int)value+"]";
    }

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
    final GDSceneBombs<Actor> bombs=new GDSceneBombs<Actor>(this);

    void overlayProxy(final String name,final double x,final double y,final double width,final double height) {}
    ArrayList<Actor> matching(final String name) { return this.events.selected(name); }
    protected void add(final Actor actor) { this.pieces.add(actor); }
    protected Actor last() { return this.pieces.get(this.pieces.size()-1); }
    protected boolean overlapPair(final Actor a,final Actor b) {
        if (a==b) { return false; }
        final double x=b.centerX()-a.centerX();
        final double y=b.centerY()-a.centerY();
        if (a.angle%180==0 && b.angle%180==0) {
            return Math.abs(x)<(a.width+b.width)/2 && Math.abs(y)<(a.height+b.height)/2;
        }
        // CollisionNP compares the two projected rectangles using both objects' local axes.
        final double delta=Math.toRadians(b.angle-a.angle);
        final double c=Math.abs(Math.cos(delta));
        final double s=Math.abs(Math.sin(delta));
        return GDSceneEventState.axisOverlap(a,b,x,y,c,s) && GDSceneEventState.axisOverlap(b,a,x,y,c,s);
    }

    private static boolean axisOverlap(final GDSceneBody a,final GDSceneBody b,final double x,final double y,
            final double c,final double s) {
        final double angle=Math.toRadians(a.angle);
        final double localX=x*Math.cos(angle)+y*Math.sin(angle);
        final double localY=y*Math.cos(angle)-x*Math.sin(angle);
        return 2*Math.abs(localX)<a.width+c*b.width+s*b.height-1e-8
                && 2*Math.abs(localY)<a.height+s*b.width+c*b.height-1e-8;
    }
    protected void removeBody(final Actor actor) { this.pieces.remove(actor); }
    void createObject(final String name,final double x,final double y) {}

    protected double directionTo(final Actor source,final double x,final double y) {
        return Math.toDegrees(Math.atan2(y-source.centerY(),x-source.centerX()));
    }

    protected final HashSet<String> fired=new HashSet<String>();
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
    protected final HashMap<String,Double> layerZoom=new HashMap<String,Double>();
    boolean hasProjectileBodies;
    protected double shakeFrequency;
    protected double shakeAmplitude;
    protected double shakeUntil;
    final GDSceneBallistics<Actor> ballistics=new GDSceneBallistics<Actor>(this);

    boolean belongs(final String member,final String group) { return member.equals(group); }
    double terrainZ(final String name,final double x,final double y) { return Double.NEGATIVE_INFINITY; }
    public int impulses;
    protected Runnable withSelection(final Runnable callback) {
        return new GDSceneSelectionRestore<Actor>(this.selection,callback);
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
        if (this.elapsed>=this.shakeUntil || !Boolean.TRUE.equals(this.layerShake.get(layer))) { return 1; }
        return 1+0.01*(this.layerZoom.containsKey(layer) ? this.layerZoom.get(layer) : 0.0)*Math.sin(this.elapsed*this.shakeFrequency*2*Math.PI);
    }
    public int bursts;

    protected static final class Emitter {
        final String image;
        final double lifeMin;
        final double lifeMax;
        double speedMin;
        double speedMax;
        double flow;
        double angle;
        double rotationX;
        double rotationY;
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
            this.rotate(true,emitter.rotationX);
            this.rotate(false,emitter.rotationY);
        }
        void rotate(final boolean aroundX,final double degrees) {
            if (degrees==0) { return; }
            final double angle=Math.toRadians(degrees);
            final double a=aroundX ? this.vy : this.vx;
            final double b=this.vz;
            final double horizontal=a*Math.cos(angle)-b*Math.sin(angle);
            this.vz=a*Math.sin(angle)+b*Math.cos(angle);
            if (aroundX) { this.vy=horizontal; } else { this.vx=horizontal; }
        }
    }

    protected final HashMap<String,Emitter> emitters=new HashMap<String,Emitter>();
    protected final ArrayList<Particle> particles=new ArrayList<Particle>();

    protected void emit(final String name,final double x,final double y) {
        final Emitter emitter=this.emitters.get(name);
        for (int i=0;i<emitter.count;i++) { this.particles.add(new Particle(emitter,name,x,y)); }
        emitter.centerX=x;
        emitter.centerY=y;
        emitter.stream=emitter.duration;
        emitter.emitted=0;
        this.bursts++;
    }

    protected void orientEmitter(final String name, final boolean aroundX, final double degrees) {
        final Emitter emitter=this.emitters.get(name);
        final double old=aroundX ? emitter.rotationX : emitter.rotationY;
        if (aroundX) { emitter.rotationX=degrees; } else { emitter.rotationY=degrees; }
        for (final Particle particle:this.particles) {
            if (particle.age==0 && particle.emitter==emitter) { particle.rotate(aroundX,degrees-old); }
        }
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
            if (emitter.flow<=0 && (emitter.stream<=0 || emitter.duration<=1)) { continue; }
            emitter.stream=Math.max(0,emitter.stream-seconds);
            emitter.emitted+=seconds*(emitter.flow>0 ? emitter.flow : emitter.count);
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
    private final ArrayList<Actor> blockedModels=new ArrayList<Actor>();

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
    protected boolean adaptResolution;
    protected String resizeMode="";
    private int authoredWidth;
    private int authoredHeight;
    protected final ArrayList<Runnable> anchors=new ArrayList<Runnable>();

    protected double anchoredY(final double top, final double height, final int mode) {
        final double delta=this.height-this.authoredHeight;
        if (mode==2) { return top+delta; }
        if (mode==3) { return (top+height)*this.height/this.authoredHeight-height; }
        if (mode==4) { return top+delta/2; }
        return top;
    }

    final void adaptViewport(final int width, final int height) {
        if (!this.adaptResolution || width<=0 || height<=0) { return; }
        final int previousWidth=this.width;
        final int previousHeight=this.height;
        if (this.authoredWidth==0) {
            this.authoredWidth=this.width;
            this.authoredHeight=this.height;
        }
        if ("adaptWidth".equals(this.resizeMode)) {
            this.height=this.authoredHeight;
            this.width=Math.max(1,(int)Math.round((double)this.height*width/height));
        } else if ("adaptHeight".equals(this.resizeMode)) {
            this.width=this.authoredWidth;
            this.height=Math.max(1,(int)Math.round((double)this.width*height/width));
        }
        if (this.width!=previousWidth || this.height!=previousHeight) {
            for (final Runnable anchor:this.anchors) { anchor.run(); }
        }
    }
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
    protected void around(final String name,final Actor target,final double distance,final double degrees) {
        final double angle=Math.toRadians(degrees);
        final double x=target.centerX()+distance*Math.cos(angle);
        final double y=target.centerY()+distance*Math.sin(angle);
        if (this.emitters.containsKey(name)) {
            this.emitters.get(name).centerX=x;
            this.emitters.get(name).centerY=y;
            return;
        }
        for (final Actor actor : this.matching(name)) {
            if (this.selection.containsKey(name) && this.selection.get(name)!=actor) { continue; }
            actor.x+=x-actor.centerX();
            actor.y+=y-actor.centerY();
        }
    }
    private final HashMap<String,Double> repeats=new HashMap<String,Double>();

    protected boolean repeatEvery(final String key,final double interval) {
        final double last=this.repeats.containsKey(key) ? this.repeats.get(key) : 0.0;
        if (this.elapsed<last || this.elapsed-last>=interval) {
            this.repeats.put(key,this.elapsed);
            return true;
        }
        return false;
    }

    protected boolean collisionPoint(final String name, final double x, final double y) {
        for (final Actor piece : this.pieces) {
            if (!piece.matches(name)) { continue; }
            final double angle=Math.toRadians(piece.angle);
            final double dx=x-piece.centerX();
            final double dy=y-piece.centerY();
            if (Math.abs(dx*Math.cos(angle)+dy*Math.sin(angle))<=piece.width/2
                    && Math.abs(dy*Math.cos(angle)-dx*Math.sin(angle))<=piece.height/2) {
                this.selection.put(name,piece);
                return true;
            }
        }
        return false;
    }
    protected double variable(final String name) { return this.numbers.containsKey(name) ? this.numbers.get(name) : 0.0; }
    protected double lerp(final double from,final double to,final double amount) { return from+(to-from)*amount; }
    protected void orbit(final double x,final double y,final double distance,final double rotation,final double elevation) {
        this.yaw=Math.toRadians(rotation-90);
        this.pitch=Math.toRadians(elevation);
        final double range=distance*Math.cos(this.pitch);
        this.cameraX=x-range*Math.cos(this.yaw);
        this.cameraY=y-range*Math.sin(this.yaw);
        this.cameraZ=distance*Math.sin(this.pitch);
    }

    protected void orbit(final double x, final double y, final double z, final double distance, final double rotation, final double elevation) {
        this.orbit(x,y,distance,rotation,elevation);
        this.cameraZ+=z;
    }

    protected boolean occupied(final String name,final double x,final double y) {
        for (final Actor piece : this.pieces) {
            if (piece.matches(name) && piece.x==x && piece.y==y) { return true; }
        }
        return false;
    }

    public double viewPitch() { return 90-Math.toDegrees(this.pitch); }
}
