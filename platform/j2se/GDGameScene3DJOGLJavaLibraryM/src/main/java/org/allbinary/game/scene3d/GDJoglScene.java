package org.allbinary.game.scene3d;

import com.jogamp.opengl.DefaultGLCapabilitiesChooser;
import com.jogamp.opengl.GL;
import com.jogamp.opengl.GL2;
import com.jogamp.opengl.GLAutoDrawable;
import com.jogamp.opengl.GLCapabilities;
import com.jogamp.opengl.GLEventListener;
import com.jogamp.opengl.GLProfile;
import com.jogamp.opengl.glu.GLU;
import com.jogamp.opengl.swt.GLCanvas;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.concurrent.ThreadLocalRandom;
import java.util.concurrent.locks.LockSupport;
import javax.imageio.ImageIO;
import javax.sound.sampled.AudioInputStream;
import javax.sound.sampled.AudioSystem;
import javax.sound.sampled.Clip;
import javax.sound.sampled.FloatControl;
import javax.sound.sampled.LineEvent;
import org.eclipse.swt.SWT;
import org.eclipse.swt.graphics.Point;
import org.eclipse.swt.widgets.Touch;
import org.eclipse.swt.layout.FillLayout;
import org.eclipse.swt.widgets.Display;
import org.eclipse.swt.widgets.Event;
import org.eclipse.swt.widgets.Shell;

/** J2SE renderer and input services for generated native Scene3D layouts. */
public class GDJoglScene implements GLEventListener {
    public static final class Piece {
        public final ArrayList<GDSceneTurret> turrets=new ArrayList<>();
        boolean capsule;
        boolean sphere;
        boolean kinematic;
        boolean meshCollider;
        double restitution;
        final double[] spin=new double[3];
        boolean bullet;
        double bodyGravity;
        public final String name;
        public final String asset;
        public final boolean model;
        public final boolean draggable;
        final String[] groups;
        public final HashMap<String,Double> variables = new HashMap<>();
        public double x;
        public double y;
        public double z;
        double width;
        double height;
        double depth;
        public boolean selectedUnit;
        public boolean pendingUnit;
        double traversalCost=1;
        void resize(final double width,final double height) {
            this.width=Math.max(0,width);
            this.height=Math.max(0,height);
        }
        public double angle;
        public double rotationX;
        public double rotationY;
        public double distance;
        double tileScale=1;
        float[] tint={1,1,1};
        boolean casts;
        double modelRotationX;
        boolean eyeSource;
        boolean centeredZ;
        boolean centerAtOrigin;
        public double centerZ() { return this.centeredZ || this.centerAtOrigin ? this.z : this.z+this.depth/2; }
        boolean solid;
        boolean transparent;
        boolean front=true;
        boolean hasFace=true;
        boolean collider;
        boolean pushable;
        double falling;
        double worldScale=100;
        double density=1;
        double massOverride;
        double drag;
        double angularSpeed;
        double overlayFov;
        double overlayAmbient=1;
        String layer="";
        final HashMap<String,Double> clocks=new HashMap<>();
        int lampOffset;
        double brightness;
        int layers=1;
        int masks=1;
        boolean visible=true;
        double modelRotationZ;
        public boolean enabled=true;
        public boolean physicsActive=true;
        final ArrayList<GDSceneCar3D> carControllers=new ArrayList<>();
        double[] cameraConfig=new double[0];
        public boolean keyboardMapped=true;
        public boolean joystickMapped=true;
        final HashSet<String> simulated=new HashSet<>();
        boolean followX=true;
        boolean followY=true;
        boolean wantsJump;
        boolean wantsRight;
        boolean platform;
        boolean jumpThrough;
        boolean grounded;
        boolean jumpHeld;
        double gravity;
        double jumpSpeed;
        double sustain;
        double jumpRemaining;
        double fallLimit;
        double shakeUntil;
        String leftTexture="";
        String rightTexture="";
        String topTexture="";
        private double angleFrom;
        private double angleTo;
        private double angleStart;
        private double angleDuration;

        void turn(final double target,final double duration,final double now) {
            this.angleFrom=this.angle;
            this.angleTo=target;
            this.angleStart=now;
            this.angleDuration=duration;
            if (duration<=0) { this.angle=target; }
        }
        boolean topRepeat;
        double originX;
        double originY;
        final double startAngle;
        final HashMap<String,String> strings=new HashMap<>();
        final HashMap<String,String> initialStrings=new HashMap<>();
        boolean barrier;
        double trunk;
        boolean navSurface;
        boolean navObstacleOnly;
        boolean fixedRotation;
        public String text(final String key) {
            if (this.variables.containsKey(key)) {
                final double value=this.variables.get(key);
                return value==Math.rint(value) ? Long.toString((long)value) : Double.toString(value);
            }
            return this.strings.getOrDefault(key,this.initialStrings.getOrDefault(key,""));
        }
        final HashMap<String,double[]> points=new HashMap<>();
        double point(final String key,final boolean horizontal) {
            final double[] point=this.points.get(key);
            if (point==null) { throw new IllegalArgumentException("Missing object point "+key); }
            final double angle=Math.toRadians(this.angle);
            final double dx=point[0]-this.width/2;
            final double dy=point[1]-this.height/2;
            return horizontal ? GDJoglScene.centerX(this)+Math.cos(angle)*dx-Math.sin(angle)*dy
                    : GDJoglScene.centerY(this)+Math.sin(angle)*dx+Math.cos(angle)*dy;
        }
        final double startX;
        final double startY;
        final double startZValue;
        double maximum;
        double acceleration;
        double deceleration;
        double smooth;
        double offsetX;
        double offsetY;
        double vx;
        double vy;
        boolean diagonals;
        String mapper="";

        double persistentX;
        double persistentY;
        double outsideBorder=-1;
        double nextShot;
        double shotCooldown;
        boolean rotateShot;
        String shotLayer="";
        void retainForce(final double angle,final double speed) {
            this.persistentX+=Math.cos(Math.toRadians(angle))*speed;
            this.persistentY+=Math.sin(Math.toRadians(angle))*speed;
        }

        void force(final double degrees,final double speed,final double seconds) {
            this.move(this.x+Math.cos(Math.toRadians(degrees))*speed*seconds,this.y+Math.sin(Math.toRadians(degrees))*speed*seconds);
        }
        final boolean repeat;
        String tween = "";
        long began;
        double startZ;
        double targetZ;
        double duration;
        String easing = "";

        Piece(final String name, final String asset, final String[] groups, final boolean model, final boolean draggable,
                final boolean repeat, final double x, final double y, final double z, final double width, final double height,
                final double depth, final double angle, final double rotationY) {
            this.name=name;
            this.asset=asset;
            this.groups=groups;
            this.model=model;
            this.draggable=draggable;
            this.startAngle=angle;
            this.startX=x;
            this.startY=y;
            this.startZValue=z;
            this.repeat=repeat;
            this.x=x;
            this.y=y;
            this.z=z;
            this.width=width;
            this.height=height;
            this.depth=depth;
            this.angle=angle;
            this.rotationY=rotationY;
        }

        public boolean matches(final String type) {
            if (this.name.equals(type)) { return true; }
            for (final String group : this.groups) {
                if (group.equals(type)) { return true; }
            }
            return false;
        }

        public void move(final double x, final double y) {
            this.x=x;
            this.y=y;
        }

        public void snap(final double width, final double height, final double offsetX, final double offsetY) {
            this.move(width*Math.round((this.x-offsetX)/width)+offsetX, height*Math.round((this.y-offsetY)/height)+offsetY);
        }

        private String scaleKey="";
        private double scale=1;
        private double scaleTime;
        private double scaleDuration;
        private double initialScale;
        private double targetScale;
        private boolean keepCenter;
        public double currentScale() { return this.scale; }
        void scaleTo(final double value,final boolean center) {
            if (value<=0) { throw new IllegalArgumentException("Invalid scale "+value); }
            final double previous=this.centerZ();
            final double ratio=value/this.scale;
            this.width*=ratio;
            this.height*=ratio;
            this.depth*=ratio;
            if (center) { this.z+=previous-this.centerZ(); }
            this.scale=value;
        }
        void animateScale(final String key,final double target,final double duration,final boolean center) {
            this.scaleKey=key;
            this.scaleTime=0;
            this.scaleDuration=duration;
            this.initialScale=this.scale;
            this.targetScale=target;
            this.keepCenter=center;
            if (duration<=0) { this.scaleTo(target,center); }
        }
        void advanceScale(final double seconds) {
            if (this.scaleKey.isEmpty() || this.scaleTime>=this.scaleDuration) { return; }
            this.scaleTime=Math.min(this.scaleDuration,this.scaleTime+seconds);
            final double t=this.scaleTime/this.scaleDuration;
            final double weight=t==1 ? 1 : 1-Math.cos(t*Math.PI/2);
            this.scaleTo(this.initialScale+weight*(this.targetScale-this.initialScale),this.keepCenter);
        }
        boolean scaleFinished(final String key) { return this.scaleKey.equals(key) && this.scaleTime>=this.scaleDuration; }
        private String valueKey="";
        private String property="";
        private double valueDuration;
        private double valueTime;
        private double startValue;
        private double targetValue;
        void animateValue(final String key,final String property,final double target,final double duration) {
            this.valueKey=key;
            this.property=property;
            this.startValue=this.variables.getOrDefault(property,0.0);
            this.targetValue=target;
            this.valueDuration=duration;
            this.valueTime=0;
            if (duration<=0) { this.variables.put(property,target); }
        }
        void advanceValue(final double dt) {
            if (this.valueKey.isEmpty() || this.valueTime>=this.valueDuration) { return; }
            this.valueTime=Math.min(this.valueDuration,this.valueTime+dt);
            this.variables.put(this.property,this.startValue+(this.targetValue-this.startValue)*(this.valueTime/this.valueDuration));
        }
        void stopValue(final String key,final boolean finish) {
            if (!this.valueKey.equals(key)) { return; }
            if (finish) { this.variables.put(this.property,this.targetValue); }
            this.valueKey="";
        }
        boolean finished(final String key) {
            return this.scaleFinished(key) || (this.valueKey.equals(key) && this.valueTime>=this.valueDuration);
        }
        boolean hasTween(final String key) { return this.valueKey.equals(key) || this.scaleKey.equals(key) || this.tween.equals(key); }
        public void removeTween(final String key) {
            this.stopValue(key,false);
            if (key.equals(this.scaleKey)) { this.scaleKey=""; }
            if (this.tween.equals(key)) { this.tween=""; }
        }

        public void tweenZ(final String key, final double target, final String ease, final double seconds) {
            this.began=System.nanoTime();
            this.startZ=this.z;
            this.targetZ=target;
            this.tween=key;
            this.easing=ease;
            this.duration=seconds;
        }
    }

