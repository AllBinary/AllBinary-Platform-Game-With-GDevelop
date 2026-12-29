package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;

/** Shared generated body state for Scene3D renderers and collision resolution. */
public class GDSceneBody {
    static class ControllerShape {
        double surface(final float[] samples, final int at, final int stride, final double x, final double y) {
            final float right=samples[at+1];
            final float below=samples[at+stride];
            if (x+y<=1) {
                final float origin=samples[at];
                return origin+x*(right-origin)+y*(below-origin);
            }
            final float far=samples[at+stride+1];
            return far+(1-x)*(below-far)+(1-y)*(right-far);
        }

        boolean intersects(final GDSceneBody actor, final GDSceneBody obstacle, final boolean approximate) {
            return approximate;
        }

        boolean supports(final GDSceneBody actor, final GDSceneBody obstacle,
                final double surface, final boolean ceiling) {
            // Called only after the controller has established a vertical crossing.
            return true;
        }
    }
    static final ControllerShape DEFAULT_SHAPE = new ControllerShape();
    ControllerShape controllerShape = GDSceneBody.DEFAULT_SHAPE;
    boolean characterBody;
    final ArrayList<GDSceneBody> characterContacts = new ArrayList<>();

    void characterContact(final GDSceneBody other) {
        if (!this.characterContacts.contains(other)) { this.characterContacts.add(other); }
    }
    public final ArrayList<GDSceneTurret> turrets=new ArrayList<>();
    final ArrayList<GDSceneCar3D> carControllers=new ArrayList<>();
    public boolean enabled=true;
    String layer="";
    boolean diagonals;
    String mapper="";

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

    void advanceTopDown(double x,double y,final double seconds) {
        if (!this.enabled) { this.vx=0; this.vy=0; return; }
        if (this.ignoreControls) { x=0; y=0; }
        x+=this.stickX;
        y+=this.stickY;
        this.stickX=0;
        this.stickY=0;
        if (!this.diagonals && x!=0 && y!=0) {
            if (Math.abs(x)>=Math.abs(y)) { y=0; } else { x=0; }
        }
        final double magnitude=Math.max(1,Math.hypot(x,y));
        final double dx=this.maximum*x/magnitude-this.vx;
        final double dy=this.maximum*y/magnitude-this.vy;
        final double difference=Math.hypot(dx,dy);
        if (difference>0) {
            final double rate=x==0 && y==0 ? this.deceleration : this.acceleration;
            final double ratio=Math.min(1,rate*seconds/difference);
            this.vx+=dx*ratio;
            this.vy+=dy*ratio;
        }
        this.x+=this.vx*seconds;
        this.y+=this.vy*seconds;
        if (this.rotateMovement && Math.hypot(this.vx,this.vy)>1e-6) {
            final double heading=Math.toDegrees(Math.atan2(this.vy,this.vx))+this.movementOffset;
            final double differenceAngle=Math.IEEEremainder(heading-this.angle,360);
            this.angle+=Math.copySign(Math.min(Math.abs(differenceAngle),this.angularMaximum*seconds),differenceAngle);
        }
    }

    boolean outside(final double x,final double y,final int width,final int height) {
        final double border=this.outsideBorder;
        return x+this.width/2< -border || y+this.height/2< -border
                || x-this.width/2>width+border || y-this.height/2>height+border;
    }

    public boolean selectedUnit;
    public boolean pendingUnit;
    double traversalCost=1;
    boolean barrier;
    final HashMap<String,double[]> points=new HashMap<>();
    double point(final String key,final boolean horizontal) {
        final double[] point=this.points.get(key);
        if (point==null) { throw new IllegalArgumentException("Missing object point "+key); }
        final double angle=Math.toRadians(this.angle);
        final double dx=point[0]-this.width/2;
        final double dy=point[1]-this.height/2;
        return horizontal ? this.centerX()+Math.cos(angle)*dx-Math.sin(angle)*dy
                : this.centerY()+Math.sin(angle)*dx+Math.cos(angle)*dy;
    }
    double trunk;
    public void move(final double x,final double y) {
        this.x=x;
        this.y=y;
    }
    boolean navSurface;
    boolean navObstacleOnly;
    void resize(final double width,final double height) {
        this.width=Math.max(0,width);
        this.height=Math.max(0,height);
    }