    public final ArrayList<Piece> pieces = new ArrayList<>();
    final HashMap<String,GDGlbMesh> meshes = new HashMap<>();
    protected final GDSceneVegetation vegetation=new GDSceneVegetation(this);
    public int grassCount;
    protected final ArrayList<GDSceneWater> water=new ArrayList<>();
    public int scatterCount;
    private final HashMap<String,Integer> textures = new HashMap<>();
    private final HashMap<String,BufferedImage> images = new HashMap<>();
    private final GLU glu = new GLU();
    protected double fov=45;
    protected double near=1;
    protected double far=10000;
    protected float[] background={0.10f,0.15f,0.20f};
    protected double ambient=0.8;
    protected double direct=0.2;
    protected boolean litBoxes;
    protected final GDLighting3D lighting=new GDLighting3D();
    protected final HashMap<String,String> effects=new HashMap<>();
    private final ArrayList<Piece> lamps=new ArrayList<>();
    private final ArrayList<Pending> scheduled=new ArrayList<>();
    private boolean linearFog=true;
    private boolean exponentialFog=true;
    private double hemisphere;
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
        final HashMap<String,Piece> pickedAtWait=new HashMap<>(this.selection);
        this.scheduled.add(new Pending(this.elapsed+Math.max(0,seconds),() -> {
            final HashMap<String,Piece> previous=new HashMap<>(this.selection);
            this.selection.clear();
            this.selection.putAll(pickedAtWait);
            try { callback.run(); }
            finally {
                this.selection.clear();
                this.selection.putAll(previous);
            }
        }));
    }

    private void resumeDue() {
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

    protected void restartClock(final String name,final String clock) {
        this.first(name).clocks.put(clock,this.elapsed);
    }
    protected double clock(final String name,final String clock) {
        final Piece piece=this.first(name);
        piece.clocks.putIfAbsent(clock,this.elapsed);
        return this.elapsed-piece.clocks.get(clock);
    }
    protected void registerLamp(final String name) {
        this.litBoxes=true;
        final Piece light=new Piece(name,"",new String[0],false,false,false,0,0,0,0,0,0,0,0);
        this.lighting.connect(light);
        this.lamps.add(light);
    }
    protected void intensity(final String name,final double amount) {
        if (this.selection.containsKey(name)) { this.selection.get(name).brightness=amount; }
        else {
            for (final Piece lamp : this.lamps) {
                if (lamp.matches(name)) { lamp.brightness=amount; }
            }
        }
        this.lightChanges++;
    }
    protected boolean clickFlipped;
    private final HashMap<String,Double> intensities=new HashMap<>();
    private final HashMap<String,double[]> filters=new HashMap<>();
    private final HashSet<String> activeFilters=new HashSet<>();
    private ByteBuffer noise=ByteBuffer.allocateDirect(0);

    protected void registerIllumination(final String name,final String type,final double intensity) {
        this.effects.put(name,type);
        this.intensities.put(name,intensity);
    }
    protected void registerFilter(final String name,final String type,final double noise,final double size,final double glow,final boolean enabled) {
        this.effects.put(name,type);
        this.filters.put(name,new double[]{noise,size,glow});
        this.effect(name,enabled);
    }
    public boolean filterActive(final String name) { return this.activeFilters.contains(name); }
    public String labelText(final String name) { return this.labels.get(name).text; }
    protected String textValue(final String name) {
        if (this.strings.containsKey(name)) { return this.strings.get(name); }
        return this.displayNumber(this.variable(name));
    }
    protected double modulo(final double x,final double y) { return x-y*Math.floor(x/y); }
    protected boolean overlapPair(final Piece a,final Piece b) {
        return a!=b && Math.abs(GDJoglScene.centerX(a)-GDJoglScene.centerX(b))<(a.width+b.width)/2
                && Math.abs(GDJoglScene.centerY(a)-GDJoglScene.centerY(b))<(a.height+b.height)/2;
    }

    protected void effect(final String name,final boolean enabled) {
        final String type=this.effects.getOrDefault(name,"");
        if (this.filters.containsKey(name)) {
            if (enabled) { this.activeFilters.add(name); }
            else { this.activeFilters.remove(name); }
        }
        else if ("Scene3D::DirectionalLight".equals(type)) { this.direct=enabled ? this.intensities.get(name) : 0; }
        else if ("Scene3D::LinearFog".equals(type)) { this.linearFog=enabled; }
        else if ("Scene3D::ExponentialFog".equals(type)) { this.exponentialFog=enabled; }
        else if ("Scene3D::HemisphereLight".equals(type)) {
            if (!enabled && this.ambient>0) { this.hemisphere=this.ambient; }
            this.ambient=enabled ? this.intensities.getOrDefault(name,this.hemisphere) : 0;
        } else { System.out.println("Layer effect not found: "+name); }
    }
    protected void baseLayer(final String name) {
        for (final Piece piece : this.pieces) {
            if (piece.matches(name)) { piece.layer=""; piece.overlayFov=0; }
        }
    }
    public boolean isShown(final String name) {
        if (this.markers.containsKey(name)) { return this.marker(name).visible; }
        for (final Button button : this.buttons) { if (name.equals(button.name)) { return button.visible; } }
        if (this.labels.containsKey(name)) { return !this.hiddenLabels.contains(name); }
        return this.first(name).visible;
    }
    final GDSceneTweenManager tweens=new GDSceneTweenManager(this);
    final HashMap<String,GDScenePrompt> prompts=new HashMap<>();
    int viewportWidth() { return this.screenWidth; }
    int viewportHeight() { return this.screenHeight; }
    public String stringValue(final String name) { return this.strings.getOrDefault(name,""); }
    protected int width=1280;
    protected int height=720;
    protected String title="";
    protected double cameraX;
    protected double cameraY;
    protected double cameraZ;
    protected double yaw;
    protected double pitch;
    private int screenWidth=1;
    private int screenHeight=1;
    private int selected=-1;
    private double grabX;
    private double grabY;
    public int frames;
    public int drags;
    public int drops;

    protected final GDSceneDynamics events=new GDSceneDynamics(this);
    private boolean cameraConfigured;
    protected double cameraRoll;
    protected double backgroundY;
    protected double backgroundZoom=1;
    protected double fogDensity;
    protected boolean firstFrame=true;
    public double viewPitch() { return 90-Math.toDegrees(this.pitch); }
    public double viewAngle() { return Math.toDegrees(this.yaw)+90; }

    protected double clockScale=1;
    protected final ArrayList<GDSceneTerrain> terrains=new ArrayList<>();
    protected final HashMap<String,String> strings=new HashMap<>();
    protected boolean justPressed;
    public final GDSceneHeightFields fields=new GDSceneHeightFields();
    protected final HashMap<String,String> unresolved=new HashMap<>();
    protected boolean atCoordinate(final String name,final boolean horizontal,final double coordinate) {
        if (this.fields.has(name)) { return this.fields.pick(name,horizontal,coordinate); }
        return (horizontal ? this.first(name).x : this.first(name).y)==coordinate;
    }
    public double terrainZ(final double x,final double y) {
        double z=this.fields.ground(x,y);
        for (final GDSceneTerrain terrain : this.terrains) { z=Math.max(z,terrain.ground(x,y)); }
        return z;
    }
    protected boolean stickStarted(final String name,final String side) {
        if (!this.justPressed || this.hitButton()!=-1) { return false; }
        return "Left".equals(side) ? this.pointerX<this.screenWidth/2 : this.pointerX>=this.screenWidth/2;
    }
    protected void teleport(final String name) {
        final Stick stick=this.stick(name);
        stick.x=this.pointerX*this.width/(double)this.screenWidth;
        stick.y=this.pointerY*this.height/(double)this.screenHeight;
        stick.held=true;
        stick.visible=true;
        stick.followPointer=true;
        stick.enabled=true;
    }
    protected void activateControl(final String name,final boolean value) {
        for (final Stick item : this.sticks) {
            if (name.equals(item.name)) { item.enabled=value; }
        }
        for (final Button button : this.buttons) {
            if (name.equals(button.name)) { button.interactive=value; }
        }
    }
    public boolean enabledControl(final String name) {
        for (final Stick stick : this.sticks) {
            if (name.equals(stick.name)) { return stick.visible && stick.enabled && this.visibleLayer(stick.layer); }
        }
        for (final Button button : this.buttons) {
            if (name.equals(button.name)) { return button.visible && button.interactive && this.visibleLayer(button.layer); }
        }
        return false;
    }
    double axis(final boolean horizontal) {
        return this.axis(horizontal,"Primary");
    }
    double axis(final boolean horizontal,final String id) {
        for (final Stick stick : this.sticks) {
            if (stick.held && stick.enabled && this.visibleLayer(stick.layer) && id.equals(stick.identifier)) {
                return horizontal ? stick.dx : stick.dy;
            }
        }
        return 0;
    }
    boolean jumpingButton() {
        return this.pressedButton>=0 && this.buttons.get(this.pressedButton).jumpControl;
    }

    protected double distance3D(final String a,final String b) {
        return Math.hypot(this.separation(a,b),this.first(a).centerZ()-this.first(b).centerZ());
    }
    protected String substring(final String text,final double offset,final double length) {
        final int begin=Math.max(0,Math.min(text.length(),(int)offset));
        final int count=Math.max(0,Math.min(text.length()-begin,(int)length));
        return text.substring(begin,begin+count);
    }
    public double vehicleSpeed;
    public double steerAngle;
    public int paths;
    public int forces;
    final HashMap<String,Piece> bounds=new HashMap<>();
    final HashMap<String,GDSceneTerrain> grounds=new HashMap<>();
    boolean hasProjectileBodies;
    protected double terrainZ(final String name,final double x,final double y) {
        return this.grounds.get(name).ground(x,y);
    }
    public double terrainWeight(final String name,final double x,final double y,final int layer) {
        return this.grounds.get(name).weight(x,y,layer);
    }
    protected void editTerrain(final String name,final boolean flatten,final double ax,final double ay,
            final double bx,final double by,final double radius,final double value) {
        this.grounds.get(name).edit(flatten,ax,ay,bx,by,radius,value);
    }
    protected double dimension(final String name,final boolean horizontal) {
        if (this.markers.containsKey(name)) { return horizontal ? this.marker(name).width : this.marker(name).height; }
        final Piece item=this.first(name);
        return horizontal ? item.width : item.height;
    }
    protected void placeOnGround(final String terrain,final String name) {
        final GDSceneTerrain ground=this.grounds.get(terrain);
        for (final Piece actor : this.pieces) {
            if (!actor.matches(name) || (this.selection.containsKey(name) && actor!=this.selection.get(name))) { continue; }
            final double z=ground.ground(GDJoglScene.centerX(actor),GDJoglScene.centerY(actor));
            if (Double.isFinite(z)) { actor.z=actor.centeredZ ? z+actor.depth/2 : z; }
        }
    }
    private final HashMap<Piece,GDSceneGridPath> navigation=new HashMap<>();
    private final HashSet<Piece> lastContacts=new HashSet<>();
    private final HashSet<Piece> newContacts=new HashSet<>();
    final GDScenePlatformMotion platformMotion=new GDScenePlatformMotion(this);
    GDSceneCharacter3D controller(final Piece p) {
        for (final GDSceneCharacter3D movement : this.controllers) {
            if (movement.actor==p) { return movement; }
        }
        throw new IllegalArgumentException("No 3D character controller for "+p.name);
    }
    protected final ArrayList<GDSceneCharacter3D> controllers=new ArrayList<>();

    protected void registerBounds(final String name,final double x,final double y,final double width,final double height) {
        this.grounds.put(name,this.terrains.get(this.terrains.size()-1));
        this.bounds.put(name,new Piece(name,"",new String[0],false,false,false,x,y,0,width,height,0,0,0));
    }
    protected boolean pickRandom(final String name) {
        if (this.selection.containsKey(name)) { return true; }
        final ArrayList<Piece> candidates=this.events.selected(name);
        if (candidates.isEmpty()) { return false; }
        this.selection.put(name,candidates.get((int)(Math.random()*candidates.size())));
        return true;
    }
    protected ArrayList<Piece> matching(final String name) {
        final ArrayList<Piece> items=new ArrayList<>();
        if ((this.spheres.active || this.widgets.enabled() || this.bombs.enabled()) && this.selection.containsKey(name)) { items.add(this.selection.get(name)); return items; }
        for (final Piece actor : this.pieces) { if (actor.matches(name)) { items.add(actor); } }
        return items;
    }
    protected GDSceneGridPath navigator(final String name) { return this.navigator(this.first(name)); }
    protected GDSceneGridPath navigator(final Piece actor) {
        return this.navigation.computeIfAbsent(actor,key -> new GDSceneGridPath(this,key));
    }
    protected boolean inRange(final String name,final String other,final double radius,final boolean beforeNearest) {
        if (this.count(other)==0) { return false; }
        final double x=this.centerX(other);
        final double y=this.centerY(other);
        if (!beforeNearest && this.selection.containsKey(name)) { return this.separation(name,other)<=radius; }
        for (final Piece candidate : this.pieces) {
            if (candidate.matches(name) && Math.hypot(GDJoglScene.centerX(candidate)-x,GDJoglScene.centerY(candidate)-y)<=radius) {
                return true;
            }
        }
        return false;
    }

    protected double directionTo(final Piece source,final double x,final double y) {
        return Math.toDegrees(Math.atan2(y-GDJoglScene.centerY(source),x-GDJoglScene.centerX(source)));
    }

    protected double separation(final String a,final String b) {
        return Math.hypot(this.centerX(a)-this.centerX(b),this.centerY(a)-this.centerY(b));
    }
    void touch(final Piece other) { this.newContacts.add(other); }
    protected boolean startedContact(final String a,final String b) {
        if (this.ballistics.contact(a,b)) { return true; }
        for (final GDSceneCharacter3D controller : this.controllers) {
            for (final Piece other : this.newContacts) {
                if (this.selection.containsKey(other.name) && this.selection.get(other.name)!=other) { continue; }
                if (!this.lastContacts.contains(other) && ((controller.actor.matches(a) && other.matches(b))
                        || (controller.actor.matches(b) && other.matches(a)))) {
                    this.selection.put(other.name,other);
                    return true;
                }
            }
        }
        return false;
    }

    protected void forceToward(final Piece piece,final double magnitude,final double x,final double y,final double z,final double dt) {
        final double dx=x-GDJoglScene.centerX(piece);
        final double dy=y-GDJoglScene.centerY(piece);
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
    public int contacts;
    public int rayHits;
    public int impulses;
    public double rayX;
    public double rayY;
    public double rayZ;
    public double rayDistance;
    protected boolean rightHeld;
    protected boolean fullscreen;
    protected void snapRotation(final Piece actor) {
        this.yaw=Math.toRadians((this.targeted ? this.targetAngle : actor.angle)+this.angleOffset);
    }
    protected final HashMap<String,Boolean> layerShake=new HashMap<>();
    protected final HashMap<String,Double> layerZoom=new HashMap<>();
    private String reticleLayer="";
    private boolean hasReticle;
    private boolean followsCursor;
    private double reticleX;
    private double reticleY;
    private float[] reticleColor={1,1,1};

    protected void addReticle(final double x,final double y,final String color,final boolean follow,final String layer) {
        this.reticleX=x;
        this.reticleY=y;
        this.reticleColor=GDLighting3D.color(color);
        this.followsCursor=follow;
        this.reticleLayer=layer;
        this.hasReticle=true;
    }

    protected void setZoomShake(final String layer,final double amplitude) {
        this.layerShake.put(layer,true);
        this.layerZoom.put(layer,amplitude);
        this.shakeFrequency=30;
    }
    private double overlayZoom(final String layer) {
        if (this.elapsed>=this.shakeUntil || !this.layerShake.getOrDefault(layer,false)) { return 1; }
        return 1+0.01*this.layerZoom.getOrDefault(layer,0.0)*Math.sin(this.elapsed*this.shakeFrequency*2*Math.PI);
    }

    void selectRay(final Piece piece) {
        this.picked.clear();
        this.picked.add(piece);
        this.selection.put(piece.name,piece);
    }

    final GDSceneBallistics ballistics=new GDSceneBallistics(this);
    final GDSceneSphereMotion spheres=new GDSceneSphereMotion(this);
    public int sphereStrikes() { return this.spheres.strikes; }
    protected void aimAt(final String name) {
        final double x=this.centerX(name)-this.cameraX;
        final double y=this.centerY(name)-this.cameraY;
        this.yaw=Math.atan2(y,x);
        this.pitch=Math.atan2(this.cameraZ-this.first(name).centerZ(),Math.hypot(x,y));
        this.cameraConfigured=true;
    }
    protected void launchImpulse(final Piece piece,final double x,final double y,final double z) {
        this.impulse(piece,x,y,z,GDJoglScene.centerX(piece),GDJoglScene.centerY(piece),piece.centerZ());
    }
    protected void impulseToward(final Piece piece,final double magnitude,final double x,final double y,final double z) {
        final double dx=x-GDJoglScene.centerX(piece);
        final double dy=y-GDJoglScene.centerY(piece);
        final double dz=z-piece.centerZ();
        final double length=Math.sqrt(dx*dx+dy*dy+dz*dz);
        if (length>0) { this.launchImpulse(piece,magnitude*dx/length,magnitude*dy/length,magnitude*dz/length); }
    }
    protected void impulse(final Piece piece,final double x,final double y,final double z,
            final double px,final double py,final double pz) {
        if (!piece.pushable) { return; }
        final double mass=GDSceneBallistics.mass(piece);
        if (!(mass>0)) { return; }
        final double scale=piece.worldScale/mass;
        piece.vx+=x*scale;
        piece.vy+=y*scale;
        piece.falling-=z*scale;
        final double dx=px-GDJoglScene.centerX(piece);
        final double dy=py-GDJoglScene.centerY(piece);
        if (!piece.fixedRotation) {
            piece.angularSpeed+=Math.toDegrees(12*scale*(dx*y-dy*x)/(piece.width*piece.width+piece.height*piece.height));
        }
        this.impulses++;
    }
    public double eyeX() { return this.cameraX; }
    public double eyeY() { return this.cameraY; }
    public double eyeZ() { return this.cameraZ; }
    public int restarts;
    public int jumps;
    public int landings;
    public int wraps;
    private double restartAt=-1;
    private final ArrayList<Piece> picked=new ArrayList<>();
    protected String backdrop="";
    protected double backgroundOffset;
    protected double shakeFrequency;
    protected double shakeAmplitude;
    protected double shakeUntil;
    protected double shakeX;
    protected double shakeY;
    private final HashSet<String> hiddenLabels=new HashSet<>();
    private final HashMap<String,double[]> overlayShakes=new HashMap<>();

    protected void centerLabel(final String name,final double x) {
        final GDSceneLabel label=this.labels.get(name);
        label.centerAt(x);
    }
    protected void centerOverlay(final String name) {
        for (final Button button : this.buttons) {
            if (button.name.equals(name)) {
                button.centered=true;
                button.x=this.width/2.0;
                button.y=this.height/2.0;
            }
        }
    }
    protected void shakeOverlay(final String name,final double seconds,final double x,final double y) {
        this.overlayShakes.put(name,new double[]{this.elapsed+seconds,x,y});
    }
    private double shakeOffset(final String name,final int axis) {
        if (!this.overlayShakes.containsKey(name)) { return 0; }
        final double[] values=this.overlayShakes.get(name);
        if (this.elapsed>=values[0]) { return 0; }
        return values[axis]*Math.sin((axis==1 ? 110 : 130)*this.elapsed);
    }
    protected void fadeText(final String name,final double duration) {
        for (int i=this.floatNames.size()-1;i>=0;i--) {
            if (name.equals(this.floatNames.get(i))) { this.floats.get(i)[3]=duration; break; }
        }
    }
    private double initialCameraX;
    private double initialCameraY;
    protected double timeFromStart() { return this.elapsed; }

    protected boolean heldButton(final String name) {
        return this.pressed && this.pressedButton>=0 && this.buttons.get(this.pressedButton).name.equals(name);
    }
    protected boolean leftOf(final String name,final double x) {
        this.picked.clear();
        for (final Piece p : this.pieces) {
            if (p.matches(name) && p.x<x) { this.picked.add(p); }
        }
        return !this.picked.isEmpty();
    }
    protected int pickedCount(final String name) {
        int total=0;
        for (final Piece p : this.picked) { if (p.matches(name)) { total++; } }
        return total;
    }
    protected void setX(final String name,final double value) {
        if (this.selection.containsKey(name)) { this.selection.get(name).x=value; return; }
        final boolean selected=this.pickedCount(name)>0;
        for (final Piece p : selected ? this.picked : this.pieces) {
            if (p.matches(name)) {
                if (selected) { this.wraps++; }
                p.x=value;
            }
        }
    }
    protected void restartAfter(final double seconds) {
        if (this.restartAt<0) { this.restartAt=this.elapsed+seconds; }
    }
    private final HashMap<String,String> originalText=new HashMap<>();
    private final HashMap<Button,Boolean> buttonVisibility=new HashMap<>();

    private void restart() {
        this.fields.restart();
        this.scheduled.clear();
        this.keys.clear();
        this.floats.clear();
        this.floatNames.clear();
        this.overlayShakes.clear();
        this.hiddenLabels.clear();
        for (final GDSceneLabel label : this.labels.values()) { label.update(this.originalText.get(label.name)); }
        for (final Button button : this.buttons) { button.visible=this.buttonVisibility.getOrDefault(button,true); }
        this.newContacts.clear();
        this.lastContacts.clear();
        for (final GDSceneGridPath path : this.navigation.values()) { path.clear(); }
        for (final GDSceneCharacter3D character : this.controllers) { character.reset(); }
        for (final Piece actor : this.pieces) {
            for (final GDSceneCar3D car : actor.carControllers) { car.reset(); }
        }
        for (final Piece piece : this.pieces) { piece.clocks.clear(); }
        for (final Piece lamp : this.lamps) { lamp.clocks.clear(); }
        for (final Piece p : this.pieces) {
            p.move(p.startX,p.startY);
            p.z=p.startZValue;
            p.nextShot=0;
            p.persistentX=0;
            p.persistentY=0;
            p.falling=0;
            p.angularSpeed=0;
            p.vx=0;
            p.vy=0;
            p.grounded=false;
            p.wantsJump=false;
            p.jumpHeld=false;
            p.jumpRemaining=0;
            p.wantsRight=false;
            p.tween="";
            p.angleDuration=0;
            p.shakeUntil=0;
        }
        this.events.restore();
        this.navigation.keySet().removeIf(actor -> !this.pieces.contains(actor) && !this.templates.containsValue(actor));
        this.firstFrame=true;
        this.clockScale=1;
        this.restartAt=-1;
        this.elapsed=0;
        this.shakeUntil=0;
        this.cameraX=this.initialCameraX;
        this.cameraY=this.initialCameraY;
        this.triggered.clear();
        this.timers.clear();
        this.restarts++;
        this.start();
    }

    private void platform(final Piece actor,final double seconds) {
        if (actor.wantsJump && !actor.jumpHeld && actor.grounded) {
            actor.vy=-actor.jumpSpeed;
            actor.jumpRemaining=actor.sustain;
            actor.grounded=false;
            this.jumps++;
        }
        actor.jumpHeld=actor.wantsJump;
        if (!actor.wantsJump) { actor.jumpRemaining=0; }
        actor.wantsJump=false;
        if (actor.jumpRemaining>0) { actor.jumpRemaining=Math.max(0,actor.jumpRemaining-seconds); }
        else { actor.vy=Math.min(actor.fallLimit,actor.vy+actor.gravity*seconds); }
        if (actor.wantsRight) { actor.vx=Math.min(actor.maximum,actor.vx+actor.acceleration*seconds); }
        else { actor.vx=Math.max(0,actor.vx-actor.deceleration*seconds); }
        actor.wantsRight=false;
        final double previousBottom=actor.y+actor.height/2;
        final double previousTop=actor.y-actor.height/2;
        actor.x+=actor.vx*seconds;
        actor.y+=actor.vy*seconds;
        final boolean wasGrounded=actor.grounded;
        actor.grounded=false;
        for (final Piece ground : this.pieces) {
            if (!ground.platform || actor.x+actor.width/2<=ground.x || actor.x-actor.width/2>=ground.x+ground.width) { continue; }
            if (actor.vy>=0 && previousBottom<=ground.y+0.01 && actor.y+actor.height/2>=ground.y) {
                actor.y=ground.y-actor.height/2;
                actor.vy=0;
                actor.grounded=true;
            } else if (!ground.jumpThrough && actor.vy<0 && previousTop>=ground.y+ground.height && actor.y-actor.height/2<=ground.y+ground.height) {
                actor.y=ground.y+ground.height+actor.height/2;
                actor.vy=0;
                actor.jumpRemaining=0;
            }
        }
        if (!wasGrounded && actor.grounded) { this.landings++; }
    }

    private void backdrop(final GL2 gl) {
        final BufferedImage image=this.images.get(this.backdrop);
        final double u=this.backgroundOffset/image.getWidth();
        final double v=this.backgroundY/image.getHeight();
        final double w=this.width/(this.backgroundZoom*image.getWidth());
        final double h=this.height/(this.backgroundZoom*image.getHeight());
        gl.glMatrixMode(GL2.GL_PROJECTION);
        gl.glLoadIdentity();
        gl.glMatrixMode(GL2.GL_MODELVIEW);
        gl.glLoadIdentity();
        gl.glDisable(GL.GL_DEPTH_TEST);
        gl.glDisable(GL2.GL_LIGHTING);
        gl.glEnable(GL.GL_TEXTURE_2D);
        gl.glColor4f(1,1,1,1);
        gl.glBindTexture(GL.GL_TEXTURE_2D,this.textures.get(this.backdrop));
        gl.glBegin(GL2.GL_QUADS);
        gl.glTexCoord2d(u,v); gl.glVertex2d(-1,1);
        gl.glTexCoord2d(u+w,v); gl.glVertex2d(1,1);
        gl.glTexCoord2d(u+w,v+h); gl.glVertex2d(1,-1);
        gl.glTexCoord2d(u,v+h); gl.glVertex2d(-1,-1);
        gl.glEnd();
        gl.glEnable(GL.GL_DEPTH_TEST);
    }

    protected final HashMap<String,GDSceneLabel> labels=new HashMap<>();
    final GDSceneOverlays overlays=new GDSceneOverlays();
    final GDSceneWidgets widgets=new GDSceneWidgets(this);
    final GDSceneRecords records=new GDSceneRecords(this);
    public int recordCount(final Piece piece,final String key) { return this.records.size(piece,key); }
    private final HashMap<Piece,HashMap<String,Double>> templateDefaults=new HashMap<>();
    protected int wheel;
    protected String lastPressedKey="";
    public String overlayValue(final String name,final int index) { return this.overlays.valueAt(name,index); }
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
    protected void overlayProxy(final String name,final double x,final double y,final double width,final double height) {
        final ArrayList<String> aliases=new ArrayList<>();
        for (final String group : this.members.keySet()) {
            if (this.belongs(name,group)) { aliases.add(group); }
        }
        final Piece proxy=new Piece(name,"",aliases.toArray(new String[0]),false,false,false,x,y,0,width,height,0,0,0);
        proxy.visible=false;
        proxy.hasFace=false;
        this.add(proxy);
    }
    protected void addSlot(final String name,final String image,final double x,final double y,final double width,final double height,final String layer) {
        this.overlayProxy(name,x,y,width,height);
        final Button button=new Button(name,"",image,x,y,width,height,0,0);
        button.layer=layer;
        this.slotBindings.put(button,this.last());
        this.buttons.add(button);
    }
    private final HashMap<Button,Piece> slotBindings=new HashMap<>();
    private int clickedSlot=-1;
    protected final HashSet<String> floatingLabels=new HashSet<>();
    protected final ArrayList<double[]> floats=new ArrayList<>();
    private final ArrayList<String> floatNames=new ArrayList<>();
    public final HashMap<String,Double> numbers=new HashMap<>();
    private final HashMap<String,Double> timers=new HashMap<>();
    private final HashSet<Integer> triggered=new HashSet<>();
    private final HashMap<String,String> tools=new HashMap<>();
    protected boolean releasedLeft;
    protected boolean releasedRight;
    protected boolean pointerLocked;
    protected double deltaX;
    protected double deltaY;
    private double elapsed;
    protected float fogNear;
    protected float fogFar;
    protected float[] fogColor={0,0,0};

    protected double variable(final String name) { return this.numbers.getOrDefault(name,0.0); }
    protected int count(final String name) {
        int n=0;
        for (final Piece piece : this.pieces) { if (piece.matches(name)) { n++; } }
        return n;
    }
    private double selectX;
    private double selectY;
    private boolean selecting;

    protected void selectUnits(final String name,final String addKey,final String subtractKey) {
        if (this.pressed && !this.selecting) {
            this.selecting=true;
            this.selectX=this.cursorX;
            this.selectY=this.cursorY;
            if (!this.key(addKey) && !this.key(subtractKey)) {
                for (final Piece actor : this.pieces) {
                    if (actor.matches(name)) { actor.selectedUnit=false; }
                }
            }
        }
        if (!this.selecting) { return; }
        final boolean dragging=Math.abs(this.cursorX-this.selectX)>0.001 && Math.abs(this.cursorY-this.selectY)>0.001;
        for (final Piece actor : this.pieces) {
            if (!actor.matches(name)) { continue; }
            final double x=GDJoglScene.centerX(actor);
            final double y=GDJoglScene.centerY(actor);
            actor.pendingUnit=dragging ? x>=Math.min(this.selectX,this.cursorX) && x<=Math.max(this.selectX,this.cursorX)
                    && y>=Math.min(this.selectY,this.cursorY) && y<=Math.max(this.selectY,this.cursorY)
                    : Math.abs(x-this.cursorX)<=actor.width/2 && Math.abs(y-this.cursorY)<=actor.height/2;
            if (!this.pressed) {
                if (actor.pendingUnit) { actor.selectedUnit=!this.key(subtractKey) && !(this.key(addKey) && actor.selectedUnit); }
                actor.pendingUnit=false;
            }
        }
        if (!this.pressed) { this.selecting=false; }
    }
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
    protected double roundDigits(final double value,final double places) {
        final double scale=Math.pow(10,places);
        return Math.round(value*scale)/scale;
    }
    protected String displayNumber(final double value) {
        return value==Math.rint(value) ? Long.toString((long)value) : Double.toString(value);
    }
    protected void label(final String name,final String prefix,final double value) {
        this.labels.get(name).update(prefix+(value==Math.rint(value) ? Long.toString((long)value) : Double.toString(value)));
    }
    protected void tool(final String name,final String value) { this.tools.put(name,value); }
    public String tool(final String name) { return this.tools.getOrDefault(name,"None"); }
    protected double objectX(final String name) {
        if (this.tweens.enabled && this.selection.containsKey(name)) { return this.selection.get(name).x; }
        for (final Button button : this.buttons) { if (button.name.equals(name)) { return button.x; } }
        return this.labels.containsKey(name)?this.labels.get(name).x:this.first(name).x;
    }
    protected double objectY(final String name) {
        if (this.tweens.enabled && this.selection.containsKey(name)) { return this.selection.get(name).y; }
        for (final Button button : this.buttons) { if (button.name.equals(name)) { return button.y; } }
        return this.labels.containsKey(name)?this.labels.get(name).y:this.first(name).y;
    }
    protected void visible(final String name,final boolean visible) {
        if (this.placements.visible(name,visible)) { return; }
        if (this.overlays.enabled && this.selection.containsKey(name)) { this.selection.get(name).visible=visible; return; }
        if (this.labels.containsKey(name)) {
            if (visible) { this.hiddenLabels.remove(name); }
            else { this.hiddenLabels.add(name); }
        }
        for (final Piece lamp : this.lamps) { if (lamp.matches(name)) { lamp.visible=visible; } }
        for (final Button button : this.buttons) {
            if (name.equals(button.name)) { button.visible=visible; }
        }
        for (final Stick stick : this.sticks) {
            if (name.equals(stick.name)) { stick.visible=visible; }
        }
        if (this.markers.containsKey(name)) { this.marker(name).visible=visible; return; }
        for (final Piece p : this.pieces) {
            if (p.matches(name)) { p.visible=visible; }
        }
    }
    protected void position(final String name,final double x,final double y) {
        if (this.markers.containsKey(name)) { this.marker(name).x=x; this.marker(name).y=y; return; }
        for (final Button button : this.buttons) {
            if (button.name.equals(name)) { button.x=x; button.y=y; return; }
        }
        this.first(name).move(x,y);
    }
    protected boolean occupied(final String name,final double x,final double y) {
        for (final Piece piece : this.pieces) {
            if (piece.matches(name) && piece.x==x && piece.y==y) { return true; }
        }
        return false;
    }

    protected void snapHex(final String name,final double width,final double height,final double offsetX,final double offsetY) {
        final Piece piece=this.first(name);
        final double r=(piece.x-offsetX)*4/(3*width);
        final double q=(piece.y-offsetY)/height-r/2;
        final double s=-q-r;
        long column=Math.round(r);
        long row=Math.round(q);
        final long diagonal=Math.round(s);
        final double dq=Math.abs(row-q);
        final double dr=Math.abs(column-r);
        final double ds=Math.abs(diagonal-s);
        if (dq>dr && dq>ds) { row=-column-diagonal; }
        else if (dr>=ds) { column=-row-diagonal; }
        piece.move(offsetX+column*width*0.75,offsetY+(row+column/2.0)*height);
    }
    protected void orbit(final double x,final double y,final double distance,final double rotation,final double elevation) {
        this.yaw=Math.toRadians(rotation-90);
        this.pitch=Math.toRadians(elevation);
        final double range=distance*Math.cos(this.pitch);
        this.cameraX=x-range*Math.cos(this.yaw);
        this.cameraY=y-range*Math.sin(this.yaw);
        this.cameraZ=distance*Math.sin(this.pitch);
    }

    protected void createObject(final String name, final double x, final double y) {
        if (this.fields.has(name)) { this.fields.create(name,x,y); return; }
        if (this.unresolved.containsKey(name)) { throw new IllegalArgumentException("Undeclared resource "+this.unresolved.get(name)+" for "+name); }
        if (this.emitters.containsKey(name)) { this.emit(name,x,y); return; }
        if (this.floatingLabels.contains(name)) {
            this.floats.add(new double[]{x,y,this.elapsed,1});
            this.floatNames.add(name);
            return;
        }
        this.create(name,name,x,y);
    }

    private void renderLabels(final GL2 gl) {
        for (final GDSceneLabel label : this.labels.values()) {
            label.refresh(gl,this.textures.get(label.name));
            if (this.hiddenLabels.contains(label.name) || this.floatingLabels.contains(label.name) || this.hiddenLayers.contains(label.layer)) { continue; }
            this.overlay(gl,label.name,label.centered?label.x:label.x+label.bitmap.getWidth()/2.0,label.y+label.bitmap.getHeight()/2.0);
        }
        for (int i=this.floats.size()-1;i>=0;i--) {
            final double[] values=this.floats.get(i);
            final double age=(this.elapsed-values[2])/Math.max(0.001,values[3]);
            if (age>1) {
                this.floats.remove(i);
                this.floatNames.remove(i);
                continue;
            }
            final GDSceneLabel label=this.labels.get(this.floatNames.get(i));
            gl.glColor4f(1,1,1,(float)(1-age));
            this.overlay(gl,label.name,values[0]+label.bitmap.getWidth()/2.0+this.shakeOffset(label.name,1),values[1]-age*50+label.bitmap.getHeight()/2.0+this.shakeOffset(label.name,2));
        }
        gl.glColor4f(1,1,1,1);
    }

    protected final ArrayList<GDChoiceDialog> dialogs=new ArrayList<>();
    protected final HashSet<String> hiddenLayers=new HashSet<>();
    protected final HashMap<String,Piece> selection=new HashMap<>();
    protected String clickName="";
    public int bursts;

    public boolean visibleLayer(final String name) { return !this.hiddenLayers.contains(name); }
    protected boolean dialogChoice(final String name,final int index) {
        for (final GDChoiceDialog dialog : this.dialogs) {
            if (dialog.name.equals(name) && this.visibleLayer(dialog.layer) && dialog.choice==index) { return true; }
        }
        return false;
    }
    protected void openLayer(final String name,final boolean visible) {
        if (visible) { this.hiddenLayers.remove(name); } else { this.hiddenLayers.add(name); }
    }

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

    private static final class Particle {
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
    private final ArrayList<Particle> particles=new ArrayList<>();

    protected void emit(final String name,final double x,final double y) {
        final Emitter emitter=this.emitters.get(name);
        for (int i=0;i<emitter.count;i++) { this.particles.add(new Particle(emitter,name,x,y)); }
        emitter.centerX=x;
        emitter.centerY=y;
        emitter.stream=emitter.duration;
        emitter.emitted=0;
        this.bursts++;
    }
    protected void setCenter(final String name,final double x,final double y) {
        if (this.emitters.containsKey(name)) { this.emit(name,x,y); return; }
        final Piece p=this.first(name);
        p.move(p.x+x-GDJoglScene.centerX(p),p.y+y-GDJoglScene.centerY(p));
    }

    protected void setZ(final String name,final double z) {
        if (this.emitters.containsKey(name)) { this.emitterHeight(name,z); }
        else { this.first(name).z=z; }
    }

    protected void setCenterZ(final String name,final double z) {
        if (this.emitters.containsKey(name)) { this.emitterHeight(name,z); return; }
        for (final Piece piece : this.pieces) {
            if (piece.matches(name) && (!this.selection.containsKey(name) || this.selection.get(name)==piece)) {
                piece.z+=z-piece.centerZ();
            }
        }
    }

    protected void emitterHeight(final String name,final double z) {
        this.emitters.get(name).centerZ=z;
        for (final Particle particle : this.particles) {
            if (particle.age==0 && particle.name.equals(name)) { particle.z=z; }
        }
    }
    protected boolean nearest(final String name,final double x,final double y) {
        this.selection.remove(name);
        double best=Double.MAX_VALUE;
        for (final Piece item : this.pieces) {
            if (!item.matches(name)) { continue; }
            final double distance=Math.hypot(GDJoglScene.centerX(item)-x,GDJoglScene.centerY(item)-y);
            if (distance<best) {
                best=distance;
                this.selection.put(name,item);
            }
        }
        return this.selection.containsKey(name);
    }
    protected void flag(final String name,final String key,final boolean value) {
        final double flag=value ? 1.0 : 0.0;
        if (this.selection.containsKey(name)) { this.selection.get(name).variables.put(key,flag); }
        else {
            for (final Piece piece : this.events.selected(name)) { piece.variables.put(key,flag); }
        }
    }
    protected void discard(final String name) {
        this.pieces.removeIf(piece -> piece.matches(name));
        this.buttons.removeIf(button -> button.name.equals(name));
        this.sticks.removeIf(stick -> stick.name.equals(name));
    }
    protected void deletePicked(final String name) {
        if (this.overlays.delete(name)) { return; }
        if (this.overlays.enabled && this.selection.containsKey(name)) {
            this.pieces.remove(this.selection.get(name));
            return;
        }
        this.events.remove(name);
        this.placements.removeAbsent();
        this.navigation.keySet().removeIf(actor -> actor.matches(name) && !this.pieces.contains(actor) && !this.templates.containsValue(actor));
    }
    private boolean unplaced(final String name) {
        return this.templates.containsKey(name) && !this.selection.containsKey(name) && this.count(name)==0;
    }
    protected double objectZ(final String name) { return this.unplaced(name) ? 0 : this.first(name).z; }
    protected double centerX(final String name) {
        if (this.unplaced(name)) { return 0; }
        return this.markers.containsKey(name) ? this.marker(name).centerX() : GDJoglScene.centerX(this.first(name));
    }
    protected double centerY(final String name) {
        if (this.unplaced(name)) { return 0; }
        return this.markers.containsKey(name) ? this.marker(name).centerY() : GDJoglScene.centerY(this.first(name));
    }
    static double centerX(final Piece piece) { return piece.model ? piece.x : piece.x+piece.width/2-piece.originX; }
    static double centerY(final Piece piece) { return piece.model ? piece.y : piece.y+piece.height/2-piece.originY; }

    protected void separate(final String name,final String obstacle) {
        final Piece moving=this.first(name);
        for (final Piece wall : this.pieces) {
            if (!wall.matches(obstacle)) { continue; }
            final double dx=GDJoglScene.centerX(moving)-GDJoglScene.centerX(wall);
            final double dy=GDJoglScene.centerY(moving)-GDJoglScene.centerY(wall);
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

    protected final HashSet<String> fired=new HashSet<>();
    public int shots;
    public int expired;

    protected void fire(final Piece actor,final String projectile,final double x,final double y,final double angle,final double speed) {
        if (actor.nextShot>this.elapsed) { return; }
        actor.nextShot=this.elapsed+actor.shotCooldown;
        this.fired.add(actor.name);
        this.createObject(projectile,x,y);
        final Piece shot=this.last();
        shot.layer=actor.shotLayer;
        if (actor.rotateShot) { shot.angle=angle; }
        shot.retainForce(angle,speed);
        this.shots++;
    }

    protected void moveTowardObject(final String name,final String targetName,final double speed,
            final boolean persistent,final boolean selected,final double seconds) {
        if (this.count(targetName)==0) { return; }
        final double x=this.centerX(targetName);
        final double y=this.centerY(targetName);
        for (final Piece piece : this.pieces) {
            if (!piece.matches(name) || (selected && piece!=this.selection.get(name))) { continue; }
            final double dx=x-GDJoglScene.centerX(piece);
            final double dy=y-GDJoglScene.centerY(piece);
            if (dx==0 && dy==0) { continue; }
            final double angle=Math.toDegrees(Math.atan2(dy,dx));
            if (persistent) { piece.retainForce(angle,speed); }
            else { piece.force(angle,speed,seconds); }
        }
    }

    protected void facePosition(final String name,final double x,final double y,final boolean selected) {
        for (final Piece piece : this.pieces) {
            if (!piece.matches(name) || (selected && piece!=this.selection.get(name))) { continue; }
            final double dx=x-GDJoglScene.centerX(piece);
            final double dy=y-GDJoglScene.centerY(piece);
            if (dx!=0 || dy!=0) { piece.angle=Math.toDegrees(Math.atan2(dy,dx)); }
        }
    }

    protected void clearForces(final String name) {
        for (final Piece target : this.events.selected(name)) {
            target.persistentX=0;
            target.persistentY=0;
        }
    }

    private void motion(final double seconds) {
        this.bombs.advance(seconds);
        this.platformMotion.advance(seconds);
        this.ballistics.update(seconds);
        this.spheres.update(seconds);
        this.fired.clear();
        for (int i=this.pieces.size()-1;i>=0;i--) {
            final Piece target=this.pieces.get(i);
            target.x+=target.persistentX*seconds;
            target.y+=target.persistentY*seconds;
            if (target.outsideBorder<0 || this.screenWidth<=0 || this.screenHeight<=0) { continue; }
            final int[] pos=this.project(GDJoglScene.centerX(target),GDJoglScene.centerY(target),target.centerZ());
            final double x=pos[0]*this.width/(double)this.screenWidth;
            final double y=pos[1]*this.height/(double)this.screenHeight;
            final double border=target.outsideBorder;
            if (x+target.width/2< -border || y+target.height/2< -border
                    || x-target.width/2>this.width+border || y-target.height/2>this.height+border) {
                this.pieces.remove(i);
                this.expired++;
            }
        }
        this.lastContacts.clear();
        this.lastContacts.addAll(this.newContacts);
        this.newContacts.clear();
        for (final GDSceneGridPath path : this.navigation.values()) { path.move(seconds); }
        for (final GDSceneCharacter3D controller : this.controllers) { controller.update(seconds); }
        for (final Piece actor : this.pieces) {
            if (!actor.physicsActive || actor.carControllers.isEmpty()) { continue; }
            for (final GDSceneCar3D car : actor.carControllers) { car.update(seconds); }
        }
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
        for (final Piece piece : this.pieces) {
            if (piece.gravity>0) { this.platform(piece,seconds); continue; }
            if (piece.maximum<=0) { continue; }
            if (!piece.enabled) { piece.vx=0; piece.vy=0; continue; }
            double x=(this.key("Right")?1:0)-(this.key("Left")?1:0);
            double y=(this.key("Down")?1:0)-(this.key("Up")?1:0);
            if (!piece.mapper.isEmpty()) {
                final Stick stick=this.stick(piece.mapper);
                if (stick.held) { x=stick.dx; y=stick.dy; }
            }
            if (!piece.diagonals && x!=0 && y!=0) {
                if (Math.abs(x)>=Math.abs(y)) { y=0; } else { x=0; }
            }
            final double magnitude=Math.max(1,Math.hypot(x,y));
            final double dx=piece.maximum*x/magnitude-piece.vx;
            final double dy=piece.maximum*y/magnitude-piece.vy;
            final double difference=Math.hypot(dx,dy);
            if (difference>0) {
                final double rate=x==0 && y==0 ? piece.deceleration : piece.acceleration;
                final double ratio=Math.min(1,rate*seconds/difference);
                piece.vx+=dx*ratio;
                piece.vy+=dy*ratio;
            }
            piece.x+=piece.vx*seconds;
            piece.y+=piece.vy*seconds;
        }
    }
    private void smoothFollow(final double seconds) {
        for (final Piece piece : this.pieces) {
            if (piece.smooth>0) {
                final double weight=1-Math.pow(1-Math.min(1,piece.smooth),seconds);
                if (piece.followX) { this.cameraX=this.lerp(this.cameraX,piece.x+piece.offsetX,weight); }
                if (piece.followY) { this.cameraY=this.lerp(this.cameraY,piece.y+piece.offsetY,weight); }
            }
        }
    }

    protected void addPanel(final String name,final double x,final double y,final double width,final double height,
            final String idle,final String hover,final String pressed,final String label,final double size,final String color,
            final double offset,final double left,final double top,final double right,final double bottom) throws Exception {
        final int[] margins={(int)left,(int)top,(int)right,(int)bottom};
        final Button button=new Button(name,"",name+"/idle",x,y,width,height,0,0);
        button.hover=name+"/hover";
        button.pressedImage=name+"/pressed";
        this.images.put(button.image,GDScenePanel.render(idle,(int)width,(int)height,margins,label,(int)size,color,0));
        this.images.put(button.hover,GDScenePanel.render(hover,(int)width,(int)height,margins,label,(int)size,color,0));
        this.images.put(button.pressedImage,GDScenePanel.render(pressed,(int)width,(int)height,margins,label,(int)size,color,(int)offset));
        this.buttons.add(button);
    }
    protected void activatePanel(final String name,final boolean active) {
        for (final Button button : this.buttons) {
            if (button.name.equals(name)) { button.interactive=active; }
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
    protected final HashMap<String,Piece> templates=new HashMap<>();
    protected final ArrayList<Button> buttons=new ArrayList<>();
    protected final HashMap<String,Marker> markers=new HashMap<>();
    private int pressedButton=-1;
    private int pointerX;
    private int pointerY;
    protected boolean pressed;
    protected double cursorX;
    protected double cursorY;

    protected void clicked(final Button button) {}
    protected Marker marker(final String name) { return this.markers.get(name); }
    protected void outline(final String name,final boolean enabled) {
        for (final Button button : this.buttons) {
            if (name.equals(button.name)) { button.outlined=enabled; }
        }
    }
    protected void create(final String group,final String animation,final double x,final double y) {
        final Piece type=this.templates.get(animation);
        if (type==null || !type.matches(group)) { throw new IllegalArgumentException("No model template "+animation+" for "+group); }
        this.add(new Piece(type.name,type.asset,type.groups,type.model,type.draggable,type.repeat,x,y,0,type.width,type.height,type.depth,type.angle,type.rotationY));
        this.last().centerAtOrigin=type.centerAtOrigin;
        this.last().centeredZ=type.centeredZ;
        this.last().modelRotationX=type.modelRotationX;
        this.last().modelRotationZ=type.modelRotationZ;
        this.last().originX=type.originX;
        this.last().originY=type.originY;
        this.last().topTexture=type.topTexture;
        this.last().topRepeat=type.topRepeat;
        this.last().solid=type.solid;
        this.last().transparent=type.transparent;
        this.last().front=type.front;
        this.last().hasFace=type.hasFace;
        this.last().tileScale=type.tileScale;
        this.last().outsideBorder=type.outsideBorder;
        this.last().shotCooldown=type.shotCooldown;
        this.last().rotateShot=type.rotateShot;
        this.last().shotLayer=type.shotLayer;
        this.last().pushable=type.pushable;
        this.last().bodyGravity=type.bodyGravity;
        this.last().capsule=type.capsule;
        this.last().bullet=type.bullet;
        this.last().collider=type.collider;
        this.last().fixedRotation=type.fixedRotation;
        this.last().layers=type.layers;
        this.last().masks=type.masks;
        this.last().worldScale=type.worldScale;
        this.last().density=type.density;
        this.last().massOverride=type.massOverride;
        this.last().drag=type.drag;
        this.last().variables.putAll(this.templateDefaults.getOrDefault(type,type.variables));
        this.last().initialStrings.putAll(type.initialStrings);
        for (final GDSceneCar3D control : type.carControllers) {
            this.last().carControllers.add(control.copyFor(this.last()));
        }
        this.last().cameraConfig=type.cameraConfig;
        if (type.cameraConfig.length>0) { this.activateCamera(this.last(),true); }
        if (this.navigation.containsKey(type)) {
            this.navigator(this.last()).copySettings(this.navigation.get(type));
        }
        this.events.all(animation);
        this.selection.put(animation,this.last());
        this.selection.put(group,this.last());
    }
    protected boolean overlaps(final String marker, final String group) {
        if (this.bombs.enabled() && this.selection.containsKey(group) && !this.selection.containsKey(marker)) {
            final Piece selected=this.selection.get(group);
            for (final Piece other : this.pieces) {
                if (other.matches(marker) && this.overlapPair(selected,other)) {
                    this.selection.put(marker,other);
                    return true;
                }
            }
            return false;
        }
        if ((this.overlays.enabled || this.bombs.enabled()) && this.selection.containsKey(marker)) {
            final Piece selected=this.selection.get(marker);
            for (final Piece other : this.pieces) {
                if (other!=selected && other.matches(group) && this.overlapPair(selected,other)) {
                    this.selection.put(group,other);
                    return true;
                }
            }
            return false;
        }
        if (this.fields.has(group)) { return Double.isFinite(this.fields.height(group,this.centerX(marker),this.centerY(marker))); }
        if (!this.markers.containsKey(marker)) {
            return this.events.overlap(marker,group);
        }
        final Marker test=this.marker(marker);
        for (final Piece piece : this.pieces) {
            if (!piece.matches(group)) { continue; }
            final double x=piece.model ? piece.x : piece.x+piece.width/2;
            final double y=piece.model ? piece.y : piece.y+piece.height/2;
            if (Math.abs(x-test.centerX())<(piece.width+test.width)/2 && Math.abs(y-test.centerY())<(piece.height+test.height)/2) {
                return true;
            }
        }
        return false;
    }
    private int hitButton() {
        final double x=this.pointerX*this.width/(double)this.screenWidth;
        final double y=this.pointerY*this.height/(double)this.screenHeight;
        for (int i=this.buttons.size()-1;i>=0;i--) {
            final Button button=this.buttons.get(i);
            // Relative mouse movement during camera look may cross a slot's screen rectangle.
            // The locked cursor stays on the reticle and must not press that slot.
            if (this.pointerLocked && this.slotBindings.containsKey(button)) { continue; }
            if (!button.interactive || !button.visible || !this.visibleLayer(button.layer)) { continue; }
            final BufferedImage image=this.images.get(button.image);
            if (image==null) { continue; }
            final double localX=(x-button.x)/(button.width>0?button.width/image.getWidth():1)+button.originX;
            final double localY=(y-button.y)/(button.height>0?button.height/image.getHeight():1)+button.originY;
            if (localX>=0 && localX<image.getWidth() && localY>=0 && localY<image.getHeight()) { return i; }
        }
        return -1;
    }

    final GDSceneBombs bombs=new GDSceneBombs(this);
    final GDScenePlacements placements=new GDScenePlacements(this);
    final HashMap<String,HashSet<String>> members=new HashMap<>();
    protected void addToGroup(final String group,final String name) {
        this.members.computeIfAbsent(group,k -> new HashSet<>()).add(name);
    }
    boolean belongs(final String name,final String key) {
        return key.equals(name) || (this.members.containsKey(key) && this.members.get(key).contains(name));
    }
    protected boolean overButton(final String name) {
        if (this.widgets.hit(name,this.pointerOnLayerX(),this.pointerOnLayerY())) { return true; }
        if (this.selection.containsKey(name)) {
            final Piece piece=this.selection.get(name);
            if (!piece.model && piece.depth==0) {
                return Math.abs(this.cursorX-GDJoglScene.centerX(piece))<=piece.width/2
                        && Math.abs(this.cursorY-GDJoglScene.centerY(piece))<=piece.height/2;
            }
        }
        final int selected=this.hitButton();
        if (selected>=0 && this.belongs(this.buttons.get(selected).name,name)) { return true; }
        for (final GDSceneLabel label : this.labels.values()) {
            if (!this.belongs(label.name,name) || this.hiddenLabels.contains(label.name) || !this.visibleLayer(label.layer)) { continue; }
            final double x=this.pointerOnLayerX()-label.x+(label.centered ? label.bitmap.getWidth()*0.5 : 0);
            final double y=this.pointerOnLayerY()-label.y;
            if (x>=0 && x<label.bitmap.getWidth() && y>=0 && y<label.bitmap.getHeight()) { return true; }
        }
        return false;
    }

    private void drawButton(final GL2 gl,final Button button) {
        final BufferedImage image=this.images.get(button.image);
        if (this.tweens.draw(gl,button,image)) { return; }
        gl.glPushMatrix();
        gl.glTranslated(button.x+this.shakeOffset(button.name,1),button.y+this.shakeOffset(button.name,2),0);
        if (button.centered) {
            gl.glScaled(this.backgroundZoom,this.backgroundZoom,1);
            gl.glTranslated(button.originX-image.getWidth()/2.0,button.originY-image.getHeight()/2.0,0);
        }
        if (button.flippedX) {
            gl.glTranslated(button.width>0 ? button.width : image.getWidth(),0,0);
            gl.glScaled(-1,1,1);
        }
        gl.glScaled(button.width>0?button.width/image.getWidth():1,button.height>0?button.height/image.getHeight():1,1);
        final double x=-button.originX;
        final double y=-button.originY;
        if (button.outlined) {
            gl.glDisable(GL.GL_TEXTURE_2D);
            gl.glColor4f(1,235/255f,0,1);
            gl.glBegin(GL2.GL_QUADS);
            gl.glVertex2d(x-4,y-4);
            gl.glVertex2d(x+image.getWidth()+4,y-4);
            gl.glVertex2d(x+image.getWidth()+4,y+image.getHeight()+4);
            gl.glVertex2d(x-4,y+image.getHeight()+4);
            gl.glEnd();
            gl.glEnable(GL.GL_TEXTURE_2D);
            gl.glColor4f(1,1,1,1);
        }
        final String imageName=!button.checked.isEmpty() && this.tool(button.name).equals(button.animation)?button.checked:button.image;
        final int over=this.hitButton();
        final boolean focused=over>=0 && this.buttons.get(over)==button && !button.hover.isEmpty();
        final boolean down=focused && this.heldButton(button.name) && !button.pressedImage.isEmpty();
        this.overlay(gl,down ? button.pressedImage : focused ? button.hover : imageName,x+image.getWidth()/2.0,y+image.getHeight()/2.0);
        gl.glPopMatrix();
    }

    // The active eye lies within its own model. The fixed-function path draws both sides of every cube.
    private boolean atEye(final Piece piece) {
        return piece.eyeSource && this.cameraX==GDJoglScene.centerX(piece)
                && this.cameraY==GDJoglScene.centerY(piece) && this.cameraZ==piece.z;
    }

    private void cube(final GL2 gl,final Piece p) {
        // A camera inside an opaque convex box sees only its back faces.
        if (!p.transparent && p.rotationX==0 && p.rotationY==0 && this.cameraZ>p.z && this.cameraZ<p.z+p.depth) {
            final double a=Math.toRadians(p.angle);
            final double dx=this.cameraX-GDJoglScene.centerX(p);
            final double dy=this.cameraY-GDJoglScene.centerY(p);
            if (Math.abs(dx*Math.cos(a)+dy*Math.sin(a))<p.width/2
                    && Math.abs(dy*Math.cos(a)-dx*Math.sin(a))<p.height/2) { return; }
        }
        final double w=p.width;
        final double h=p.height;
        final double z=p.depth;
        final BufferedImage texture=this.images.get(p.asset);
        final double u=p.repeat?w/(p.tileScale*texture.getWidth()):1;
        final double v=p.repeat?h/(p.tileScale*texture.getHeight()):1;
        final BufferedImage side=p.topTexture.isEmpty()?texture:this.images.get(p.topTexture);
        final boolean repeatSide=p.topTexture.isEmpty()?p.repeat:p.topRepeat;
        final double d=repeatSide?z/(p.tileScale*side.getHeight()):1;
        final double across=repeatSide?w/(p.tileScale*side.getWidth()):1;
        final double along=repeatSide?h/(p.tileScale*side.getWidth()):1;
        gl.glBindTexture(GL.GL_TEXTURE_2D,this.textures.get(p.asset));
        gl.glColor3fv(p.tint,0);
        gl.glPushMatrix();
        gl.glTranslated(p.x+w/2,-p.y-h/2,p.z+z/2);
        gl.glRotated(-p.angle,0,0,1);
        gl.glRotated(p.rotationY,0,1,0);
        gl.glRotated(p.rotationX,1,0,0);
        gl.glTranslated(-w/2,h/2,-z/2);
        gl.glBegin(GL2.GL_QUADS);
        if (p.front) {
            gl.glNormal3d(0,0,1);
            this.vertex(gl,0,0,0,0,z); this.vertex(gl,u,0,w,0,z); this.vertex(gl,u,v,w,-h,z); this.vertex(gl,0,v,0,-h,z);
        }
        gl.glNormal3d(0,0,-1);
        this.vertex(gl,0,0,0,0,0); this.vertex(gl,u,0,w,0,0); this.vertex(gl,u,v,w,-h,0); this.vertex(gl,0,v,0,-h,0);
        if (!p.topTexture.isEmpty()) {
            gl.glEnd();
            gl.glBindTexture(GL.GL_TEXTURE_2D,this.textures.get(p.topTexture));
            gl.glBegin(GL2.GL_QUADS);
        }
        if (!p.rightTexture.isEmpty()) { this.faceTexture(gl,p.rightTexture); }
        gl.glNormal3d(1,0,0);
        this.vertex(gl,0,0,w,0,z); this.vertex(gl,along,0,w,-h,z); this.vertex(gl,along,d,w,-h,0); this.vertex(gl,0,d,w,0,0);
        final String sideName=p.topTexture.isEmpty() ? p.asset : p.topTexture;
        if (!p.leftTexture.isEmpty() || !p.rightTexture.isEmpty()) { this.faceTexture(gl,p.leftTexture.isEmpty()?sideName:p.leftTexture); }
        gl.glNormal3d(-1,0,0);
        this.vertex(gl,0,0,0,0,z); this.vertex(gl,along,0,0,-h,z); this.vertex(gl,along,d,0,-h,0); this.vertex(gl,0,d,0,0,0);
        if (!p.leftTexture.isEmpty() || !p.rightTexture.isEmpty()) { this.faceTexture(gl,sideName); }
        gl.glNormal3d(0,1,0);
        this.vertex(gl,0,0,0,0,z); this.vertex(gl,across,0,w,0,z); this.vertex(gl,across,d,w,0,0); this.vertex(gl,0,d,0,0,0);
        gl.glNormal3d(0,-1,0);
        this.vertex(gl,0,0,0,-h,z); this.vertex(gl,across,0,w,-h,z); this.vertex(gl,across,d,w,-h,0); this.vertex(gl,0,d,0,-h,0);
        gl.glEnd();
        gl.glPopMatrix();
    }

    private void faceTexture(final GL2 gl,final String image) {
        gl.glEnd();
        gl.glBindTexture(GL.GL_TEXTURE_2D,this.textures.get(image));
        gl.glBegin(GL2.GL_QUADS);
    }

    private void vertex(final GL2 gl,final double u,final double v,final double x,final double y,final double z) {
        gl.glTexCoord2d(u,v);
        gl.glVertex3d(x,y,z);
    }

    protected void cameraPose(final double x,final double y,final double z,final double rotationX,final double rotationZ) {
        this.cameraX=x;
        this.cameraY=y;
        this.cameraZ=z;
        this.cameraConfigured=true;
        this.pitch=Math.toRadians(90-rotationX);
        this.yaw=Math.toRadians(rotationZ-90);
    }

    private void drawMarker(final GL2 gl, final Marker marker) {
        if (!marker.visible) { return; }
        gl.glBindTexture(GL.GL_TEXTURE_2D,this.textures.get(marker.frames.get(marker.animation)));
        gl.glPushMatrix();
        gl.glTranslated(marker.x,-marker.y,marker.z);
        gl.glBegin(GL2.GL_QUADS);
        gl.glTexCoord2d(0,0); gl.glVertex3d(0,0,0);
        gl.glTexCoord2d(1,0); gl.glVertex3d(marker.width,0,0);
        gl.glTexCoord2d(1,1); gl.glVertex3d(marker.width,-marker.height,0);
        gl.glTexCoord2d(0,1); gl.glVertex3d(0,-marker.height,0);
        gl.glEnd();
        gl.glPopMatrix();
    }

    protected static final class Stick {
        final HashSet<String> groups=new HashSet<>();
        final String name;
        final String identifier;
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
        boolean points(final String direction) {
            if (Math.abs(this.dy)>Math.abs(this.dx)) { return (this.dy<0 ? "Up" : "Down").equals(direction); }
            if (this.dx!=0) { return (this.dx<0 ? "Left" : "Right").equals(direction); }
            return false;
        }
    }

    private final ArrayList<Stick> sticks=new ArrayList<>();
    private final HashSet<String> keys=new HashSet<>();
    private final HashSet<String> keyEdges=new HashSet<>();
    protected boolean keyEdge(final String name) { return this.keyEdges.contains(name); }
    protected final ArrayList<String> sky=new ArrayList<>();
    private final float[] sunlight={0,0,1,0};
    private final ArrayList<Piece> tracked=new ArrayList<>();
    private double trackOffsetZ;
    protected double trackAhead;
    protected boolean followElevation=true;
    protected double targetAngle;
    protected boolean targeted;
    protected void targetAngle(final double value) {
        this.targetAngle=value;
        this.targeted=true;
    }
    protected void turnCamera(final double degrees) { this.yaw+=Math.toRadians(degrees); }
    protected boolean anyKey() { return !this.keys.isEmpty(); }
    protected double stickAngle(final String id) {
        final Stick stick=this.stick(id);
        return Math.toDegrees(Math.atan2(stick.dy,stick.dx));
    }
    protected double elevationOffset;
    private double angleOffset;
    protected double rotationHalf;
    private double pitchHalf;
    private double zHalf;
    private double focusZ;
    private long previous;
    protected void frame(final double seconds) {}
    protected double lerp(final double from,final double to,final double t) { return from+(to-from)*t; }
    protected void light(final double elevation,final double rotation) {
        final double horizontal=Math.cos(Math.toRadians(elevation));
        this.sunlight[0]=(float)(horizontal*Math.cos(Math.toRadians(rotation)));
        this.sunlight[1]=(float)(-horizontal*Math.sin(Math.toRadians(rotation)));
        this.sunlight[2]=(float)Math.sin(Math.toRadians(elevation));
    }

    protected Piece last() { return this.pieces.get(this.pieces.size()-1); }
    protected Piece first(final String name) {
        if (this.bounds.containsKey(name)) { return this.bounds.get(name); }
        for (final Piece lamp : this.lamps) { if (name.equals(lamp.name)) { return lamp; } }
        if (this.selection.containsKey(name)) { return this.selection.get(name); }
        for (final Piece piece : this.pieces) {
            if (piece.matches(name)) { return piece; }
        }
        throw new IllegalArgumentException("Missing object "+name);
    }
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

    private boolean stickInput(final Event event) {
        for (final Stick stick : this.sticks) {
            if (!stick.enabled || !stick.visible || !this.visibleLayer(stick.layer)) { continue; }
            final double x=(event.x*this.width/(double)this.screenWidth-stick.x)/(this.images.get(stick.base).getWidth()*0.5);
            final double y=(event.y*this.height/(double)this.screenHeight-stick.y)/(this.images.get(stick.base).getHeight()*0.5);
            final double length=Math.hypot(x,y);
            if (event.type==SWT.MouseDown && length<=1) { stick.held=true; }
            if (stick.held) {
                if (event.type==SWT.MouseUp) { stick.held=false; if (stick.followPointer) { stick.visible=false; } }
                final double scale=stick.held && length>stick.dead ? 1/Math.max(1,length) : 0;
                stick.dx=x*scale;
                stick.dy=y*scale;
                return true;
            }
        }
        return false;
    }

    protected boolean pinchEnabled;
    protected boolean pinching;
    private int pinchX;
    private int pinchY;

    private void touchPair(final GLCanvas canvas,final Event event) {
        int active=0;
        int x=0;
        int y=0;
        for (final Touch touch : event.touches) {
            if (touch.state==SWT.TOUCHSTATE_UP) { continue; }
            x+=touch.x;
            y+=touch.y;
            active++;
            if (active==2) { break; }
        }
        this.pinching=active==2;
        if (this.pinching) {
            final Point center=canvas.toControl(x/2,y/2);
            this.pinchX=center.x;
            this.pinchY=center.y;
        }
    }

    protected double pinchCenter(final boolean horizontal) {
        return this.plane(this.pinchX,this.pinchY,0)[horizontal?0:1];
    }

    private void handleKey(final Event event) {
        final String key;
        switch (event.keyCode) {
            case SWT.SHIFT: key=event.keyLocation==SWT.RIGHT ? "RShift":"LShift"; break;
            case SWT.KEYPAD_0: case SWT.KEYPAD_1: case SWT.KEYPAD_2: case SWT.KEYPAD_3: case SWT.KEYPAD_4:
            case SWT.KEYPAD_5: case SWT.KEYPAD_6: case SWT.KEYPAD_7: case SWT.KEYPAD_8: case SWT.KEYPAD_9:
                key="Numpad"+(event.keyCode-SWT.KEYPAD_0); break;
            case SWT.KEYPAD_ADD: key="Add"; break;
            case SWT.KEYPAD_SUBTRACT: key="Subtract"; break;
            case SWT.SPACE: key="Space"; break;
            case SWT.ESC:
                this.pointerLocked=false;
                key="Escape";
                break;
            case SWT.ARROW_UP: key="Up"; break;
            case SWT.ARROW_DOWN: key="Down"; break;
            case SWT.ARROW_LEFT: key="Left"; break;
            case SWT.ARROW_RIGHT: key="Right"; break;
            default: key=String.valueOf(Character.toLowerCase((char)event.keyCode)); break;
        }
        if (event.type==SWT.KeyDown) {
            this.lastPressedKey=key.length()==1 && Character.isDigit(key.charAt(0)) ? "Num"+key : key;
            if (this.keys.add(key)) { this.keyEdges.add(key); }
        }
        else { this.keys.remove(key); this.events.release(key); }
    }
    protected boolean key(final String name) { return this.keys.contains(name); }

    protected void activateCamera(final Piece actor,final boolean enable) {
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

    protected void track(final Piece piece, final double distance, final double elevation, final double rotation,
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

    private void follow(final double seconds) {
        final Piece piece=this.tracked.get(0);
        final double diff=Math.toRadians((this.targeted ? this.targetAngle : piece.angle)+this.angleOffset)-this.yaw;
        this.yaw+=Math.IEEEremainder(diff,2*Math.PI)*GDJoglScene.fraction(seconds,this.rotationHalf);
        this.pitch=this.lerp(this.pitch,Math.toRadians((this.followElevation ? piece.rotationY : 0)+this.elevationOffset),GDJoglScene.fraction(seconds,this.pitchHalf));
        this.focusZ=this.lerp(this.focusZ,piece.z,GDJoglScene.fraction(seconds,this.zHalf));
        final double range=piece.distance*Math.cos(this.pitch)-this.trackAhead;
        this.cameraX=piece.x-range*Math.cos(this.yaw);
        this.cameraY=piece.y-range*Math.sin(this.yaw);
        this.cameraZ=this.focusZ+this.trackOffsetZ+piece.distance*Math.sin(this.pitch);
    }

    private void skybox(final GL2 gl) {
        gl.glPushMatrix();
        gl.glTranslated(this.cameraX,-this.cameraY,this.cameraZ);
        final double r=this.far*0.4;
        gl.glScaled(r,r,r);
        gl.glDisable(GL.GL_DEPTH_TEST);
        gl.glDepthMask(false);
        for (int face=0;face<this.sky.size();face++) {
            gl.glPushMatrix();
            if (face<4) { gl.glRotated(-90*face,0,0,1); }
            else { gl.glRotated(face==4 ? 90 : -90,1,0,0); }
            gl.glBindTexture(GL.GL_TEXTURE_2D,this.textures.get(this.sky.get(face)));
            gl.glBegin(GL2.GL_QUADS);
            gl.glTexCoord2d(0,0); gl.glVertex3d(-1,1,1);
            gl.glTexCoord2d(1,0); gl.glVertex3d(1,1,1);
            gl.glTexCoord2d(1,1); gl.glVertex3d(1,1,-1);
            gl.glTexCoord2d(0,1); gl.glVertex3d(-1,1,-1);
            gl.glEnd();
            gl.glPopMatrix();
        }
        gl.glDepthMask(true);
        gl.glEnable(GL.GL_DEPTH_TEST);
        gl.glPopMatrix();
    }

    void overlay(final GL2 gl,final String file,final double x,final double y) {
        final BufferedImage image=this.images.get(file);
        final double w=image.getWidth()/2.0;
        final double h=image.getHeight()/2.0;
        gl.glBindTexture(GL.GL_TEXTURE_2D,this.textures.get(file));
        gl.glBegin(GL2.GL_QUADS);
        gl.glTexCoord2d(0,0); gl.glVertex2d(x-w,y-h);
        gl.glTexCoord2d(1,0); gl.glVertex2d(x+w,y-h);
        gl.glTexCoord2d(1,1); gl.glVertex2d(x+w,y+h);
        gl.glTexCoord2d(0,1); gl.glVertex2d(x-w,y+h);
        gl.glEnd();
    }

    protected double pointerOnLayerX() { return this.pointerX*this.width/(double)this.screenWidth; }
    protected double pointerOnLayerY() { return this.pointerY*this.height/(double)this.screenHeight; }

    private void transitionOverlay(final GL2 gl) {
        if (this.activeFilters.isEmpty()) { return; }
        double intensity=0;
        double dark=0;
        int scale=1;
        for (final String name : this.activeFilters) {
            final double[] values=this.filters.get(name);
            if (values[0]>0) { intensity=values[0]; scale=Math.max(1,(int)values[1]); }
            dark+=values[2];
        }
        final int w=(this.screenWidth+scale-1)/scale;
        final int h=(this.screenHeight+scale-1)/scale;
        if (this.noise.capacity()<4*w*h) { this.noise=ByteBuffer.allocateDirect(4*w*h); }
        this.noise.clear();
        final int alpha=(int)(255*Math.min(1,0.65*intensity+0.1*dark));
        final ThreadLocalRandom random=ThreadLocalRandom.current();
        for (int i=0;i<w*h;i++) {
            final byte level=(byte)(random.nextInt(256)*intensity/(1+dark*0.25));
            this.noise.put(level).put(level).put(level).put((byte)alpha);
        }
        this.noise.flip();
        gl.glDisable(GL.GL_TEXTURE_2D);
        gl.glWindowPos2i(0,0);
        gl.glPixelZoom(scale,scale);
        gl.glDrawPixels(w,h,GL.GL_RGBA,GL.GL_UNSIGNED_BYTE,this.noise);
        gl.glPixelZoom(1,1);
        gl.glEnable(GL.GL_TEXTURE_2D);
    }

    private void controls(final GL2 gl) {
        gl.glMatrixMode(GL2.GL_PROJECTION);
        gl.glLoadIdentity();
        gl.glOrtho(0,this.width,this.height,0,-1,1);
        gl.glMatrixMode(GL2.GL_MODELVIEW);
        gl.glLoadIdentity();
        gl.glDisable(GL.GL_DEPTH_TEST);
        gl.glDisable(GL2.GL_LIGHTING);
        gl.glEnable(GL.GL_TEXTURE_2D);
        gl.glEnable(GL.GL_BLEND);
        if (this.hasReticle) {
            gl.glDisable(GL.GL_TEXTURE_2D);
            gl.glColor3fv(this.reticleColor,0);
            gl.glPushMatrix();
            gl.glTranslated(this.followsCursor ? this.pointerOnLayerX() : this.reticleX,this.followsCursor ? this.pointerOnLayerY() : this.reticleY,0);
            final double zoom=this.overlayZoom(this.reticleLayer);
            gl.glScaled(zoom,zoom,1);
            for (int axis=0;axis<4;axis++) {
                gl.glRecti(3,-1,11,1);
                gl.glRotated(90,0,0,1);
            }
            gl.glPopMatrix();
            gl.glEnable(GL.GL_TEXTURE_2D);
        }
        gl.glColor4f(1,1,1,1);
        for (final Particle particle : this.particles) {
            final int[] pos=this.project(particle.x,particle.y,particle.z);
            final float progress=(float)(particle.age/particle.life);
            final float[] start=particle.emitter.startColor;
            final float[] end=particle.emitter.endColor;
            gl.glColor4f(start[0]+progress*(end[0]-start[0]),start[1]+progress*(end[1]-start[1]),
                    start[2]+progress*(end[2]-start[2]),1-progress);
            this.overlay(gl,particle.emitter.image,pos[0]*this.width/(double)this.screenWidth,pos[1]*this.height/(double)this.screenHeight);
        }
        gl.glColor4f(1,1,1,1);
        for (final Button button : this.buttons) { if (button.visible && this.visibleLayer(button.layer)) { this.drawButton(gl,button); } }
        this.renderLabels(gl);
        this.overlays.draw(this,gl,this.textures,this.images);
        this.widgets.draw(gl,this.textures,this.images);
        this.tweens.drawLabels(gl,this.textures);
        for (final GDScenePrompt prompt : this.prompts.values()) { prompt.draw(gl,this.textures,this.images); }
        this.transitionOverlay(gl);
        for (final Stick stick : this.sticks) {
            if (!stick.visible || !this.visibleLayer(stick.layer)) { continue; }
            this.overlay(gl,stick.base,stick.x,stick.y);
            this.overlay(gl,stick.thumb,stick.x+stick.dx*48,stick.y+stick.dy*48);
        }
        for (final GDChoiceDialog dialog : this.dialogs) {
            if (this.visibleLayer(dialog.layer)) { this.overlay(gl,dialog.name,dialog.x+dialog.width/2.0,dialog.y+dialog.height/2.0); }
        }
        gl.glDisable(GL.GL_BLEND);
        gl.glDisable(GL.GL_TEXTURE_2D);
        gl.glEnable(GL.GL_DEPTH_TEST);
    }

    protected void add(final Piece piece) { this.pieces.add(piece); }
    protected void fitModel(final Piece piece) throws Exception {
        if (!this.meshes.containsKey(piece.asset)) { this.meshes.put(piece.asset,new GDGlbMesh(piece.asset)); }
        final GDGlbMesh mesh=this.meshes.get(piece.asset);
        final boolean side=Math.abs(Math.IEEEremainder(piece.modelRotationX,180))==90;
        final boolean swap=Math.abs(Math.IEEEremainder(piece.modelRotationZ,180))==90;
        final double height=side ? mesh.depth : mesh.height;
        final double depth=side ? mesh.height : mesh.depth;
        final double worldX=swap ? height : mesh.width;
        final double worldY=swap ? mesh.width : height;
        if (worldX<=0 || worldY<=0 || depth<=0) { return; }
        final double scale=Math.min(piece.width/worldX,Math.min(piece.height/worldY,piece.depth/depth));
        piece.width=scale*worldX;
        piece.height=scale*worldY;
        piece.depth=scale*depth;
    }
    protected void start() {}
    protected void dragged(final Piece piece) {}
    protected void dropped(final Piece piece) {}
    protected void completed(final Piece piece, final String key) {}

    protected void camera(final Piece piece) {
        piece.eyeSource=true;
        this.cameraX=GDJoglScene.centerX(piece);
        this.cameraY=GDJoglScene.centerY(piece);
        this.cameraZ=piece.z;
        this.initialCameraX=this.cameraX;
        this.initialCameraY=this.cameraY;
        this.yaw=Math.toRadians(piece.angle);
        this.pitch=Math.toRadians(piece.rotationY);
    }

    protected static double randomStep(final double low, final double high, final double step) {
        if (high<=low || step<=0) { return low; }
        return low + step*ThreadLocalRandom.current().nextInt(1+(int)Math.floor((high-low)/step));
    }

    protected void sound(final String file, final double volume, final double pitchFactor) {
        if (Boolean.getBoolean("allbinary.test.mute")) { return; }
        try (final AudioInputStream input=AudioSystem.getAudioInputStream(new ByteArrayInputStream(GDGlbMesh.bytes(file)))) {
            final Clip clip=AudioSystem.getClip();
            clip.open(input);
            clip.addLineListener(event -> {
                if (LineEvent.Type.STOP.equals(event.getType())) { clip.close(); }
            });
            if (clip.isControlSupported(FloatControl.Type.MASTER_GAIN)) {
                final FloatControl gain=(FloatControl)clip.getControl(FloatControl.Type.MASTER_GAIN);
                gain.setValue((float)Math.max(gain.getMinimum(),Math.min(gain.getMaximum(),20*Math.log10(volume/100))));
            }
            if (clip.isControlSupported(FloatControl.Type.SAMPLE_RATE)) {
                final FloatControl rate=(FloatControl)clip.getControl(FloatControl.Type.SAMPLE_RATE);
                rate.setValue((float)Math.max(rate.getMinimum(),Math.min(rate.getMaximum(),rate.getValue()*pitchFactor)));
            }
            clip.start();
        } catch (final Exception error) {
            System.err.println("Could not play " + file + " " + error);
        }
    }

    private double focal() { return this.screenHeight/(2*Math.tan(Math.toRadians(this.fov)/2)); }

    public int[] project(final double x, final double y, final double z) {
        final double dx=x-this.cameraX;
        final double dy=y-this.cameraY;
        final double dz=z-this.cameraZ;
        final double lateral=-dx*Math.sin(this.yaw)+dy*Math.cos(this.yaw);
        final double forward=dx*Math.cos(this.yaw)+dy*Math.sin(this.yaw);
        final double down=-forward*Math.sin(this.pitch)-dz*Math.cos(this.pitch);
        final double distance=forward*Math.cos(this.pitch)-dz*Math.sin(this.pitch);
        return new int[]{(int)Math.round(this.screenWidth/2.0+lateral*this.focal()/distance),
                (int)Math.round(this.screenHeight/2.0+down*this.focal()/distance)};
    }

    protected boolean cursorRay(final String name,final double length) {
        final double dx=(this.pointerX-this.screenWidth/2.0)/this.focal();
        final double dy=(this.pointerY-this.screenHeight/2.0)/this.focal();
        final double horizontal=Math.cos(this.pitch)-dy*Math.sin(this.pitch);
        final double scale=1/Math.sqrt(1+dx*dx+dy*dy);
        return GDSceneCharacter3D.cast(this,name,new double[]{this.cameraX,this.cameraY,this.cameraZ},
                new double[]{scale*(horizontal*Math.cos(this.yaw)-dx*Math.sin(this.yaw)),
                        scale*(horizontal*Math.sin(this.yaw)+dx*Math.cos(this.yaw)),
                        -scale*(Math.sin(this.pitch)+dy*Math.cos(this.pitch))},length);
    }
    protected double overlayCoordinate(final Piece piece,final boolean horizontal,final double offset) {
        final int[] point=this.project(GDJoglScene.centerX(piece),GDJoglScene.centerY(piece),piece.z+piece.depth+offset);
        return horizontal ? point[0]*this.width/(double)this.screenWidth : point[1]*this.height/(double)this.screenHeight;
    }
    protected boolean inView(final Piece piece) {
        final int[] point=this.project(GDJoglScene.centerX(piece),GDJoglScene.centerY(piece),piece.centerZ());
        return point[0]>=0 && point[0]<this.screenWidth && point[1]>=0 && point[1]<this.screenHeight;
    }
    private double[] plane(final int x, final int y, final double z) {
        final double a=(x-this.screenWidth/2.0)/this.focal();
        final double b=(y-this.screenHeight/2.0)/this.focal();
        final double length=(this.cameraZ-z)/(Math.sin(this.pitch)+b*Math.cos(this.pitch));
        final double forward=Math.cos(this.pitch)-b*Math.sin(this.pitch);
        return new double[]{this.cameraX+length*(forward*Math.cos(this.yaw)-a*Math.sin(this.yaw)),
                this.cameraY+length*(forward*Math.sin(this.yaw)+a*Math.cos(this.yaw))};
    }

    private void pointer(final Event event) {
        if (event.type==SWT.MouseMove && (this.pressed || this.pointerLocked)) {
            this.deltaX+=event.x-this.pointerX;
            this.deltaY+=event.y-this.pointerY;
        }
        if (event.type==SWT.MouseDown && event.button==3) { this.rightHeld=true; }
        if (event.type==SWT.MouseUp && event.button==3) { this.releasedRight=true; this.rightHeld=false; }
        this.pointerX=event.x;
        this.pointerY=event.y;
        if (this.hitButton()>=0) { this.deltaX=0; this.deltaY=0; }
        if (event.type==SWT.MouseDown && event.button==1) {
            this.pressed=true;
            this.justPressed=true;
            this.pressedButton=this.hitButton();
        } else if (event.type==SWT.MouseUp && event.button==1) {
            this.pressed=false;
            this.releasedLeft=true;
            if (this.pressedButton>=0 && this.hitButton()==this.pressedButton) {
                final Button chosen=this.buttons.get(this.pressedButton);
                if (!chosen.checked.isEmpty()) {
                    this.tool(chosen.name,this.tool(chosen.name).equals(chosen.animation) ? "None" : chosen.animation);
                }
                this.clickName=chosen.name;
                if (this.slotBindings.containsKey(chosen)) { this.clickedSlot=this.pressedButton; }
                this.clickFlipped=chosen.flippedX;
                this.placements.choose(chosen);
                this.clicked(this.buttons.get(this.pressedButton));
            }
            for (final GDChoiceDialog dialog : this.dialogs) {
                if (this.visibleLayer(dialog.layer)) {
                    dialog.release(event.x*this.width/(double)this.screenWidth,event.y*this.height/(double)this.screenHeight);
                }
            }
            this.pressedButton=-1;
        }
        if (this.stickInput(event)) { return; }
        if (event.type==SWT.MouseDown && event.button==1) {
            final double[] ground=this.plane(event.x,event.y,0);
            for (int i=this.pieces.size()-1;i>=0;i--) {
                final Piece piece=this.pieces.get(i);
                if (!piece.draggable) { continue; }
                final double[] hit=this.plane(event.x,event.y,piece.z+piece.depth/2);
                if (Math.abs(hit[0]-piece.x)>piece.width/2 || Math.abs(hit[1]-piece.y)>piece.height/2) { continue; }
                this.selected=i;
                this.grabX=piece.x-ground[0];
                this.grabY=piece.y-ground[1];
                this.drags++;
                this.dragged(piece);
                break;
            }
        } else if (this.selected>=0 && (event.type==SWT.MouseMove || event.type==SWT.MouseUp)) {
            final Piece piece=this.pieces.get(this.selected);
            final double[] ground=this.plane(event.x,event.y,0);
            piece.move(ground[0]+this.grabX,ground[1]+this.grabY);
            if (event.type==SWT.MouseUp && event.button==1) {
                this.dropped(piece);
                this.drops++;
                this.selected=-1;
            }
        }
    }

    private void update() {
        final long now=System.nanoTime();
        final double seconds=this.previous==0 ? 0 : this.clockScale*Math.min(0.1,(now-this.previous)*1.0e-9);
        if (this.restartAt>=0 && this.elapsed>=this.restartAt) { this.restart(); }
        this.picked.clear();
        this.previous=now;
        if (this.spheres.active || !this.markers.isEmpty() || !this.templates.isEmpty() || !this.navigation.isEmpty()) {
            final double[] cursor=this.plane(this.pointerX,this.pointerY,0);
            this.cursorX=cursor[0];
            this.cursorY=cursor[1];
        }
        this.selection.clear();
        this.elapsed+=seconds;
        if (this.overlays.enabled) {
            for (final Piece piece : this.pieces) { piece.advanceScale(seconds); piece.advanceValue(seconds); }
        }
        this.motion(seconds);
        this.events.update();
        this.tweens.advance(seconds);
        this.placements.begin();
        this.resumeDue();
        if (this.clickedSlot>=0) {
            final Button button=this.buttons.get(this.clickedSlot);
            this.selection.put(button.name,this.slotBindings.get(button));
        }
        for (final GDScenePrompt prompt : this.prompts.values()) { prompt.begin(); }
        this.frame(seconds);
        this.widgets.update(seconds);
        this.placements.release();
        this.clickedSlot=-1;
        this.wheel=0;
        this.keyEdges.clear();
        this.triggered.retainAll(this.events.visited);
        this.events.released.clear();
        this.firstFrame=false;
        this.smoothFollow(seconds);
        this.clickName="";
        this.justPressed=false;
        this.releasedLeft=false;
        this.releasedRight=false;
        this.deltaX=0;
        this.deltaY=0;
        for (final GDChoiceDialog dialog : this.dialogs) { dialog.choice=-1; }
        if (!this.tracked.isEmpty()) { this.follow(seconds); }
        for (final Piece piece : this.pieces) {
            if (piece.angleDuration>0) {
                final double progress=Math.min(1,(this.elapsed-piece.angleStart)/piece.angleDuration);
                piece.angle=this.lerp(piece.angleFrom,piece.angleTo,progress);
                if (progress==1) { piece.angleDuration=0; }
            }
            if (piece.tween.isEmpty()) { continue; }
            final double t=piece.duration<=0 ? 1 : Math.min(1,(now-piece.began)*1.0e-9/piece.duration);
            final double weight="easeInCubic".equals(piece.easing) ? t*t*t : "easeOutQuad".equals(piece.easing) ? t*(2-t) : "easeInQuad".equals(piece.easing) ? t*t : t;
            piece.z=piece.startZ+(piece.targetZ-piece.startZ)*weight;
            if (t==1) {
                final String key=piece.tween;
                piece.tween="";
                this.completed(piece,key);
            }
        }
    }

    private GDJoglScene current=this;
    protected int pendingScene=-1;
    private final ArrayList<GDJoglScene> pausedScenes=new ArrayList<>();
    private boolean saveScene;
    private boolean restoreScene;
    protected void pushScene(final int scene) {
        this.saveScene=true;
        this.pendingScene=scene;
    }
    protected void popScene() { this.restoreScene=true; }
    protected GDJoglScene nextScene(final int index) throws Exception { throw new IllegalArgumentException("Unknown scene "+index); }

    private void prepareScene() {
        if (this.overlays.enabled) {
            for (final Piece type : this.templates.values()) { this.templateDefaults.put(type,new HashMap<>(type.variables)); }
        }
        for (final Piece piece : this.pieces) {
            if (piece.sphere && piece.pushable) {
                this.spheres.active=true;
                piece.centerAtOrigin=true;
            }
        }
        if (!this.cameraConfigured) { this.cameraPose(this.width/2.0,this.height/2.0,this.height/(2*Math.tan(Math.toRadians(this.fov)/2)),0,0); }
        this.start();
        this.initialCameraX=this.cameraX;
        this.initialCameraY=this.cameraY;
        this.buttons.sort((a,b) -> Integer.compare(a.order,b.order));
        for (final GDSceneLabel label : this.labels.values()) { this.originalText.put(label.name,label.text); }
        for (final Button button : this.buttons) { this.buttonVisibility.put(button,button.visible); }
        this.events.save();
    }

    public void open() {
        this.prepareScene();
        final Display display=new Display();
        try {
            final Shell shell=new Shell(display);
            shell.setText(this.title);
            shell.setLayout(new FillLayout());
            final GLCapabilities caps=new GLCapabilities(GLProfile.get(GLProfile.GL2));
            caps.setDepthBits(24);
            final GLCanvas canvas=GLCanvas.create(shell,SWT.NO_BACKGROUND,caps,new DefaultGLCapabilitiesChooser());
            canvas.setData(this);
            canvas.addGLEventListener(this);
            canvas.addListener(SWT.MouseDown,event -> this.current.pointer(event));
            canvas.addListener(SWT.MouseMove,event -> this.current.pointer(event));
            canvas.addListener(SWT.MouseUp,event -> this.current.pointer(event));
            canvas.addListener(SWT.MouseWheel,event -> this.current.wheel+=event.count);
            shell.setSize(shell.computeSize(this.width,this.height));
            canvas.addListener(SWT.KeyDown,event -> this.current.handleKey(event));
            canvas.addListener(SWT.KeyUp,event -> this.current.handleKey(event));
            if (this.pinchEnabled && display.getTouchEnabled()) {
                canvas.setTouchEnabled(true);
                canvas.addListener(SWT.Touch,event -> this.touchPair(canvas,event));
            }
            canvas.addListener(SWT.FocusOut,event -> { this.current.keys.clear(); this.current.pinching=false; });
            shell.open();
            canvas.setFocus();
            long next=System.nanoTime();
            while (!shell.isDisposed()) {
                if (!display.readAndDispatch()) { LockSupport.parkNanos(1_000_000L); }
                final long now=System.nanoTime();
                if (!canvas.isDisposed() && now>=next) {
                    if (shell.getFullScreen()!=this.current.fullscreen) { shell.setFullScreen(this.current.fullscreen); }
                    canvas.display();
                    next=now+16_666_667L;
                }
            }
        } finally { display.dispose(); }
    }

    @Override public void init(final GLAutoDrawable drawable) {
        final GL2 gl=drawable.getGL().getGL2();
        System.out.println("JOGL " + gl.glGetString(GL.GL_RENDERER) + " " + gl.glGetString(GL.GL_VERSION));
        gl.glEnable(GL.GL_DEPTH_TEST);
        gl.glEnable(GL2.GL_NORMALIZE);
        gl.glClearColor(this.background[0],this.background[1],this.background[2],1);
        try {
            for (final Piece piece : this.pieces) {
                if (piece.model) {
                    if (!this.meshes.containsKey(piece.asset)) { this.meshes.put(piece.asset,new GDGlbMesh(piece.asset)); }
                    for (final GDSceneTurret joint : piece.turrets) {
                        for (final String asset : new String[]{joint.top,joint.barrel}) {
                            if (!this.meshes.containsKey(asset)) { this.meshes.put(asset,new GDGlbMesh(asset)); }
                        }
                    }
                }
            }
            final HashSet<String> assets=new HashSet<>(this.sky);
            this.overlays.collect(assets,this.images);
            this.widgets.collect(assets,this.images);
            this.tweens.collect(assets,this.images);
            for (final GDScenePrompt prompt : this.prompts.values()) { prompt.collect(assets,this.images); }
            for (final Piece piece : this.templates.values()) {
                this.hasProjectileBodies|=piece.bullet;
                if (!piece.model) { assets.add(piece.asset); }
                else if (!this.meshes.containsKey(piece.asset)) { this.meshes.put(piece.asset,new GDGlbMesh(piece.asset)); }
            }
            if (!this.backdrop.isEmpty()) { assets.add(this.backdrop); }
            for (final GDSceneTerrain terrain : this.terrains) { terrain.collect(assets); }
            for (final Button button : this.buttons) {
                assets.add(button.image);
                if (!button.checked.isEmpty()) { assets.add(button.checked); }
                if (!button.hover.isEmpty()) { assets.add(button.hover); }
                if (!button.pressedImage.isEmpty()) { assets.add(button.pressedImage); }
            }
            for (final GDSceneLabel label : this.labels.values()) { assets.add(label.name); this.images.put(label.name,label.bitmap); }
            for (final Marker marker : this.markers.values()) { assets.addAll(marker.frames.values()); }
            for (final Piece piece : this.pieces) {
                if (!piece.model) { assets.add(piece.asset); }
                if (!piece.topTexture.isEmpty()) { assets.add(piece.topTexture); }
                if (!piece.leftTexture.isEmpty()) { assets.add(piece.leftTexture); }
                if (!piece.rightTexture.isEmpty()) { assets.add(piece.rightTexture); }
            }
            for (final Stick stick : this.sticks) {
                assets.add(stick.base);
                assets.add(stick.thumb);
            }
            for (final Emitter emitter : this.emitters.values()) { assets.add(emitter.image); }
            for (final GDChoiceDialog dialog : this.dialogs) { assets.add(dialog.name); this.images.put(dialog.name,dialog.image); }
            if (assets.contains("")) {
                final BufferedImage neutral=new BufferedImage(1,1,BufferedImage.TYPE_INT_ARGB);
                neutral.setRGB(0,0,0xffffffff);
                this.images.put("",neutral);
            }
            for (final String file : assets) {
                if (!this.textures.containsKey(file)) {
                    final BufferedImage image=this.images.containsKey(file) ? this.images.get(file) : ImageIO.read(new ByteArrayInputStream(GDGlbMesh.bytes(file)));
                    if (image==null) { throw new IOException(file); }
                    this.images.put(file,image);
                    final ByteBuffer rgba=ByteBuffer.allocateDirect(image.getWidth()*image.getHeight()*4);
                    for (int y=0;y<image.getHeight();y++) {
                        for (int x=0;x<image.getWidth();x++) {
                            final int color=image.getRGB(x,y);
                            rgba.put((byte)(color>>16)).put((byte)(color>>8)).put((byte)color).put((byte)(color>>24));
                        }
                    }
                    rgba.rewind();
                    final int[] id=new int[1];
                    gl.glGenTextures(1,id,0);
                    this.textures.put(file,id[0]);
                    gl.glBindTexture(GL.GL_TEXTURE_2D,id[0]);
                    if (this.sky.contains(file)) {
                        gl.glTexParameteri(GL.GL_TEXTURE_2D,GL.GL_TEXTURE_WRAP_S,GL.GL_CLAMP_TO_EDGE);
                        gl.glTexParameteri(GL.GL_TEXTURE_2D,GL.GL_TEXTURE_WRAP_T,GL.GL_CLAMP_TO_EDGE);
                    }
                    gl.glTexParameteri(GL.GL_TEXTURE_2D,GL.GL_TEXTURE_MIN_FILTER,GL.GL_LINEAR);
                    gl.glTexParameteri(GL.GL_TEXTURE_2D,GL.GL_TEXTURE_MAG_FILTER,GL.GL_LINEAR);
                    gl.glTexImage2D(GL.GL_TEXTURE_2D,0,GL.GL_RGBA,image.getWidth(),image.getHeight(),0,GL.GL_RGBA,GL.GL_UNSIGNED_BYTE,rgba);
                }
            }
            for (final Marker marker : this.markers.values()) {
                final BufferedImage image=this.images.get(marker.frames.get(marker.animation));
                marker.width=image.getWidth();
                marker.height=image.getHeight();
            }
            if (this.litBoxes) { this.lighting.initialize(gl,this.pieces,this.ambient); }
        } catch (final Exception failure) { throw new IllegalStateException(failure); }
    }

    @Override public void reshape(final GLAutoDrawable drawable, final int x, final int y, final int w, final int h) {
        if (this.current!=this) { this.current.reshape(drawable,x,y,w,h); return; }
        this.screenWidth=Math.max(1,w);
        this.screenHeight=Math.max(1,h);
        drawable.getGL().glViewport(0,0,this.screenWidth,this.screenHeight);
    }

    @Override public void display(final GLAutoDrawable drawable) {
        if (this.current.restoreScene && this.pausedScenes.isEmpty()) { this.current.restoreScene=false; }
        if (this.current.pendingScene>=0 || this.current.restoreScene) {
            final GDJoglScene previous=this.current;
            try {
                final GDJoglScene next;
                if (previous.restoreScene) {
                    next=this.pausedScenes.remove(this.pausedScenes.size()-1);
                    next.previous=System.nanoTime();
                } else {
                    next=previous.nextScene(previous.pendingScene);
                    previous.placements.transfer(next);
                    next.prepareScene();
                }
                if (previous.saveScene) {
                    previous.pendingScene=-1;
                    previous.saveScene=false;
                    previous.keys.clear();
                    this.pausedScenes.add(previous);
                }
                previous.releaseScene(drawable);
                next.init(drawable);
                next.reshape(drawable,0,0,previous.screenWidth,previous.screenHeight);
                this.current=next;
                ((GLCanvas)drawable).setData(next);
            } catch (final Exception error) { throw new IllegalStateException("Opening layout "+previous.pendingScene,error); }
        }
        this.current.render(drawable);
    }

    private void render(final GLAutoDrawable drawable) {
        this.update();
        final GL2 gl=drawable.getGL().getGL2();
        gl.glClear(GL.GL_COLOR_BUFFER_BIT | GL.GL_DEPTH_BUFFER_BIT);
        if (!this.backdrop.isEmpty()) { this.backdrop(gl); }
        gl.glMatrixMode(GL2.GL_PROJECTION);
        gl.glLoadIdentity();
        this.glu.gluPerspective(this.fov/this.overlayZoom(""),(double)this.screenWidth/this.screenHeight,this.near,this.far);
        gl.glMatrixMode(GL2.GL_MODELVIEW);
        gl.glLoadIdentity();
        final double c=Math.cos(this.pitch);
        final double s=Math.sin(this.pitch);
        final double a=Math.cos(this.yaw);
        final double b=Math.sin(this.yaw);
        if (this.cameraRoll!=0) { gl.glRotated(this.cameraRoll,0,0,1); }
        if (this.elapsed<this.shakeUntil) {
            gl.glTranslated(this.shakeX*Math.sin(97*this.elapsed),this.shakeY*Math.sin(127*this.elapsed),0);
            gl.glRotated(this.shakeAmplitude*Math.sin(this.elapsed*this.shakeFrequency*2*Math.PI),0,0,1);
        }
        this.glu.gluLookAt(this.cameraX,-this.cameraY,this.cameraZ,this.cameraX+a*c,-this.cameraY-b*c,this.cameraZ-s,a*s,-b*s,c);
        gl.glDisable(GL2.GL_LIGHTING);
        gl.glEnable(GL.GL_TEXTURE_2D);
        gl.glEnable(GL.GL_BLEND);
        gl.glBlendFunc(GL.GL_SRC_ALPHA,GL.GL_ONE_MINUS_SRC_ALPHA);
        gl.glColor4f(1,1,1,1);
        if (!this.sky.isEmpty()) { this.skybox(gl); }
        if (this.litBoxes) {
            this.lighting.begin(gl,this.lamps,this.fogNear,this.linearFog ? this.fogFar : 0,this.fogColor,this.exponentialFog ? (float)this.fogDensity : 0);
        }
        if (this.exponentialFog && this.fogDensity>0) {
            gl.glEnable(GL2.GL_FOG);
            gl.glFogi(GL2.GL_FOG_MODE,GL2.GL_EXP2);
            gl.glFogf(GL2.GL_FOG_DENSITY,(float)this.fogDensity);
            gl.glFogfv(GL2.GL_FOG_COLOR,new float[]{this.fogColor[0],this.fogColor[1],this.fogColor[2],1},0);
        } else if (this.linearFog && this.fogFar>this.fogNear) {
            gl.glEnable(GL2.GL_FOG);
            gl.glFogi(GL2.GL_FOG_MODE,GL.GL_LINEAR);
            gl.glFogf(GL2.GL_FOG_START,this.fogNear);
            gl.glFogf(GL2.GL_FOG_END,this.fogFar);
            gl.glFogfv(GL2.GL_FOG_COLOR,new float[]{this.fogColor[0],this.fogColor[1],this.fogColor[2],1},0);
        }
        for (final GDSceneTerrain terrain : this.terrains) { terrain.draw(gl,this.textures); }
        this.fields.draw(gl);
        this.vegetation.draw(gl);
        for (final GDSceneWater surface : this.water) { surface.draw(gl,this.elapsed); }
        gl.glEnable(GL2.GL_ALPHA_TEST);
        gl.glAlphaFunc(GL2.GL_GREATER,0);
        for (int pass=0;pass<2;pass++) {
        gl.glDepthMask(pass==0);
        for (final Piece p : this.pieces) {
            if (p.model || !p.hasFace || !p.visible || this.atEye(p) || !this.visibleLayer(p.layer) || p.transparent!=(pass==1)) { continue; }
            if (this.litBoxes || p.solid) { this.cube(gl,p); continue; }
            final BufferedImage image=this.images.get(p.asset);
            final double u=p.repeat ? p.width/(image.getWidth()*p.tileScale) : 1;
            final double v=p.repeat ? p.height/(image.getHeight()*p.tileScale) : 1;
            gl.glBindTexture(GL.GL_TEXTURE_2D,this.textures.get(p.asset));
            gl.glPushMatrix();
            gl.glTranslated(p.x,-p.y,p.z+p.depth);
            gl.glRotated(-p.angle,0,0,1);
            gl.glTranslated(-p.originX,p.originY,0);
            gl.glBegin(GL2.GL_QUADS);
            gl.glTexCoord2d(0,0); gl.glVertex3d(0,0,0);
            gl.glTexCoord2d(u,0); gl.glVertex3d(p.width,0,0);
            gl.glTexCoord2d(u,v); gl.glVertex3d(p.width,-p.height,0);
            gl.glTexCoord2d(0,v); gl.glVertex3d(0,-p.height,0);
            gl.glEnd();
            gl.glPopMatrix();
        }
        }
        gl.glDepthMask(true);
        gl.glDisable(GL2.GL_ALPHA_TEST);
        for (final Marker marker : this.markers.values()) { this.drawMarker(gl,marker); }
        gl.glDisable(GL.GL_BLEND);
        gl.glDisable(GL.GL_TEXTURE_2D);
        if (this.litBoxes) { this.lighting.untextured(gl); }
        gl.glEnable(GL2.GL_LIGHTING);
        gl.glEnable(GL2.GL_COLOR_MATERIAL);
        gl.glEnable(GL2.GL_LIGHT0);
        // Vertex colors are already in display space. Scale light contributions in the same space.
        final float indirect=(float)Math.pow(this.ambient,1.0/2.2);
        final float diffuse=(float)Math.pow(this.ambient+this.direct,1.0/2.2)-indirect;
        gl.glLightModelfv(GL2.GL_LIGHT_MODEL_AMBIENT,new float[]{indirect,indirect,indirect,1},0);
        gl.glLightfv(GL2.GL_LIGHT0,GL2.GL_DIFFUSE,new float[]{diffuse,diffuse,diffuse,1},0);
        gl.glLightfv(GL2.GL_LIGHT0,GL2.GL_POSITION,this.sunlight,0);
        gl.glEnableClientState(GL2.GL_VERTEX_ARRAY);
        gl.glEnableClientState(GL2.GL_NORMAL_ARRAY);
        this.renderModels(gl,false);
        this.renderModels(gl,true);
        if (this.litBoxes) { this.lighting.ambient(gl,(float)this.ambient); }
        gl.glDisable(GL2.GL_FOG);
        if (this.litBoxes) { gl.glUseProgram(0); }
        gl.glDisableClientState(GL2.GL_NORMAL_ARRAY);
        gl.glDisableClientState(GL2.GL_VERTEX_ARRAY);
        if (this.hasReticle || !this.sticks.isEmpty() || !this.buttons.isEmpty() || !this.labels.isEmpty() || !this.dialogs.isEmpty() || !this.particles.isEmpty()) { this.controls(gl); }
        this.frames++;
    }

    private void renderModels(final GL2 gl,final boolean overlay) {
        boolean started=false;
        for (final Piece p : this.pieces) {
            if (!p.model || !p.visible || this.atEye(p) || (p.overlayFov>0)!=overlay) { continue; }
            final GDGlbMesh mesh=this.meshes.get(p.asset);
            if (overlay && !started) {
                started=true;
                gl.glDisable(GL2.GL_FOG);
                if (this.litBoxes) { this.lighting.overlay(gl,(float)p.overlayAmbient); }
                gl.glClear(GL.GL_DEPTH_BUFFER_BIT);
                gl.glMatrixMode(GL2.GL_PROJECTION);
                gl.glPushMatrix();
                gl.glLoadIdentity();
                this.glu.gluPerspective(p.overlayFov,(double)this.screenWidth/this.screenHeight,this.near,this.far);
                gl.glMatrixMode(GL2.GL_MODELVIEW);
                gl.glPushMatrix();
                gl.glLoadIdentity();
                final double distance=this.height/(2*Math.tan(Math.toRadians(p.overlayFov/2))*this.overlayZoom(p.layer));
                gl.glTranslated(-this.width/2.0,this.height/2.0,-distance);
            }
            gl.glPushMatrix();
            gl.glTranslated(p.x,-p.y,p.centeredZ ? p.z-p.depth/2 : p.z);
            if (p.shakeUntil>this.elapsed) { gl.glRotated(4*Math.sin(380*this.elapsed),0,0,1); }
            gl.glRotated(-p.angle,0,0,1);
            gl.glRotated(p.rotationY,0,1,0);
            gl.glRotated(p.rotationX,1,0,0);
            if (!p.turrets.isEmpty()) {
                p.turrets.get(0).draw(gl,this.lighting,this.meshes);
                gl.glPopMatrix();
                continue;
            }
            gl.glRotated(p.modelRotationZ,0,0,1);
            if (mesh.width==0 || mesh.height==0 || mesh.depth==0) {
                final boolean side=Math.abs(Math.IEEEremainder(p.modelRotationX,180))==90;
                final boolean turn=Math.abs(Math.IEEEremainder(p.modelRotationZ,180))==90;
                final double horizontal=turn?p.height:p.width;
                final double vertical=turn?p.width:p.height;
                gl.glRotated(p.modelRotationX,1,0,0);
                final double sx=mesh.width>0?horizontal/mesh.width:1;
                final double sy=mesh.height>0?(side?p.depth:vertical)/mesh.height:1;
                final double sz=mesh.depth>0?(side?vertical:p.depth)/mesh.depth:1;
                gl.glScaled(sx,sy,sz);
            } else if (p.modelRotationX!=0) {
                gl.glRotated(p.modelRotationX,1,0,0);
                final boolean quarterTurn=Math.abs(Math.IEEEremainder(p.modelRotationZ,180))==90;
                gl.glScaled((quarterTurn?p.height:p.width)/mesh.width,p.depth/mesh.height,(quarterTurn?p.width:p.height)/mesh.depth);
            } else if (p.distance>0) {
                final double ratio=Math.min(p.width/mesh.width,Math.min(p.height/mesh.height,p.depth/mesh.depth));
                gl.glScaled(ratio,ratio,ratio);
            } else {
                gl.glScaled(p.width/mesh.width,p.height/mesh.height,p.depth/mesh.depth);
            }
            mesh.draw(gl,this.lighting,p.tint);
            gl.glPopMatrix();
        }
        if (started) {
            gl.glPopMatrix();
            gl.glMatrixMode(GL2.GL_PROJECTION);
            gl.glPopMatrix();
            gl.glMatrixMode(GL2.GL_MODELVIEW);
        }
    }

    @Override public void dispose(final GLAutoDrawable drawable) {
        this.current.releaseScene(drawable);
    }
    private void releaseScene(final GLAutoDrawable drawable) {
        for (final GDGlbMesh mesh : this.meshes.values()) { mesh.dispose(drawable.getGL().getGL2()); }
        this.meshes.clear();
        this.lighting.dispose(drawable.getGL().getGL2());
        for (final Integer id : this.textures.values()) {
            drawable.getGL().glDeleteTextures(1,new int[]{id},0);
        }
        this.textures.clear();
    }
}