    static final int JUMPED=1;
    static final int LANDED=2;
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
    double maximum;
    boolean rotateMovement;
    boolean ignoreControls;
    double angularMaximum;
    double movementOffset;
    private double stickX;
    private double stickY;
    double health;
    double maxHealth;
    double damageCooldown;
    boolean boidEnabled;
    boolean boidRotates;
    double flockSpeed;
    double flockAcceleration;
    double separation;
    double alignment;
    double cohesion;
    double separationWeight;
    double alignmentWeight;
    double cohesionWeight;
    double steeringX;
    double steeringY;

    void steer(final GDSceneBody target,final double weight,final double avoid) {
        final double x=target.centerX()-this.centerX();
        final double y=target.centerY()-this.centerY();
        final double distance=Math.hypot(x,y);
        if (distance<=1e-8) { return; }
        final double force=(avoid>0 ? -weight*Math.min(1,avoid/distance) : weight)/distance;
        this.steeringX+=x*force;
        this.steeringY+=y*force;
    }
    private double vulnerableAt;
    boolean overheal;
    public double healthValue() { return this.health; }
    double velocityLength() {
        return this.carControllers.isEmpty() ? Math.hypot(Math.hypot(this.vx,this.vy),this.falling)
                : this.carControllers.get(0).velocityLength();
    }
    void hit(final double damage, final double elapsed, final boolean force) {
        if (!force && elapsed<this.vulnerableAt) { return; }
        this.health=Math.max(0,this.health-Math.max(0,damage));
        this.vulnerableAt=elapsed+this.damageCooldown;
    }
    void heal(final double amount) {
        this.health+=Math.max(0,amount);
        if (!this.overheal) { this.health=Math.min(this.health,this.maxHealth); }
    }
    void stickInput(final double degrees,final double strength) {
        this.stickX=Math.cos(Math.toRadians(degrees))*strength;
        this.stickY=Math.sin(Math.toRadians(degrees))*strength;
    }
    boolean repeatAfter(final String clock,final double period,final double now) {
        if (!this.clocks.containsKey(clock)) { this.clocks.put(clock,now); }
        if (now-this.clocks.get(clock)<period) { return false; }
        this.clocks.put(clock,now);
        return true;
    }
    boolean facing(final GDSceneBody other,final double cone) {
        final double target=Math.toDegrees(Math.atan2(other.centerY()-this.centerY(),other.centerX()-this.centerX()));
        return Math.abs(Math.IEEEremainder(target-this.angle,360))<=cone*0.5;
    }
    double acceleration;
    double deceleration;
    double smooth;
    boolean smoothEnabled=true;
    boolean anchorEnabled=true;
    double linearSpeed;
    private static final HashMap<String,Double> EMPTY_CLIPS=new HashMap<>();
    private HashMap<String,Double> clips=GDSceneBody.EMPTY_CLIPS;
    String clipName="";
    private double clipStart;
    private double clipRate=1;
    private double clipProgress;
    void clipSpeed(final double rate,final double elapsed) {
        this.clipProgress+=(elapsed-this.clipStart)*this.clipRate;
        this.clipStart=elapsed;
        this.clipRate=rate;
    }

    void clip(final String name, final double duration, final boolean loop) {
        if (this.clips==GDSceneBody.EMPTY_CLIPS) { this.clips=new HashMap<>(); }
        this.clips.put(name,loop ? Double.POSITIVE_INFINITY : duration);
        if (this.clipName.isEmpty()) { this.clipName=name; }
    }

    void playClip(final String name,final double elapsed) {
        if (name.equals(this.clipName)) { return; }
        this.clipName=name;
        this.clipStart=elapsed;
        this.clipProgress=0;
    }

    boolean clipEnded(final double elapsed) {
        return this.clipProgress+(elapsed-this.clipStart)*this.clipRate>=this.clips.getOrDefault(this.clipName,Double.POSITIVE_INFINITY);
    }
    double gridSize;
    double gridHeight;
    double gridUp;
    double gridDown;
    double gridRotation;
    private double gridStart;
    private double gridX;
    private double gridY;
    private double gridZ;
    private double gridTargetX;
    private double gridTargetY;
    private boolean gridMoving;
    private double previousMotion=-1;

    void jumpGrid(final double angle,final double elapsed) {
        if (this.gridMoving || this.gridSize<=0) { return; }
        final double direction=Math.round(angle/90)*90;
        this.gridStart=elapsed;
        this.gridX=this.x;
        this.gridY=this.y;
        this.gridZ=this.z;
        this.gridTargetX=Math.round(this.x+Math.cos(Math.toRadians(direction))*this.gridSize);
        this.gridTargetY=Math.round(this.y+Math.sin(Math.toRadians(direction))*this.gridSize);
        this.gridMoving=true;
        this.turn(direction,this.gridRotation,elapsed);
    }

    private void advanceGrid(final double elapsed) {
        final double passed=Math.max(0,elapsed-this.gridStart);
        final double duration=this.gridUp+this.gridDown;
        final double weight=duration<=0 ? 1 : Math.min(1,passed/duration);
        this.x=this.gridX+(this.gridTargetX-this.gridX)*weight;
        this.y=this.gridY+(this.gridTargetY-this.gridY)*weight;
        if (weight>=1) {
            this.z=this.gridZ;
            this.gridMoving=false;
        } else {
            final double t=passed<this.gridUp ? (this.gridUp-passed)/this.gridUp : (passed-this.gridUp)/this.gridDown;
            this.z=this.gridZ+this.gridHeight*(1-t*t);
        }
    }
    double offsetX;
    double offsetY;

    int advancePlatform(final ArrayList<? extends GDSceneBody> pieces,final double seconds) {
        int result=0;
        if (this.wantsJump && !this.jumpHeld && this.grounded) {
            this.vy=-this.jumpSpeed;
            this.jumpRemaining=this.sustain;
            this.grounded=false;
            result|=GDSceneBody.JUMPED;
        }
        this.jumpHeld=this.wantsJump;
        if (!this.wantsJump) { this.jumpRemaining=0; }
        this.wantsJump=false;
        if (this.jumpRemaining>0) { this.jumpRemaining=Math.max(0,this.jumpRemaining-seconds); }
        else { this.vy=Math.min(this.fallLimit,this.vy+this.gravity*seconds); }
        if (this.wantsRight) { this.vx=Math.min(this.maximum,this.vx+this.acceleration*seconds); }
        else { this.vx=Math.max(0,this.vx-this.deceleration*seconds); }
        this.wantsRight=false;
        final double previousBottom=this.y+this.height/2;
        final double previousTop=this.y-this.height/2;
        this.x+=this.vx*seconds;
        this.y+=this.vy*seconds;
        final boolean wasGrounded=this.grounded;
        this.grounded=false;
        for (final GDSceneBody ground : pieces) {
            if (!ground.platform || this.x+this.width/2<=ground.x || this.x-this.width/2>=ground.x+ground.width) { continue; }
            if (this.vy>=0 && previousBottom<=ground.y+0.01 && this.y+this.height/2>=ground.y) {
                this.y=ground.y-this.height/2;
                this.vy=0;
                this.grounded=true;
            } else if (!ground.jumpThrough && this.vy<0 && previousTop>=ground.y+ground.height && this.y-this.height/2<=ground.y+ground.height) {
                this.y=ground.y+ground.height+this.height/2;
                this.vy=0;
                this.jumpRemaining=0;
            }
        }
        if (!wasGrounded && this.grounded) { result|=GDSceneBody.LANDED; }
        return result;
    }

    boolean capsule;
    boolean cylinder;
    String shapeOrientation = "Z";
    double shapeDimensionA;
    double shapeDimensionB;
    double shapeDimensionC;
    double shapeOffsetX;
    double shapeOffsetY;
    double shapeOffsetZ;
    double bodyFriction;
    boolean sphere;
    boolean kinematic;
    boolean velocityDriven;
    String frontTexture="";
    boolean meshCollider;
    double restitution;
    final double[] spin=new double[3];
    boolean bullet;
    double bodyGravity;
    public final boolean model;
    public double x;
    public double y;
    public double z;
    double width;
    double height;
    double depth;
    public double angle;
    public double rotationX;
    public double rotationY;
    double modelRotationX;
    public double distance;
    double[] cameraConfig=new double[0];
    double overlayFov;
    double overlayAmbient=1;
    double persistentX;
    double persistentY;
    private double angleFrom;
    private double angleTo;
    private double angleStart;
    double angleDuration;

    void turn(final double target,final double duration,final double now) {
        this.angleFrom=this.angle;
        this.angleTo=target;
        this.angleStart=now;
        this.angleDuration=duration;
        if (duration<=0) { this.angle=target; }
    }
    void turnToward(final double target,final double speed,final double seconds) {
        final double delta=Math.IEEEremainder(target-this.angle,360);
        this.angle+=speed<=0 ? delta : Math.copySign(Math.min(Math.abs(delta),speed*seconds),delta);
    }

    void advanceTurn(final double elapsed) {
        if (this.gridMoving) { this.advanceGrid(elapsed); }
        if (this.linearSpeed!=0 && this.previousMotion>=0 && elapsed>=this.previousMotion) {
            final double travel=this.linearSpeed*(elapsed-this.previousMotion);
            this.x+=Math.cos(Math.toRadians(this.angle))*travel;
            this.y+=Math.sin(Math.toRadians(this.angle))*travel;
        }
        this.previousMotion=elapsed;
        if (this.angleDuration<=0) { return; }
        final double progress=Math.min(1,(elapsed-this.angleStart)/this.angleDuration);
        this.angle=this.angleFrom+(this.angleTo-this.angleFrom)*progress;
        if (progress==1) { this.angleDuration=0; }
    }
    boolean centeredZ;
    boolean centerAtOrigin;
    double meshShiftY;
    double meshShiftZ;
    boolean alignTop;

    // Some Y-up models with a bottom or model origin sit entirely above
    // the local XY plane. A cube-sized box has no preferred vertical axis,
    // so use mesh proportions when the authored box is at least as tall as wide.
    void fitUpright(final double left,final double front,final double low,
            final double width,final double height,final double depth) {
        if (this.alignTop) {
            this.meshShiftY=-(front+height);
            this.meshShiftZ=-(low+depth/2);
            return;
        }
        if (!this.model || this.centeredZ || this.meshCollider || this.modelRotationX!=0 || this.modelRotationZ!=0
                || this.depth<Math.max(this.width,this.height) || this.width<=0 || this.height<=0
                || height<=Math.max(width,depth) || low<depth/2 || depth<=0
                || Math.abs(2*left+width)>width*0.01 || Math.abs(2*front+height)>height*0.01) { return; }
        this.modelRotationX=90;
        this.meshShiftY=-front;
        this.meshShiftZ=-(low+depth/2);
    }
    public double centerZ() { return this.centeredZ || this.centerAtOrigin ? this.z : this.z+this.depth/2; }
    boolean collider;
    boolean pushable;
    double falling;
    double worldScale=100;
    double density=1;
    double massOverride;
    double drag;
    final HashMap<String,Double> clocks=new HashMap<>();
    int layers=1;
    int masks=1;
    boolean visible=true;
    double modelRotationZ;
    public boolean physicsActive=true;
    double originX;
    double originY;
    boolean fixedRotation;
    final void copyPhysics(final GDSceneBody source) {
        this.boidEnabled=source.boidEnabled;
        this.boidRotates=source.boidRotates;
        this.flockSpeed=source.flockSpeed;
        this.flockAcceleration=source.flockAcceleration;
        this.separation=source.separation;
        this.alignment=source.alignment;
        this.cohesion=source.cohesion;
        this.separationWeight=source.separationWeight;
        this.alignmentWeight=source.alignmentWeight;
        this.cohesionWeight=source.cohesionWeight;
        this.maximum=source.maximum;
        this.acceleration=source.acceleration;
        this.deceleration=source.deceleration;
        this.diagonals=source.diagonals;
        this.rotateMovement=source.rotateMovement;
        this.angularMaximum=source.angularMaximum;
        this.movementOffset=source.movementOffset;
        this.ignoreControls=source.ignoreControls;
        this.health=source.health;
        this.maxHealth=source.maxHealth;
        this.damageCooldown=source.damageCooldown;
        this.overheal=source.overheal;
        this.linearSpeed=source.linearSpeed;
        this.clips=source.clips;
        this.clipName=source.clipName;
        this.smooth=source.smooth;
        this.followX=source.followX;
        this.followY=source.followY;
        this.offsetX=source.offsetX;
        this.offsetY=source.offsetY;
        this.gridSize=source.gridSize;
        this.gridHeight=source.gridHeight;
        this.gridUp=source.gridUp;
        this.gridDown=source.gridDown;
        this.gridRotation=source.gridRotation;
        this.capsule = source.capsule;
        this.cylinder = source.cylinder;
        this.shapeOrientation = source.shapeOrientation;
        this.shapeDimensionA = source.shapeDimensionA;
        this.shapeDimensionB = source.shapeDimensionB;
        this.shapeDimensionC = source.shapeDimensionC;
        this.shapeOffsetX = source.shapeOffsetX;
        this.shapeOffsetY = source.shapeOffsetY;
        this.shapeOffsetZ = source.shapeOffsetZ;
        this.bodyFriction = source.bodyFriction;
        this.meshCollider = source.meshCollider;
        this.kinematic = source.kinematic;
        this.restitution = source.restitution;
        this.sphere = source.sphere;
        this.pushable = source.pushable;
        this.collider = source.collider;
        this.bodyGravity = source.bodyGravity;
        this.bullet = source.bullet;
        this.fixedRotation = source.fixedRotation;
        this.masks = source.masks;
        this.layers = source.layers;
        this.worldScale = source.worldScale;
        this.massOverride = source.massOverride;
        this.density = source.density;
        this.drag = source.drag;
    }

    double vx;
    double vy;

    public final HashMap<String,Double> variables=new HashMap<>();
    double scale=1;

    public double currentScale() { return this.scale; }
    String scaleKey="";
    private double scaleTime;
    private double scaleDuration;
    private double initialScale;
    private double targetScale;
    private boolean keepCenter;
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

    final HashMap<String,String> strings=new HashMap<>();
    final HashMap<String,String> initialStrings=new HashMap<>();
    public String text(final String key) {
        if (this.variables.containsKey(key)) {
            final double value=this.variables.get(key);
            return value==Math.rint(value) ? Long.toString((long)value) : Double.toString(value);
        }
        return this.strings.getOrDefault(key,this.initialStrings.getOrDefault(key,""));
    }
    String valueKey="";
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

    boolean valueFinished(final String key) {
        return this.valueKey.equals(key) && this.valueTime>=this.valueDuration;
    }

    double hit(final double[] origin,final double[] direction) {
        final double dx=this.centerX()-origin[0];
        final double dy=this.centerY()-origin[1];
        final double angle=Math.toRadians(this.angle);
        final double c=Math.cos(angle);
        final double s=Math.sin(angle);
        final double[] center={dx*c+dy*s,dy*c-dx*s,this.z+this.depth/2-origin[2]};
        final double[] vector={direction[0]*c+direction[1]*s,direction[1]*c-direction[0]*s,direction[2]};
        final double[] half={this.width/2,this.height/2,this.depth/2};
        double first=0;
        double last=Double.POSITIVE_INFINITY;
        for (int i=0;i<3;i++) {
            final double from=center[i];
            if (Math.abs(vector[i])<1e-9) {
                if (Math.abs(from)>half[i]) { return Double.POSITIVE_INFINITY; }
                continue;
            }
            final double a=(from-half[i])/vector[i];
            final double b=(from+half[i])/vector[i];
            first=Math.max(first,Math.min(a,b));
            last=Math.min(last,Math.max(a,b));
            if (first>last) { return Double.POSITIVE_INFINITY; }
        }
        return first;
    }

    final double startAngle;

    public final String name;
    public boolean keyboardMapped=true;
    public boolean joystickMapped=true;
    double angularSpeed;
    final HashSet<String> simulated=new HashSet<>();

    protected GDSceneBody(final String name,final boolean model,final double angle) {
        this.name=name;
        this.model=model;
        this.startAngle=angle;
    }
    boolean matches(final String type) { return false; }
    double centerX() { return this.model ? this.x : this.x+this.width/2-this.originX; }
    double centerY() { return this.model ? this.y : this.y+this.height/2-this.originY; }

    void snapHex(final double width,final double height,final double offsetX,final double offsetY) {
        final double r=(this.x-offsetX)*4/(3*width);
        final double q=(this.y-offsetY)/height-r/2;
        final double s=-q-r;
        long column=Math.round(r);
        long row=Math.round(q);
        final long diagonal=Math.round(s);
        final double dq=Math.abs(row-q);
        final double dr=Math.abs(column-r);
        final double ds=Math.abs(diagonal-s);
        if (dq>dr && dq>ds) { row=-column-diagonal; }
        else if (dr>=ds) { column=-row-diagonal; }
        this.move(offsetX+column*width*0.75,offsetY+(row+column/2.0)*height);
    }

    boolean encloses(final double eyeX,final double eyeY,final double eyeZ) {
        if (this.model || this.rotationX!=0 || this.rotationY!=0 || eyeZ<=this.z || eyeZ>=this.z+this.depth) { return false; }
        final double a=Math.toRadians(this.angle);
        final double dx=eyeX-this.centerX();
        final double dy=eyeY-this.centerY();
        return Math.abs(dx*Math.cos(a)+dy*Math.sin(a))<this.width/2
                && Math.abs(dy*Math.cos(a)-dx*Math.sin(a))<this.height/2;
    }

    double mass() {
        if (this.massOverride>0) { return this.massOverride; }
        double volume=this.width*this.depth*this.height;
        if (this.sphere) { volume*=Math.PI/6; }
        if (this.capsule) {
            final double radius=Math.min(this.width,Math.min(this.height,this.depth))/2;
            final double length=Math.max(this.width,Math.max(this.height,this.depth));
            volume=Math.PI*radius*radius*(length-2*radius/3);
        }
        return volume*this.density/Math.pow(this.worldScale,3);
    }
}
