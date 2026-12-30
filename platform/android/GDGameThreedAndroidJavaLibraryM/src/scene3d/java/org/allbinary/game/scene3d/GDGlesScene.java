package org.allbinary.game.scene3d;

import android.content.res.AssetFileDescriptor;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.media.AudioManager;
import android.media.SoundPool;
import android.opengl.GLSurfaceView;
import android.opengl.GLU;
import android.util.Log;
import android.view.MotionEvent;
import java.io.IOException;
import java.io.InputStream;
import java.nio.FloatBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;
import org.json.JSONArray;

/** Fixed-function GLES renderer for the generated scene callbacks. */
public class GDGlesScene extends GDSceneEventState<GDGlesScene.GlesActor> implements GLSurfaceView.Renderer, GDSceneCar3D.World, GDSceneMeshQuery<GDGlesScene.GlesActor> {
    final GDGlesVegetation vegetation=new GDGlesVegetation(this);
    final ArrayList<GDGlesWater.Factory> water=new ArrayList<>();
    private final ArrayList<GDGlesWater> waves=new ArrayList<>();
    final ArrayList<GDGlesTerrain.Factory> terrains=new ArrayList<>();
    final ArrayList<GDGlesTerrain> surfaces=new ArrayList<>();
    boolean firstFrame=true;
    private double driveSpeed;
    private double steering;
    private int pointerOwner=-1;
    private int pendingStick=-1;
    private double pressX;
    private double pressY;

    @Override public ArrayList<GlesActor> bodies() { return this.pieces; }
    @Override public double terrainZ(final double x,final double y) {
        double height=this.fields.ground(x,y,this.spheres.terrain);
        for (final GDGlesTerrain surface:this.surfaces) { height=Math.max(height,surface.ground(x,y,this.spheres.terrain)); }
        return height;
    }

    @Override public void contact() { this.contacts++; }

    @Override public void vehicleMotion(final double speed,final double angle) {
        this.driveSpeed=speed;
        this.steering=angle;
    }

    public double axis(final boolean horizontal,final String id) {
        return this.axis(horizontal,id,1);
    }
    @Override public double axis(final boolean horizontal,final String id,final int controller) {
        for (final GlesStick stick:this.sticks) {
            if (stick.controller==controller && stick.enabled && stick.visible && this.layerVisible(stick.layer) && stick.pointer>=0 && stick.id.equals(id)) { return horizontal ? stick.dx : stick.dy; }
        }
        return 0;
    }

    private final HashMap<String,Integer> terrainIndices=new HashMap<>();

    double terrainZ(final String name,final double x,final double y) {
        if (this.fields.has(name)) { return this.fields.height(name,x,y); }
        if (!this.terrainIndices.containsKey(name)) { return Double.NEGATIVE_INFINITY; }
        final int index=this.terrainIndices.get(name);
        return index>=0 && index<this.surfaces.size() ? this.surfaces.get(index).ground(x,y) : Double.NEGATIVE_INFINITY;
    }

    void editTerrain(final String name,final boolean flatten,final double ax,final double ay,
            final double bx,final double by,final double radius,final double value) {
        final GDGlesTerrain terrain=this.surfaces.get(this.terrainIndices.get(name));
        terrain.edit(flatten,ax,ay,bx,by,radius,value);
    }

    void placeOnGround(final String terrain,final String name) {
        for (final GlesActor actor:this.matching(name)) {
            if (this.selection.containsKey(name) && actor!=this.first(name)) { continue; }
            final double height=this.terrainZ(terrain,actor.centerX(),actor.centerY());
            if (Double.isFinite(height)) {
                actor.z=actor.centeredZ ? height+actor.depth/2 : height;
                Log.d(GDGlesScene.TAG,"Placed "+actor.name+" on "+terrain+" at Z "+actor.z);
            }
        }
    }

    void registerBounds(final String name,final double x,final double y,final double width,final double height) {
        this.terrainIndices.put(name,this.terrains.size()-1);
        final GlesActor actor=new GlesActor(name,"",new String[0],false,false,false,x,y,0,width,height,0,0,0);
        actor.visible=false;
        this.add(actor);
    }

    void opacity(final String name,final double value) {
        for (final GlesButton button:this.buttons) {
            if (button.matches(name)) {
                button.overlay=true;
                button.opacity=(float)Math.max(0,Math.min(1,value/255));
            }
        }
    }

    boolean stickStarted(final String name,final String side) {
        if (this.pendingStick<0) { return false; }
        boolean available=false;
        for (final GlesStick stick:this.sticks) {
            if ((name.equals(stick.id) || name.equals(stick.base.name)) && stick.pointer<0) { available=true; break; }
        }
        if (!available) { return false; }
        return "Left".equals(side) ? this.pressX<this.width/2 : this.pressX>=this.width/2;
    }

    void teleport(final String name) {
        final GlesStick stick=this.stick(name);
        stick.enabled=true;
        stick.visible=true;
        stick.floating=true;
        stick.x=this.pressX;
        stick.y=this.pressY;
        stick.pointer=this.pendingStick;
        stick.move(stick.x,stick.y);
        if (this.pointerOwner==this.pendingStick) {
            this.pointerOwner=-1;
            this.pressed=false;
        }
    }

    void pointer(final int id,final int action,final float x,final float y) {
        if (!this.started || this.screenHeight==0 || this.pinching || this.joystick(id,action,x,y)) { return; }
        if (action==MotionEvent.ACTION_DOWN) {
            this.justPressed=true;
            this.pressX=x*this.width/this.screenWidth;
            this.pressY=y*this.height/this.screenHeight;
            boolean handled=this.hitButton(x,y)>=0;
            for (final GDGlesPrompt prompt:this.prompts.values()) {
                if (this.layerVisible(prompt.box.layer) && prompt.contains(this.pressX,this.pressY)) { handled=true; break; }
            }
            // Keep a button or prompt press available through release, even on
            // the half of the screen assigned to the floating movement stick.
            this.pendingStick=handled ? -1 : id;
            if (this.pointerOwner<0 || handled) { this.pointerOwner=id; }
        }
        if (this.pointerOwner==id) {
            this.touch(action,x,y);
            if (action==MotionEvent.ACTION_UP || action==MotionEvent.ACTION_CANCEL) { this.pointerOwner=-1; }
        }
        if ((action==MotionEvent.ACTION_UP || action==MotionEvent.ACTION_CANCEL) && id==this.pendingStick) {
            this.pendingStick=-1;
        }
    }

    static final String TAG="AllBinaryScene3D";
    static final String ROOT="gdscene3d/";
    AssetManager assets;
    String title="";
    double cameraRoll;
    double fogDensity;
    float fogNear;
    float fogFar;
    final ArrayList<String> floatingLabels=new ArrayList<>();
    private final ArrayList<Caption> captions=new ArrayList<>();

    private static final class Caption {
        final String name;
        final double x;
        final double y;
        final double start;
        double duration=1;

        Caption(final String name,final double x,final double y,final double start) {
            this.name=name;
            this.x=x;
            this.y=y;
            this.start=start;
        }
    }

    void snapHex(final String name,final double width,final double height,final double offsetX,final double offsetY) {
        this.first(name).snapHex(width,height,offsetX,offsetY);
    }

    String textValue(final String name) {
        return this.strings.containsKey(name) ? this.strings.get(name) : this.displayNumber(this.variable(name));
    }
    float[] fogColor={1,1,1};
    private final float[] fog={1,1,1,1};
    double backgroundY;
    double backgroundZoom=1;

    public GDGlesScene() {
        this.yaw=-Math.PI/2;
        this.pitch=Math.PI/2;
    }

    boolean visibleLayer(final String name) { return this.layerVisible(name); }
    boolean litBoxes;
    final GDGlesLighting lighting=new GDGlesLighting();
    private boolean configured;
    private final ArrayList<GlesActor> contactsNow=new ArrayList<>();
    private final ArrayList<GlesActor> contactsLast=new ArrayList<>();
    double rayDistance;

    @Override void touch(final GlesActor actor) {
        if (!this.contactsNow.contains(actor)) { this.contactsNow.add(actor); }
    }

    boolean startedContact(final String first,final String second) {
        if (this.ballistics.contact(first,second)) {
            final GlesActor actor=this.first(first);
            Log.d(GDGlesScene.TAG,"Contact "+first+" with "+second+" xyz="+actor.x+","+actor.y+","+actor.z);
            return true;
        }
        for (final GDSceneCharacterMotion<GlesActor> controller:this.controllers) {
            for (final GlesActor other:this.contactsNow) {
                if (this.contactsLast.contains(other)) { continue; }
                if ((controller.actor.matches(first) && other.matches(second))
                        || (controller.actor.matches(second) && other.matches(first))) {
                    this.selection.put(other.name,other);
                    return true;
                }
            }
        }
        return false;
    }

    boolean pickRandom(final String name) {
        if (this.selection.containsKey(name)) { return true; }
        final ArrayList<GlesActor> choices=this.events.selected(name);
        if (choices.isEmpty()) { return false; }
        this.selection.put(name,choices.get((int)(Math.random()*choices.size())));
        return true;
    }

    double separation(final String first,final String second) {
        return Math.hypot(this.centerX(first)-this.centerX(second),this.centerY(first)-this.centerY(second));
    }
    private final HashMap<String,ArrayList<Integer>> lamps=new HashMap<>();

    private final HashMap<String,Double> filters=new HashMap<>();
    private final HashMap<String,Boolean> filterState=new HashMap<>();
    private final HashMap<Integer,GlesActor> lightObjects=new HashMap<>();
    private final ArrayList<GDGlesOverlay> overlays3D=new ArrayList<>();
    boolean fogActive=true;
    boolean clickFlipped;

    void registerFilter(final String name,final String type,final double intensity,final double spacing,
            final double size,final boolean active) {
        this.effects.put(name,type);
        this.filters.put(name,"CRT".equals(type) ? Math.min(1,intensity/(1+spacing*0.2)) : Math.min(1,size*0.2));
        this.filterState.put(name,active);
    }

    float filter(final String type) {
        for (final String name:this.filters.keySet()) {
            if (Boolean.TRUE.equals(this.filterState.get(name)) && type.equals(this.effects.get(name))) {
                return this.filters.get(name).floatValue();
            }
        }
        return 0;
    }

    void effect(final String name,final boolean active) {
        if (this.filters.containsKey(name)) { this.filterState.put(name,active); return; }
        final String type=this.effects.getOrDefault(name,"");
        final double intensity=active ? this.intensity.getOrDefault(name,0.0) : 0;
        if (type.endsWith("::HemisphereLight")) { this.ambient=intensity; }
        else if (type.endsWith("::DirectionalLight")) { this.direct=intensity; }
        else if (type.endsWith("Fog")) { this.fogActive=active; }
    }

    double modulo(final double value,final double divisor) { return ((value%divisor)+divisor)%divisor; }



    private void updateLights() {
        for (final int index:this.lightObjects.keySet()) {
            final GlesActor lamp=this.lightObjects.get(index);
            this.lighting.colors[index*4+3]=lamp.visible ? (float)lamp.brightness : 0;
            this.lighting.positions[index*4]=(float)lamp.x;
            this.lighting.positions[index*4+1]=(float)-lamp.y;
            this.lighting.positions[index*4+2]=(float)lamp.z;
            final double angle=Math.toRadians(lamp.angle);
            final double tilt=Math.toRadians(lamp.rotationY);
            this.lighting.cones[index*4]=(float)(Math.cos(angle)*Math.cos(tilt));
            this.lighting.cones[index*4+1]=(float)(-Math.sin(angle)*Math.cos(tilt));
            this.lighting.cones[index*4+2]=(float)-Math.sin(tilt);
        }
    }

    void registerLamp(final String name) {
        this.litBoxes=true;
        final int index=this.lighting.count-1;
        final GlesActor lamp=new GlesActor(name,"",new String[0],false,false,false,
                this.lighting.positions[index*4],-this.lighting.positions[index*4+1],this.lighting.positions[index*4+2],
                0,0,0,0,0);
        lamp.brightness=this.lighting.colors[4*index+3];
        lamp.angle=Math.toDegrees(Math.atan2(-this.lighting.cones[index*4+1],this.lighting.cones[index*4]));
        lamp.rotationY=Math.toDegrees(Math.asin(-this.lighting.cones[index*4+2]));
        this.lightObjects.put(index,lamp);
        this.add(lamp);
        if (!this.lamps.containsKey(name)) { this.lamps.put(name,new ArrayList<>()); }
        this.lamps.get(name).add(this.lighting.count-1);
    }

    void cameraPose(final double x,final double y,final double z,final double rotationX,final double rotationZ) {
        this.configured=true;
        this.cameraX=x;
        this.cameraY=y;
        this.cameraZ=z;
        this.yaw=Math.toRadians(rotationZ-90);
        this.pitch=Math.toRadians(90-rotationX);
    }
    float[] background={0,0,0};
    double fov=45;
    double near=1;
    double far=10000;
    double ambient=1;
    double direct;
    private float lightX;
    private float lightY;
    private float lightZ;
    final HashMap<String,String> effects=new HashMap<>();
    final HashMap<String,Double> intensity=new HashMap<>();
    final HashMap<String,GlesActor> templates=new HashMap<>();
    final HashMap<String,GDGlesMesh> meshes=new HashMap<>();
    private final HashMap<String,Integer> audio=new HashMap<>();
    private final SoundPool sounds=new SoundPool(8,AudioManager.STREAM_MUSIC,0);
    private boolean started;
    private int selected=-1;
    private double grabX;
    private double grabY;
    private double focalLength;
    volatile int bottomInset;
    double safeBottom() {
        return this.height*(1-this.bottomInset/(double)Math.max(1,this.screenHeight));
    }
    private int screenWidth;
    private int screenHeight;
    final GDSceneSphereMotion<GlesActor> spheres=new GDSceneSphereMotion<GlesActor>(this.pieces,this.selection,this);

    public ArrayList<double[]> meshBounds(final GlesActor actor) {
        return this.meshes.get(actor.textureKey).collisionFaces(actor);
    }

    public ArrayList<double[]> meshTriangles(final GlesActor actor) {
        return this.meshes.get(actor.textureKey).collisionTriangles(actor);
    }
    final GDGlesTweens tweens=new GDGlesTweens(this);
    final GDGlesWidgets widgets=new GDGlesWidgets(this);
    final GDGlesWidgets overlays=this.widgets;
    boolean releasedLeft;
    double pointerX;
    double pointerY;

    void delay(final double seconds,final Runnable action) {
        this.tweens.delay(Math.max(0,seconds),this.withSelection(action));
    }

    boolean pickModel(final String group) {
        for (final GlesActor actor:this.matching(group)) {
            if (!actor.model || !actor.visible) { continue; }
            final double[] point=this.plane((float)(this.pointerX*this.screenWidth/this.width),
                    (float)(this.pointerY*this.screenHeight/this.height),actor.centerZ());
            if (Math.abs(actor.x-point[0])<actor.width/2 && Math.abs(actor.y-point[1])<actor.height/2) {
                this.selection.put(group,actor);
                return true;
            }
        }
        return false;
    }

    boolean belongs(final String member,final String group) {
        return member.equals(group) || this.groups.containsKey(group) && this.groups.get(group).contains(member);
    }
    String backdrop="";
    double backgroundOffset;

    private double restartTime=-1;
    private final ArrayList<GlesActor> backgrounds=new ArrayList<>();
    private final ArrayList<GlesActor> picked=new ArrayList<>();

    void all(final String name) { this.events.all(name); }

    boolean leftOf(final String name,final double x) {
        this.picked.clear();
        for (final GlesActor actor:this.matching(name)) {
            if (actor.x<x) { this.picked.add(actor); }
        }
        return !this.picked.isEmpty();
    }

    int pickedCount(final String name) {
        int count=0;
        for (final GlesActor actor:this.picked) {
            if (actor.matches(name)) { count++; }
        }
        return count;
    }

    boolean nearest(final String name,final double x,final double y) {
        this.all(name);
        double best=Double.POSITIVE_INFINITY;
        for (final GlesActor actor:this.matching(name)) {
            final double distance=Math.hypot(actor.centerX()-x,actor.centerY()-y);
            if (distance<best) {
                best=distance;
                this.selection.put(name,actor);
            }
        }
        return this.selection.containsKey(name);
    }

    final ArrayList<GDSceneCharacterMotion<GlesActor>> controllers=new ArrayList<>();
    final GDScenePlatformMotion<GlesActor> platformMotion=new GDScenePlatformMotion<>(this,this.controllers);

    GDSceneCharacterMotion<GlesActor> controller(final GlesActor actor) {
        for (final GDSceneCharacterMotion<GlesActor> motion:this.controllers) {
            if (motion.actor==actor) { return motion; }
        }
        throw new IllegalArgumentException("No 3D character controller for "+actor.name);
    }

    @Override protected void removeBody(final GlesActor actor) {
        super.removeBody(actor);
        this.sets.clear();
        Log.d(GDGlesScene.TAG,"Removed "+actor.name+" remaining="+this.count(actor.name));
    }
    private final HashMap<String,String> tools=new HashMap<>();
    boolean justPressed;

    @Override double axis(final boolean horizontal) { return this.axis(horizontal,"Primary"); }
    @Override boolean jumpingButton() {
        return this.pressed && this.hit>=0 && this.buttons.get(this.hit).jumpControl;
    }

    void activateControl(final String name,final boolean active) {
        for (final GlesStick stick:this.sticks) {
            if (stick.base.matches(name)) { stick.enabled=active; }
        }
        this.activatePanel(name,active);
    }

    String tool(final String name) { return this.tools.getOrDefault(name,"None"); }
    void tool(final String name,final String value) {
        if (!value.equals(this.tool(name))) {
            this.tools.put(name,value);
            this.clickName=name;
            Log.d(GDGlesScene.TAG,"Switch "+name+" "+value);
        }
    }

    double rotationHalf;
    private final ArrayList<String> keyEdges=new ArrayList<>();
    boolean anyKey() { return this.keys.containsValue(Boolean.TRUE); }
    boolean keyEdge(final String name) { return this.keyEdges.contains(name); }
    boolean holdingStick(final String name) {
        for (final GlesStick stick:this.sticks) {
            if (stick.pointer>=0 && stick.enabled && stick.visible && this.layerVisible(stick.layer)
                    && (name.equals(stick.id) || name.equals(stick.base.name) || stick.groups.contains(name))) { return true; }
        }
        return false;
    }
    double stickAngle(final String id) { return Math.toDegrees(Math.atan2(this.axis(false,id),this.axis(true,id))); }
    void turnCamera(final double degrees) { this.yaw+=Math.toRadians(degrees); }
    double distance3D(final String a,final String b) {
        final double distance=Math.hypot(this.centerX(a)-this.centerX(b),this.centerY(a)-this.centerY(b));
        return Math.hypot(distance,this.first(a).centerZ()-this.first(b).centerZ());
    }

    String substring(final String text,final double offset,final double length) {
        final int from=Math.max(0,Math.min(text.length(),(int)offset));
        return text.substring(from,from+Math.max(0,Math.min((int)length,text.length()-from)));
    }

    boolean heldButton(final String name) { return this.pressed && this.overButton(name); }

    void restartAfter(final double seconds) {
        if (this.restartTime<0) { this.restartTime=this.elapsed+seconds; }
    }

    private void platforms(final double seconds) {
        for (final GlesActor actor:this.pieces) {
            if (actor.gravity<=0) {
                if (actor.maximum<=0) { continue; }
                double x=(this.key("Right")?1:0)-(this.key("Left")?1:0);
                double y=(this.key("Down")?1:0)-(this.key("Up")?1:0);
                if (!actor.mapper.isEmpty() && this.holdingStick(actor.mapper)) {
                    x=this.axis(true,actor.mapper);
                    y=this.axis(false,actor.mapper);
                }
                actor.advanceTopDown(x,y,seconds);
                continue;
            }
            final int contact=actor.advancePlatform(this.pieces,seconds);
            if (contact!=0) {
                Log.i(GDGlesScene.TAG,actor.name+" "+((contact&GDSceneBody.JUMPED)!=0?"jump":"land")
                        +" at "+actor.x+","+actor.y);
            }
        }
        for (final GlesActor actor:this.pieces) {
            if (actor.smooth<=0) { continue; }
            final double weight=1-Math.pow(1-Math.min(1,actor.smooth),seconds);
            if (actor.followX) { this.cameraX=this.lerp(this.cameraX,actor.x+actor.offsetX,weight); }
            if (actor.followY) { this.cameraY=this.lerp(this.cameraY,actor.y+actor.offsetY,weight); }
        }
    }

    private void drawBackdrop(final GL10 gl) {
        final GlesActor sky=this.backgrounds.get(0);
        final GDGlesMesh mesh=this.meshes.get(sky.textureKey);
        gl.glDisable(GL10.GL_DEPTH_TEST);
        gl.glMatrixMode(GL10.GL_PROJECTION);
        gl.glPushMatrix();
        gl.glLoadIdentity();
        gl.glOrthof(0,this.width,-this.height,0,-1,1);
        gl.glMatrixMode(GL10.GL_TEXTURE);
        gl.glLoadIdentity();
        gl.glTranslatef((float)(this.backgroundOffset/mesh.imageWidth),(float)(this.backgroundY/mesh.imageHeight),0);
        gl.glScalef((float)(1/this.backgroundZoom),(float)(1/this.backgroundZoom),1);
        gl.glMatrixMode(GL10.GL_MODELVIEW);
        mesh.draw(gl,sky);
        gl.glMatrixMode(GL10.GL_TEXTURE);
        gl.glLoadIdentity();
        gl.glMatrixMode(GL10.GL_PROJECTION);
        gl.glPopMatrix();
        gl.glMatrixMode(GL10.GL_MODELVIEW);
        gl.glEnable(GL10.GL_DEPTH_TEST);
    }

    double objectX(final String name) {
        for (final GlesButton button:this.buttons) {
            if (button.name.equals(name)) { return button.x+button.originX; }
        }
        return this.labels.containsKey(name) ? this.labels.get(name).x : this.first(name).x;
    }
    double objectY(final String name) {
        for (final GlesButton button:this.buttons) {
            if (button.name.equals(name)) { return button.y+button.originY; }
        }
        return this.labels.containsKey(name) ? this.labels.get(name).y : this.first(name).y;
    }
    void setX(final String name,final double x) {
        if (this.selection.containsKey(name)) { this.selection.get(name).x=x; return; }
        if (this.pickedCount(name)>0) {
            for (final GlesActor actor:this.picked) {
                if (actor.matches(name)) { actor.x=x; }
            }
            return;
        }
        for (final GlesActor actor:this.matching(name)) { actor.x=x; }
    }
    void flag(final String name,final String key,final boolean value) {
        if (this.selection.containsKey(name)) { this.selection.get(name).variables.put(key,value ? 1.0 : 0.0); return; }
        for (final GlesActor actor:this.matching(name)) { actor.variables.put(key,value ? 1.0 : 0.0); }
    }
    void restartClock(final String name,final String key) { this.first(name).clocks.put(key,this.elapsed); }
    double clock(final String name,final String key) {
        final GlesActor actor=this.first(name);
        actor.clocks.putIfAbsent(key,this.elapsed);
        return this.elapsed-actor.clocks.get(key);
    }
    @Override
    protected void impulse(final GlesActor actor,final double x,final double y,final double z,
            final double px,final double py,final double pz) {
        final int previous=this.impulses;
        super.impulse(actor,x,y,z,px,py,pz);
        if (this.impulses!=previous) { Log.d(GDGlesScene.TAG,"Impulse "+actor.name+" "+actor.vx+","+actor.vy); }
    }

    double pointerOnLayerX() { return this.pointerX; }
    double pointerOnLayerY() { return this.pointerY; }
    void aimAt(final String name) {
        final GlesActor target=this.first(name);
        final double x=target.centerX()-this.cameraX;
        final double y=target.centerY()-this.cameraY;
        this.yaw=Math.atan2(y,x);
        this.pitch=Math.atan2(this.cameraZ-target.centerZ(),Math.hypot(x,y));
    }
    void separate(final String name,final String obstacle) {
        final GlesActor actor=this.first(name);
        for (final GlesActor wall:this.matching(obstacle)) {
            final double dx=actor.centerX()-wall.centerX();
            final double dy=actor.centerY()-wall.centerY();
            final double w=(actor.width+wall.width)/2-Math.abs(dx);
            final double h=(actor.height+wall.height)/2-Math.abs(dy);
            if (w<=0 || h<=0) { continue; }
            if (w<h) {
                actor.x+=Math.copySign(w,dx);
                actor.vx=0;
            } else {
                actor.y+=Math.copySign(h,dy);
                actor.vy=0;
            }
        }
    }

    private long previous;

    static final class GlesStick {
        final String id;
        int controller=1;
        final GlesActor base;
        final GlesActor thumb;
        double x;
        double y;
        boolean enabled=true;
        boolean visible=true;
        boolean floating;
        final double dead;
        final ArrayList<String> groups=new ArrayList<>();
        String layer="";
        int pointer=-1;
        double dx;
        double dy;

        GlesStick(final String name,final String id,final double x,final double y,final double dead,
                final String border,final String handle) {
            this.id=id;
            this.x=x;
            this.y=y;
            this.dead=dead;
            this.base=new GlesActor(name,border,new String[0],false,false,false,x,y,0,0,0,1,0,0);
            this.thumb=new GlesActor(name,handle,new String[0],false,false,false,x,y,0,0,0,1,0,0);
        }

        void move(final double x,final double y) {
            final double u=(x-this.x)/(this.base.width/2);
            final double v=(y-this.y)/(this.base.height/2);
            final double r=Math.hypot(u,v);
            this.dx=r<this.dead ? 0 : u/Math.max(1,r);
            this.dy=r<this.dead ? 0 : v/Math.max(1,r);
            this.base.move(this.x-this.base.width/2,this.y-this.base.height/2);
            this.thumb.move(this.x-this.thumb.width/2+this.dx*this.base.width/3,
                    this.y-this.thumb.height/2+this.dy*this.base.height/3);
        }

        boolean points(final String direction) {
            if (Math.abs(this.dx)<Math.abs(this.dy)) { return direction.equals(this.dy<0 ? "Up" : "Down"); }
            return this.dx!=0 && direction.equals(this.dx<0 ? "Left" : "Right");
        }
    }

    final ArrayList<GlesStick> sticks=new ArrayList<>();
    private final HashMap<String,Boolean> keys=new HashMap<>();
    final ArrayList<String> sky=new ArrayList<>();
    private final ArrayList<GlesActor> faces=new ArrayList<>();
    private final ArrayList<GlesActor> tracking=new ArrayList<>();
    private double focus;
    private double lastReport;
    private double lastPhysicsReport;
    private final HashMap<String,ArrayList<GlesActor>> sets=new HashMap<>();

    void addStick(final String name,final String id,final double x,final double y,final double dead,
            final String border,final String handle) {
        this.sticks.add(new GlesStick(name,id,x,y,dead,border,handle));
    }

    GlesStick stick(final String name) {
        for (final GlesStick control:this.sticks) {
            if (name.equals(control.id) || name.equals(control.base.name)) { return control; }
        }
        throw new IllegalArgumentException("Unknown joystick "+name);
    }

    boolean joystick(final int pointer,final int action,final float x,final float y) {
        final double u=x*this.width/this.screenWidth;
        final double v=y*this.height/this.screenHeight;
        for (final GlesStick stick:this.sticks) {
            if (stick.enabled && stick.visible && this.layerVisible(stick.layer) && action==MotionEvent.ACTION_DOWN && stick.pointer<0 && Math.abs(u-stick.x)<=stick.base.width/2
                    && Math.abs(v-stick.y)<=stick.base.height/2) { stick.pointer=pointer; }
            if (pointer!=stick.pointer) { continue; }
            if (action==MotionEvent.ACTION_UP || action==MotionEvent.ACTION_CANCEL) {
                Log.i(GDGlesScene.TAG,"Release "+stick.id+" "+stick.dx+","+stick.dy);
                stick.pointer=-1;
                if (stick.floating) { stick.visible=false; stick.enabled=false; }
                stick.move(stick.x,stick.y);
            } else {
                stick.move(u,v);
            }
            return true;
        }
        return false;
    }

    void keyboard(final String name,final boolean down) {
        if (down && !this.key(name)) {
            this.lastPressedKey=name.length()==1 && Character.isDigit(name.charAt(0)) ? "Num"+name : name;
            this.keyEdges.add(name);
        }
        this.keys.put(name,down);
        if (!down) { this.events.release(name); }
    }
    @Override public boolean key(final String name) { return Boolean.TRUE.equals(this.keys.get(name)); }

    ArrayList<GlesActor> matching(final String name) {
        if (this.bombs.enabled()) { this.sets.remove(name); }
        if ((this.spheres.active || this.widgets.hasBars() || this.bombs.enabled()) && this.selection.containsKey(name)) {
            final ArrayList<GlesActor> result=new ArrayList<>(1);
            result.add(this.selection.get(name));
            return result;
        }
        if (!this.sets.containsKey(name)) {
            final ArrayList<GlesActor> found=new ArrayList<>();
            for (final GlesActor actor:this.pieces) {
                if (actor.matches(name) || this.belongs(actor.name,name)) { found.add(actor); }
            }
            this.sets.put(name,found);
        }
        return this.sets.get(name);
    }

    ArrayList<GlesActor> selected(final String name) { return this.matching(name); }
    GlesActor first(final String name) {
        if (this.selection.containsKey(name)) { return this.selection.get(name); }
        final ArrayList<GlesActor> matches=this.matching(name);
        if (matches.isEmpty()) { throw new IllegalArgumentException("Missing object "+name); }
        return matches.get(0);
    }
    int count(final String name) {
        if (!this.selection.containsKey(name)) { return this.matching(name).size(); }
        int total=0;
        for (final GlesActor actor:this.pieces) {
            if (actor.matches(name) || this.belongs(actor.name,name)) { total++; }
        }
        return total;
    }
    private boolean unplaced(final String name) {
        return this.templates.containsKey(name) && !this.selection.containsKey(name) && this.count(name)==0;
    }

    double objectZ(final String name) { return this.unplaced(name) ? 0 : this.first(name).z; }
    void setCenterZ(final String name,final double value) {
        if (this.emitters.containsKey(name)) { this.emitterHeight(name,value); return; }
        if (this.selection.containsKey(name)) {
            final GlesActor actor=this.selection.get(name);
            actor.z+=value-actor.centerZ();
            return;
        }
        for (final GlesActor actor:this.events.selected(name)) { actor.z+=value-actor.centerZ(); }
    }

    void setZ(final String name,final double value) {
        if (this.emitters.containsKey(name)) { this.emitterHeight(name,value); return; }
        if (this.selection.containsKey(name)) { this.selection.get(name).z=value; return; }
        for (final GlesActor actor:this.matching(name)) { actor.z=value; }
    }

    void activateCamera(final GlesActor actor,final boolean enable) {
        this.tracking.remove(actor);
        if (!enable) { return; }
        this.tracking.add(0,actor);
        if (actor.carControllers.isEmpty()) { this.vehicleMotion(0,0); }
        final double[] config=actor.cameraConfig;
        this.targeted=false;
        this.elevationOffset=config[3];
        this.rotationHalf=config[5];
        actor.distance=config[2];
        this.focus=actor.z;
        this.yaw=Math.toRadians(actor.angle+config[4]);
        this.pitch=Math.toRadians(actor.rotationY+config[3]);
    }

    private static double blend(final double seconds,final double halfLife) {
        return halfLife<=0 ? 1 : 1-Math.pow(0.5,seconds/halfLife);
    }

    private void follow(final double seconds) {
        final GlesActor actor=this.tracking.get(0);
        if (!actor.carControllers.isEmpty()) { this.pitch=actor.carControllers.get(0).restorePitch(this.pitch); }
        final double[] config=actor.cameraConfig;
        final double target=Math.toRadians((this.targeted ? this.targetAngle : actor.angle)+config[4]);
        this.yaw+=Math.IEEEremainder(target-this.yaw,2*Math.PI)*GDGlesScene.blend(seconds,this.rotationHalf);
        this.pitch=this.lerp(this.pitch,Math.toRadians(this.elevationOffset+(config[1]!=0 ? actor.rotationY : 0)),GDGlesScene.blend(seconds,config[6]));
        this.focus=this.lerp(this.focus,actor.z,GDGlesScene.blend(seconds,config[7]));
        final double range=actor.distance*Math.cos(this.pitch)-config[0];
        this.cameraX=actor.x-range*Math.cos(this.yaw);
        this.cameraY=actor.y-range*Math.sin(this.yaw);
        this.cameraZ=this.focus+actor.distance*Math.sin(this.pitch)+config[8];
        if (!actor.carControllers.isEmpty()) {
            final GDSceneCar3D car=actor.carControllers.get(0);
            car.clearView(this.cameraX,this.cameraY,this.cameraZ,this.pitch,seconds);
            this.cameraZ=car.cameraHeight;
            this.pitch=car.cameraPitch;
        }
        this.cameraObstacles(actor);
        this.lastReport+=seconds;
        if (this.lastReport>=2) {
            this.lastReport=0;
            Log.d(GDGlesScene.TAG,"Tracking "+actor.name+" xyz="+actor.x+","+actor.y+","+actor.z+" yaw="+actor.angle+" distance="+actor.distance+" speed="+this.driveSpeed+" steer="+this.steering+" contacts="+this.contacts+" eyeZ="+this.cameraZ
                    +" obstructions="+this.occluders());
            for (final GDSceneTurret joint:actor.turrets) {
                Log.d(GDGlesScene.TAG,"Turret "+actor.name+" yaw="+joint.yaw+" elevation="+joint.elevation);
            }
        }
    }

    private void drawSky(final GL10 gl) {
        gl.glDisable(GL10.GL_DEPTH_TEST);
        gl.glDepthMask(false);
        gl.glPushMatrix();
        gl.glTranslatef((float)this.cameraX,(float)-this.cameraY,(float)this.cameraZ);
        final float radius=(float)(this.far*0.4);
        gl.glScalef(radius,radius,radius);
        for (int i=0;i<this.faces.size();i++) {
            gl.glPushMatrix();
            if (i<4) { gl.glRotatef(-90*i,0,0,1); }
            else { gl.glRotatef(i==4 ? 90 : -90,1,0,0); }
            gl.glTranslatef(-1,1,1);
            gl.glRotatef(90,1,0,0);
            final GlesActor face=this.faces.get(i);
            this.meshes.get(face.textureKey).draw(gl,face);
            gl.glPopMatrix();
        }
        gl.glPopMatrix();
        gl.glDepthMask(true);
        gl.glEnable(GL10.GL_DEPTH_TEST);
    }

    static final class GlesButton extends GlesActor {
        final String animation;
        boolean outlined;
        boolean jumpControl;
        String checked="";
        boolean originApplied;
        boolean interactive=true;
        String hover="";
        boolean flippedX;
        int order;
        GlesButton(final String name,final String animation,final String image,final double x,final double y,
                final double width,final double height,final double originX,final double originY) {
            super(name,image,new String[0],false,false,false,x,y,0,width,height,1,0,0);
            this.animation=animation;
            this.originX=originX;
            this.originY=originY;
        }
    }

    static final class GlesMarker {
        final HashMap<String,GlesActor> frames=new HashMap<>();
        String animation="";
        boolean visible=true;
        double x;
        double y;
        final double z;

        GlesMarker(final double x,final double y,final double z) {
            this.x=x;
            this.y=y;
            this.z=z;
        }

        void pose(final String name,final String image) {
            if (this.animation.isEmpty()) { this.animation=name; }
            this.frames.put(name,new GlesActor(name,image,new String[0],false,false,false,this.x,this.y,this.z,0,0,1,0,0));
        }

        GlesActor item() { return this.frames.get(this.animation); }

        void snap(final double w,final double h,final double dx,final double dy) {
            this.x=dx+w*Math.round((this.x-dx)/w);
            this.y=dy+h*Math.round((this.y-dy)/h);
        }
    }

    final ArrayList<GlesButton> buttons=new ArrayList<>();
    final HashMap<String,GlesMarker> markers=new HashMap<>();
    private final FloatBuffer border=GDGlesMesh.floats(12).put(new float[]{0,0,0, 1,0,0, 1,-1,0, 0,-1,0});
    private int hit=-1;
    boolean pressed;
    double cursorX;
    double cursorY;

    GlesMarker marker(final String name) { return this.markers.get(name); }
    private static final class Panel {
        final String[] skins;
        final String text;
        final double size;
        final String color;
        final double offset;
        final int[] margins;
        Panel(final String[] skins,final String text,final double size,final String color,final double offset,final int[] margins) {
            this.skins=skins;
            this.text=text;
            this.size=size;
            this.color=color;
            this.offset=offset;
            this.margins=margins;
        }

        void upload(final GDGlesScene scene,final GL10 gl,final GlesButton button) throws IOException {
            for (int i=0;i<this.skins.length;i++) {
                final Bitmap image=GDGlesLabel.panel(scene.assets,this.skins[i],button,this.margins,this.text,
                        this.size,this.color,i==2?this.offset:0);
                scene.meshes.put(button.textureKey+i,new GDGlesMesh(gl,image,button));
            }
        }
    }

    final HashMap<String,GDGlesPrompt> prompts=new HashMap<>();
    final HashMap<String,GDGlesLabel> labels=new HashMap<>();
    private final HashMap<GlesButton,Panel> panels=new HashMap<>();
    String clickName="";
    int pendingScene=-1;
    boolean push;
    boolean pop;
    double clockScale=1;
    private final HashMap<String,Double> timers=new HashMap<>();
    private final HashMap<Integer,Boolean> triggers=new HashMap<>();
    private final ArrayList<Integer> visited=new ArrayList<>();
    private final GDSceneSelection rectangleSelection=new GDSceneSelection();
    private final HashMap<GlesActor,GDSceneGridPath> navigation=new HashMap<>();
    String lastPressedKey="";
    float wheel;
    boolean releasedRight;
    boolean secondaryTouch;
    boolean secondaryRelease;
    boolean pinchEnabled;
    boolean pinching;
    private float pairX;
    private float pairY;

    void touchPair(final boolean active,final float x,final float y) {
        this.pinching=this.pinchEnabled && active;
        if (this.pinching) {
            this.pairX=x;
            this.pairY=y;
            this.pointerOwner=-1;
            this.pressed=false;
            this.releasedLeft=false;
        }
    }

    double pinchCenter(final boolean horizontal) {
        return this.plane(this.pairX,this.pairY,0)[horizontal ? 0 : 1];
    }
    final GDSceneRecords records=new GDSceneRecords(this.numbers,this.strings,rows -> new JSONArray(rows).toString());
    double rayX;
    double rayY;
    double rayZ;

    void overlayProxy(final String name,final double x,final double y,final double width,final double height) {
        final ArrayList<String> aliases=new ArrayList<>();
        for (final String group:this.groups.keySet()) {
            if (this.belongs(name,group)) { aliases.add(group); }
        }
        final GlesActor proxy=new GlesActor(name,"",aliases.toArray(new String[0]),false,false,false,x,y,0,width,height,0,0,0);
        proxy.overlay=true;
        proxy.hasFace=false;
        this.add(proxy);
    }

    void addReticle(final double x,final double y,final String color,final boolean follow,final String layer) {
        this.widgets.reticle(x,y,color,follow,layer);
    }

    void addSlot(final String name,final String image,final double x,final double y,
            final double width,final double height,final String layer) {
        final GlesButton slot=new GlesButton(name,"",image,x,y,width,height,0,0);
        slot.layer=layer;
        slot.overlay=true;
        this.buttons.add(slot);
        this.add(slot);
    }

    final ArrayList<GDGlesChoiceDialog> dialogs=new ArrayList<>();

    boolean dialogChoice(final String name,final int index) {
        for (final GDGlesChoiceDialog dialog:this.dialogs) {
            if (dialog.name.equals(name) && this.layerVisible(dialog.layer) && dialog.choice==index) { return true; }
        }
        return false;
    }

    boolean layerVisible(final String name) { return !this.hiddenLayers.contains(name); }
    void openLayer(final String name,final boolean show) {
        if (show) { this.hiddenLayers.remove(name); }
        else if (!this.hiddenLayers.contains(name)) { this.hiddenLayers.add(name); }
    }
    String labelText(final String name) { return this.labels.get(name).value; }

    void setCenter(final String name,final double x,final double y) {
        if (this.emitters.containsKey(name)) { this.emit(name,x,y); return; }
        if (this.labels.containsKey(name)) {
            final GDGlesLabel label=this.labels.get(name);
            label.centered=true;
            label.x=x;
            label.y=y-label.size*0.5;
            return;
        }
        for (final GlesButton button:this.buttons) {
            if (button.name.equals(name)) {
                button.move(x-button.width*0.5+button.originX,y-button.height*0.5+button.originY);
                return;
            }
        }
        final GlesActor item=this.first(name);
        item.move(item.x+x-item.centerX(),item.y+y-item.centerY());
    }

    boolean inRange(final String name,final String other,final double radius,final boolean beforeNearest) {
        if (this.count(other)==0) { return false; }
        final GlesActor target=this.first(other);
        if (!beforeNearest && this.selection.containsKey(name)) {
            final GlesActor item=this.first(name);
            return Math.hypot(item.centerX()-target.centerX(),item.centerY()-target.centerY())<=radius;
        }
        for (final GlesActor candidate:this.matching(name)) {
            if (Math.hypot(candidate.centerX()-target.centerX(),candidate.centerY()-target.centerY())<=radius) {
                this.selection.put(name,candidate);
                return true;
            }
        }
        return false;
    }

    boolean fullscreen=true;
    boolean rightHeld;

    void snapRotation(final GlesActor actor) {
        final double offset=actor.cameraConfig.length>4 ? actor.cameraConfig[4] : 0;
        this.yaw=Math.toRadians((this.targeted ? this.targetAngle : actor.angle)+offset);
    }

    boolean segment(final String name,final double x,final double y,final double z,
            final double targetX,final double targetY,final double targetZ) {
        final double dx=targetX-x;
        final double dy=targetY-y;
        final double dz=targetZ-z;
        final double length=Math.sqrt(dx*dx+dy*dy+dz*dz);
        if (length==0) { return false; }
        return this.cast(name,length,new double[]{x,y,z},new double[]{dx/length,dy/length,dz/length},false);
    }

    boolean cameraRay(final String name,final double distance) {
        final double slope=Math.cos(this.pitch);
        return this.cast(name,distance,new double[]{this.cameraX,this.cameraY,this.cameraZ},
                new double[]{slope*Math.cos(this.yaw),slope*Math.sin(this.yaw),-Math.sin(this.pitch)},false);
    }

    boolean cursorRay(final String name,final double distance) {
        final double dx=(this.pointerX/this.width-0.5)*this.screenWidth/this.focalLength;
        final double dy=(this.pointerY/this.height-0.5)*this.screenHeight/this.focalLength;
        final double forward=Math.cos(this.pitch)-dy*Math.sin(this.pitch);
        final double norm=1/Math.sqrt(1+dx*dx+dy*dy);
        final double[] origin={this.cameraX,this.cameraY,this.cameraZ};
        final double[] direction={norm*(forward*Math.cos(this.yaw)-dx*Math.sin(this.yaw)),
                norm*(forward*Math.sin(this.yaw)+dx*Math.cos(this.yaw)),
                -norm*(Math.sin(this.pitch)+dy*Math.cos(this.pitch))};
        return this.cast(name,distance,origin,direction,true);
    }

    boolean ray(final String name,final double x,final double y,final double z,
            final double heading,final double elevation,final double limit) {
        final double angle=Math.toRadians(heading);
        final double pitch=Math.toRadians(elevation);
        final double slope=Math.cos(pitch);
        return this.cast(name,limit,new double[]{x,y,z},
                new double[]{Math.cos(angle)*slope,Math.sin(angle)*slope,Math.sin(pitch)},false);
    }

    private boolean cast(final String name,final double distance,final double[] origin,
            final double[] direction,final boolean cursor) {
        double best=distance;
        this.selection.remove(name);
        for (final GlesActor actor:this.matching(name)) {
            final double hit=actor.hit(origin,direction);
            if (hit<=best) {
                best=hit;
                this.selection.put(name,actor);
            }
        }
        if (!this.selection.containsKey(name)) { return false; }
        this.rayX=origin[0]+direction[0]*best;
        this.rayY=origin[1]+direction[1]*best;
        this.rayZ=origin[2]+direction[2]*best;
        this.rayDistance=best;
        final GlesActor actor=this.first(name);
        this.picked.clear();
        this.picked.add(actor);
        this.selection.put(actor.name,actor);
        if (cursor || this.releasedLeft) { Log.d(GDGlesScene.TAG,"Selected "+actor.name+" via ray "+this.rayX+","+this.rayY+","+this.rayZ); }
        return true;
    }

    double overlayCoordinate(final GlesActor actor,final boolean horizontal,final double offset) {
        return this.project(actor.centerX(),actor.centerY(),actor.z+actor.depth+offset,horizontal);
    }

    double project(final double worldX,final double worldY,final double worldZ,final boolean horizontal) {
        final double x=worldX-this.cameraX;
        final double y=worldY-this.cameraY;
        final double z=worldZ-this.cameraZ;
        final double forward=x*Math.cos(this.yaw)+y*Math.sin(this.yaw);
        final double depth=forward*Math.cos(this.pitch)-z*Math.sin(this.pitch);
        if (depth<=0) { return -1; }
        if (horizontal) { return this.width*(0.5+this.focalLength*(y*Math.cos(this.yaw)-x*Math.sin(this.yaw))/(depth*this.screenWidth)); }
        return this.height*(0.5-this.focalLength*(forward*Math.sin(this.pitch)+z*Math.cos(this.pitch))/(depth*this.screenHeight));
    }

    boolean inView(final GlesActor actor) {
        final double x=this.overlayCoordinate(actor,true,-actor.depth/2);
        final double y=this.overlayCoordinate(actor,false,-actor.depth/2);
        return x>=0 && x<this.width && y>=0 && y<this.height;
    }


    void selectUnits(final String name,final String add,final String subtract) {
        this.rectangleSelection.update(this.pieces,name,this.pressed,this.cursorX,this.cursorY,this.key(add),this.key(subtract));
        if (this.releasedLeft) {
            int count=0;
            for (final GlesActor item:this.matching(name)) {
                if (item.selectedUnit) { count++; }
            }
            Log.i(GDGlesScene.TAG,"Selected "+count+" "+name);
        }
    }

    private GDSceneGridPath.Navigation navigationProvider = GDSceneGridPath.GRID;

    final void useNavigation(final GDSceneGridPath.Navigation provider) {
        provider.terrain(this.surfaces);
        this.navigationProvider = provider;
    }

    GDSceneGridPath navigator(final String name) { return this.navigator(this.first(name)); }
    private static final class GlesGridCallbacks implements GDSceneHeightQuery, GDSceneTerrainAvailable, Runnable {
        private final GDGlesScene scene;
        private final GlesActor actor;

        GlesGridCallbacks(final GDGlesScene scene, final GlesActor actor) {
            this.scene = scene;
            this.actor = actor;
        }

        public double applyAsDouble(final double x, final double y) {
            return this.scene.terrainZ(x, y);
        }

        public boolean getAsBoolean() {
            return !this.scene.surfaces.isEmpty();
        }

        public void run() {
            Log.i(GDGlesScene.TAG, "Path " + this.actor.name + " from " + this.actor.x + "," + this.actor.y
                    + " at pointer " + this.scene.cursorX + "," + this.scene.cursorY);
        }
    }

    GDSceneGridPath navigator(final GlesActor actor) {
        GDSceneGridPath path = this.navigation.get(actor);
        if (path == null) {
            final GlesGridCallbacks callbacks = new GlesGridCallbacks(this, actor);
            path = new GDSceneGridPath(this.pieces, actor, callbacks, callbacks, callbacks);
            path.provider(this.navigationProvider);
            this.navigation.put(actor, path);
        }
        return path;
    }

    void fadeText(final String name,final double duration) {
        for (int i=this.captions.size()-1;i>=0;i--) {
            final Caption caption=this.captions.get(i);
            if (caption.name.equals(name)) { caption.duration=duration; break; }
        }
    }

    void centerLabel(final String name,final double x) {
        for (final GDGlesLabel label:this.labels.values()) {
            if (this.belongs(label.name,name)) { label.centered=true; label.x=x; }
        }
        for (final GlesButton button:this.buttons) {
            if (this.belongs(button.name,name)) { button.x=x-button.width*0.5+button.originX; }
        }
        for (final GlesActor actor:this.pieces) {
            if (actor.matches(name) && actor.depth==0) { actor.x=x-actor.width*0.5; }
        }
    }

    void centerOverlay(final String name) {
        for (final GlesButton button:this.buttons) {
            if (button.name.equals(name)) {
                button.move((this.width-button.width)/2,(this.height-button.height)/2);
            }
        }
    }

    final GDSceneHeightFields fields=new GDSceneHeightFields();
    final HashMap<String,String> unresolved=new HashMap<>();

    boolean atCoordinate(final String name,final boolean horizontal,final double coordinate) {
        if (this.fields.has(name)) { return this.fields.pick(name,horizontal,coordinate); }
        return (horizontal ? this.first(name).x : this.first(name).y)==coordinate;
    }

    void createObject(final String name,final double x,final double y) {
        if (this.fields.has(name)) { this.fields.create(name,x,y); return; }
        if (this.unresolved.containsKey(name)) { throw new IllegalArgumentException("Undeclared resource "+this.unresolved.get(name)+" for "+name); }
        if (this.emitters.containsKey(name)) {
            this.emit(name,x,y);
            Log.i(GDGlesScene.TAG,"Particle burst "+name+" count="+this.emitters.get(name).count+" xy="+x+","+y);
            return;
        }
        if (this.floatingLabels.contains(name)) {
            this.captions.add(new Caption(name,x,y,this.elapsed));
            return;
        }
        this.create(name,name,x,y);
        this.selection.put(name,this.last());
    }

    void deletePicked(final String name) {
        if (this.selection.containsKey(name)) {
            final GlesActor actor=this.first(name);
            this.navigation.remove(actor);
            this.tracking.remove(actor);
        }
        // Keep a picked object's variables readable by subsequent actions in the same event.
        if (this.overlays.enabled && this.selection.containsKey(name)) {
            this.pieces.remove(this.selection.get(name));
        } else {
            this.events.remove(name);
        }
        this.sets.clear();
        this.placements.removeAbsent();
        Log.d(GDGlesScene.TAG,"Delete "+name+" remaining="+this.count(name));
    }

    protected void moveTowardObject(final String name,final String targetName,final double speed,
            final boolean persistent,final boolean selected,final double seconds) {
        if (this.count(targetName)==0) { return; }
        this.moveToward(name,this.centerX(targetName),this.centerY(targetName),speed,persistent,selected,seconds);
    }

    private void forces(final double seconds) {
        this.fired.clear();
        for (int i=this.pieces.size()-1;i>=0;i--) {
            final GlesActor actor=this.pieces.get(i);
            actor.x+=actor.persistentX*seconds;
            actor.y+=actor.persistentY*seconds;
            if (actor.outsideBorder<0 || this.screenWidth<=0 || this.screenHeight<=0) { continue; }
            final double x=this.project(actor.centerX(),actor.centerY(),actor.centerZ(),true);
            final double y=this.project(actor.centerX(),actor.centerY(),actor.centerZ(),false);
            if (actor.outside(x,y,this.width,this.height)) {
                this.pieces.remove(i);
                this.sets.clear();
                this.selection.values().removeIf(item -> item==actor);
                this.expired++;
            }
        }
    }

    private void advanceRoutes(final double seconds) {
        for (final GlesActor item:this.navigation.keySet()) {
            final GDSceneGridPath path=this.navigation.get(item);
            final boolean moving=!path.arrived();
            path.move(seconds);
            if (moving && path.arrived()) { Log.i(GDGlesScene.TAG,"Arrival "+item.name+" "+item.x+","+item.y); }
        }
    }


    void pushScene(final int scene) { this.push=true; this.pendingScene=scene; }
    void popScene() { this.pop=true; }
    boolean once(final int key,final boolean condition) {
        this.visited.add(key);
        final boolean prior=Boolean.TRUE.equals(this.triggers.get(key));
        this.triggers.put(key,condition);
        return condition && !prior;
    }
    void resetTimer(final String key) { this.timers.put(key,this.elapsed); }
    void removeTimer(final String key) { this.timers.remove(key); }
    double timer(final String key) { return this.elapsed-this.timers.getOrDefault(key,this.elapsed); }
    double roundDigits(final double value,final double places) {
        final double scale=Math.pow(10,places);
        return Math.round(value*scale)/scale;
    }
    String displayNumber(final double value) {
        return value==(long)value ? Long.toString((long)value) : Double.toString(value);
    }

    void addPanel(final String name,final double x,final double y,final double width,final double height,
            final String idle,final String hover,final String pressed,final String label,final double size,
            final String color,final double offset,final double left,final double top,final double right,final double bottom) {
        final GlesButton button=new GlesButton(name,"",idle,x,y,width,height,0,0);
        button.textureKey="#panel:"+this.buttons.size();
        this.buttons.add(button);
        this.panels.put(button,new Panel(new String[]{idle,hover,pressed},label,size,color,offset,
                new int[]{(int)left,(int)top,(int)right,(int)bottom}));
    }

    void activatePanel(final String name,final boolean active) {
        for (final GlesButton button:this.buttons) {
            if (button.matches(name) || this.belongs(button.name,name)) { button.interactive=active; }
        }
    }

    boolean activePanel(final String name) {
        for (final GlesButton button : this.buttons) {
            if (button.interactive && this.belongs(button.name,name)) { return true; }
        }
        return false;
    }

    void controlFrame(final String name,final String animation) {
        this.strings.put("$frame."+name,animation);
        for (final GlesButton button : this.buttons) {
            if (button.name.equals(name)) { button.visible=button.animation.equals(animation) && this.variable("$hidden."+name)==0; }
        }
    }

    void moveControl(final String prefix,final Iterable<GDGlesLabel> captions,final String key,final double coordinate,final boolean horizontal) {
        final double delta=coordinate-this.variable(key);
        this.numbers.put(key,coordinate);
        for (final GlesButton item : this.buttons) {
            if (!item.name.startsWith(prefix)) { continue; }
            if (horizontal) { item.x+=delta; } else { item.y+=delta; }
        }
        for (final GDGlesLabel item : captions) {
            if (!item.name.startsWith(prefix)) { continue; }
            if (horizontal) { item.x+=delta; } else { item.y+=delta; }
        }
    }

    void freeTextures(final GL10 gl) {
        for (final GDGlesMesh mesh:this.meshes.values()) { mesh.release(gl); }
        this.meshes.clear();
    }

    void visible(final String name,final boolean visible) {
        if (this.placements.visible(name,visible)) { return; }
        for (final GlesStick stick:this.sticks) {
            if (stick.base.matches(name)) { stick.visible=visible; }
        }
        if (this.markers.containsKey(name)) { this.marker(name).visible=visible; }
        if (this.labels.containsKey(name)) { this.labels.get(name).visible=visible; }
        for (final GlesButton button:this.buttons) {
            if (button.matches(name)) { button.visible=visible; }
        }
        if (this.lamps.containsKey(name)) { Log.d(GDGlesScene.TAG,"Light "+name+" visible="+visible); }
        if (this.selection.containsKey(name)) { this.first(name).visible=visible; }
        else {
            for (final GlesActor actor:this.matching(name)) { actor.visible=visible; }
        }
    }
    boolean isShown(final String name) {
        if (this.markers.containsKey(name)) { return this.marker(name).visible; }
        if (this.labels.containsKey(name)) { return this.labels.get(name).visible; }
        for (final GlesButton button:this.buttons) {
            if (button.matches(name)) { return button.visible; }
        }
        return this.count(name)>0 && this.first(name).visible;
    }

    void baseLayer(final String name) {
        for (final GlesActor actor:this.matching(name)) { actor.layer=""; actor.overlayFov=0; }
    }

    void intensity(final String name,final double value) {
        if (this.selection.containsKey(name)) { this.first(name).brightness=value; }
        else {
            for (final GlesActor lamp:this.matching(name)) { lamp.brightness=value; }
        }
        Log.d(GDGlesScene.TAG,"Light "+name+" power="+value);
    }
    double centerX(final String name) {
        if (this.unplaced(name)) { return 0; }
        if (this.markers.containsKey(name)) { return this.marker(name).x+this.dimension(name,true)/2; }
        return this.first(name).centerX();
    }
    double centerY(final String name) {
        if (this.unplaced(name)) { return 0; }
        if (this.markers.containsKey(name)) { return this.marker(name).y+this.dimension(name,false)/2; }
        return this.first(name).centerY();
    }

    double dimension(final String name,final boolean width) {
        if (this.labels.containsKey(name)) {
            final GDGlesLabel label=this.labels.get(name);
            return width ? label.measure() : label.size;
        }
        final GlesActor item=this.markers.containsKey(name) ? this.marker(name).item() : this.first(name);
        return width ? item.width : item.height;
    }

    void position(final String name,final double x,final double y) {
        for (final GlesButton button:this.buttons) {
            if (button.name.equals(name)) {
                button.move(x-button.originX,y-button.originY);
                return;
            }
        }
        if (this.markers.containsKey(name)) {
            this.marker(name).x=x;
            this.marker(name).y=y;
        } else if (this.selection.containsKey(name)) {
            this.selection.get(name).move(x,y);
        } else {
            for (final GlesActor actor:this.matching(name)) { actor.move(x,y); }
        }
    }

    void discard(final String name) {
        this.sets.clear();
        for (int i=this.pieces.size()-1;i>=0;i--) {
            if (this.pieces.get(i).matches(name)) { this.pieces.remove(i); }
        }
    }

    void outline(final String name,final boolean enabled) {
        for (final GlesButton button:this.buttons) {
            if (button.matches(name)) { button.outlined=enabled; }
        }
    }

    boolean overButton(final String name) {
        if (this.widgets.hasLabel(name)) { return this.widgets.hit(name,this.pointerX,this.pointerY); }
        if (this.selection.containsKey(name)) {
            final GlesActor actor=this.selection.get(name);
            return Math.abs(this.cursorX-actor.centerX())<=actor.width/2 && Math.abs(this.cursorY-actor.centerY())<=actor.height/2;
        }
        return this.hit>=0 && this.buttons.get(this.hit).matches(name);
    }

    private int hitButton(final float x,final float y) {
        final double u=x*this.width/this.screenWidth;
        final double v=y*this.height/this.screenHeight;
        for (int i=this.buttons.size()-1;i>=0;i--) {
            final GlesButton button=this.buttons.get(i);
            if (!button.visible || !button.interactive || !this.layerVisible(button.layer)) { continue; }
            if (u>=button.x && u<button.x+button.width && v>=button.y && v<button.y+button.height) { return i; }
        }
        return -1;
    }

    boolean overlaps(final String name,final String group) {
        if (this.fields.has(group)) { return Double.isFinite(this.fields.height(group,this.centerX(name),this.centerY(name))); }
        if (this.bombs.enabled() && this.selection.containsKey(group) && !this.selection.containsKey(name)) {
            final GlesActor selected=this.selection.get(group);
            for (final GlesActor other : this.pieces) {
                if (other.matches(name) && this.overlapPair(selected,other)) {
                    this.selection.put(name,other);
                    return true;
                }
            }
            return false;
        }
        if ((this.overlays.enabled || this.bombs.enabled()) && this.selection.containsKey(name)) {
            final GlesActor selected=this.selection.get(name);
            for (final GlesActor other : this.pieces) {
                if (other!=selected && other.matches(group) && this.overlapPair(selected,other)) {
                    this.selection.put(group,other);
                    return true;
                }
            }
            return false;
        }
        if (!this.markers.containsKey(name)) { return this.events.overlap(name,group); }
        final GlesActor image=this.marker(name).item();
        for (final GlesActor piece:this.pieces) {
            if (!piece.matches(group)) { continue; }
            final double x=piece.x+(piece.model ? 0 : piece.width/2);
            final double y=piece.y+(piece.model ? 0 : piece.height/2);
            if (Math.abs(this.centerX(name)-x)<(image.width+piece.width)/2
                    && Math.abs(this.centerY(name)-y)<(image.height+piece.height)/2) { return true; }
        }
        return false;
    }

    void create(final String group,final String animation,final double x,final double y) {
        final GlesActor template=this.templates.get(animation);
        if (template==null || !template.matches(group)) { throw new IllegalArgumentException("Unknown template "+animation); }
        final GlesActor actor=new GlesActor(animation,template.asset,template.groups,template.model,
                template.draggable,template.repeat,x,y,template.z,template.width,template.height,template.depth,
                template.angle,template.rotationY);
        actor.modelRotationX=template.modelRotationX;
        actor.meshShiftY=template.meshShiftY;
        actor.meshShiftZ=template.meshShiftZ;
        actor.modelRotationZ=template.modelRotationZ;
        actor.variables.putAll(this.templateDefaults.getOrDefault(template,template.variables));
        actor.textureKey=template.textureKey;
        actor.originX=template.originX;
        actor.originY=template.originY;
        actor.hasFace=template.hasFace;
        actor.solid=template.solid;
        actor.front=template.front;
        actor.topTexture=template.topTexture;
        actor.leftTexture=template.leftTexture;
        actor.rightTexture=template.rightTexture;
        actor.tileScale=template.tileScale;
        actor.overlayFov=template.overlayFov;
        actor.overlayAmbient=template.overlayAmbient;
        actor.outsideBorder=template.outsideBorder;
        actor.shotCooldown=template.shotCooldown;
        actor.rotateShot=template.rotateShot;
        actor.shotLayer=template.shotLayer;
        actor.topRepeat=template.topRepeat;
        actor.transparent=template.transparent;
        actor.centerAtOrigin=template.centerAtOrigin;
        actor.centeredZ=template.centeredZ;
        actor.initialStrings.putAll(template.initialStrings);
        actor.copyPhysics(template);
        for (final GDSceneCar3D control:template.carControllers) { actor.carControllers.add(control.copyFor(actor)); }
        actor.cameraConfig=template.cameraConfig;
        if (actor.cameraConfig.length>0) { this.activateCamera(actor,true); }
        this.add(actor);
        if (this.navigation.containsKey(template)) {
            this.navigator(actor).copySettings(this.navigation.get(template));
        }
        this.selection.put(group,actor);
        Log.i(GDGlesScene.TAG,"Create "+animation+" "+x+","+y+" actors="+this.pieces.size());
    }

    private boolean blankKey(final GlesButton button) throws IOException {
        final String file=button.asset;
        if (!button.interactive || file.length()<9 || !Character.isLetterOrDigit(file.charAt(0))
                || "_ -".indexOf(file.charAt(1))<0 || !file.regionMatches(true,2,"button",0,6)
                || "._ -".indexOf(file.charAt(8))<0) { return false; }
        try (final InputStream input=this.assets.open(GDGlesScene.ROOT+file)) {
            final Bitmap image=BitmapFactory.decodeStream(input);
            if (image==null) { throw new IOException("Invalid key image "+file); }
            try {
                int low=255;
                int high=0;
                for (int y=image.getHeight()/4;y<3*image.getHeight()/4;y++) {
                    for (int x=image.getWidth()/4;x<3*image.getWidth()/4;x++) {
                        final int pixel=image.getPixel(x,y);
                        if ((pixel>>>24)<128) { continue; }
                        final int level=((pixel>>16&255)+2*(pixel>>8&255)+(pixel&255))/4;
                        low=Math.min(low,level);
                        high=Math.max(high,level);
                    }
                }
                return low<=high && high-low<32;
            } finally {
                image.recycle();
            }
        }
    }

    private boolean indistinguishable(final GlesButton button,final GlesButton other) throws IOException {
        if (!button.name.equals(other.name) || button.animation.isEmpty() || button.animation.equals(other.animation)) { return false; }
        if (button.asset.equals(other.asset)) { return true; }
        try (final InputStream left=this.assets.open(GDGlesScene.ROOT+button.asset);
                final InputStream right=this.assets.open(GDGlesScene.ROOT+other.asset)) {
            final Bitmap first=BitmapFactory.decodeStream(left);
            final Bitmap second=BitmapFactory.decodeStream(right);
            try {
                return first!=null && second!=null && first.sameAs(second);
            } finally {
                if (first!=null) { first.recycle(); }
                if (second!=null) { second.recycle(); }
            }
        }
    }

    // Multiple animation states may deliberately share a replacement button skin.
    // Keep the packaged assets intact and distinguish the choices at texture upload.
    private void resolveCaptions() throws IOException {
        for (final GlesButton button:this.buttons) {
            if (this.blankKey(button)) {
                button.caption=button.asset.substring(0,1);
                button.textureKey=button.asset+"#key";
            }
            // A non-interactive slot containing several labels acts as a panel.
            if (button.overlay && !button.interactive) {
                int captions=0;
                for (final GDGlesLabel label:this.labels.values()) {
                    if (label.layer.equals(button.layer) && label.x>=button.x && label.x<button.x+button.width
                            && label.y>=button.y && label.y<button.y+button.height) { captions++; }
                }
                if (captions>1) {
                    button.panelBackground=true;
                    button.textureKey=button.asset+"#background-panel";
                }
            }
            for (final GlesButton other:this.buttons) {
                if (!this.indistinguishable(button,other)) { continue; }
                button.caption=button.animation;
                button.textureKey=button.asset+"#label:"+button.caption;
                for (final GlesMarker marker:this.markers.values()) {
                    if (!marker.frames.containsKey(button.animation)) { continue; }
                    final GlesActor preview=marker.frames.get(button.animation);
                    if (button.asset.equals(preview.asset)) {
                        preview.borderOnly=true;
                        preview.textureKey=button.asset+"#border";
                    }
                }
                break;
            }
        }
    }

    void prepareTemplates(final GL10 gl) throws Exception {
        for (final String image : this.faceAssets) {
            this.prepare(gl,new GlesActor("",image,new String[0],false,false,false,0,0,0,1,1,1,0,0));
        }
        for (final GlesActor template:this.templates.values()) {
            // A placed body can request continuous collision detection without being a shot.
            this.hasProjectileBodies|=template.bullet && (!this.spheres.customSolver || !this.pieces.contains(template));
            if (!template.eye && !template.asset.isEmpty() && (template.model || !this.meshes.containsKey(template.textureKey))) {
                this.prepare(gl,template);
            }
        }
    }

    void prepare(final GL10 gl,final GlesActor actor) throws Exception {
        if (!actor.model && actor.depth>1) {
            actor.textureKey=actor.asset+"#box:"+actor.topTexture+":"+actor.width+":"+actor.height+":"+actor.depth;
        }
        if (!this.meshes.containsKey(actor.textureKey)) {
            this.meshes.put(actor.textureKey,new GDGlesMesh(gl,this.assets,actor,this));
        }
        final GDGlesMesh mesh=this.meshes.get(actor.textureKey);
        if (actor.model || actor.fit) { mesh.fit(actor); }
        if (actor.width<=0) { actor.width=mesh.imageWidth; }
        if (actor.height<=0) { actor.height=mesh.imageHeight; }
    }

    private final HashMap<GlesActor,HashMap<String,Double>> templateDefaults=new HashMap<>();
    private final HashMap<Emitter,GlesActor> particleImages=new HashMap<>();

    private void drawParticles(final GL10 gl) {
        for (final Particle particle:this.particles) {
            final double x=this.project(particle.x,particle.y,particle.z,true);
            final double y=this.project(particle.x,particle.y,particle.z,false);
            if (x<0 || y<0 || x>this.width || y>this.height) { continue; }
            final Emitter emitter=particle.emitter;
            final GlesActor image=this.particleImages.get(emitter);
            final float progress=(float)(particle.age/particle.life);
            for (int i=0;i<3;i++) {
                image.tint[i]=emitter.startColor[i]+progress*(emitter.endColor[i]-emitter.startColor[i]);
            }
            image.opacity=1-progress;
            image.move(x-image.width/2,y-image.height/2);
            this.meshes.get(image.textureKey).draw(gl,image);
        }
    }

    private void drawControls(final GL10 gl) {
        for (final GlesMarker marker:this.markers.values()) {
            if (!marker.visible) { continue; }
            final GlesActor image=marker.item();
            image.move(marker.x,marker.y);
            this.meshes.get(image.textureKey).draw(gl,image);
        }
        if (!this.overlays.enabled && this.buttons.isEmpty() && this.sticks.isEmpty() && this.labels.isEmpty() && this.prompts.isEmpty() && this.particles.isEmpty() && this.dialogs.isEmpty()) { return; }
        gl.glDisable(GL10.GL_DEPTH_TEST);
        gl.glMatrixMode(GL10.GL_PROJECTION);
        gl.glPushMatrix();
        gl.glLoadIdentity();
        gl.glOrthof(0,this.width,-this.height,0,-2,2);
        gl.glMatrixMode(GL10.GL_MODELVIEW);
        gl.glLoadIdentity();
        if (this.overlays.enabled) {
            for (final GlesActor actor:this.pieces) {
                if (!actor.overlay && !actor.model && actor.depth==0 && actor.visible && !actor.asset.isEmpty()) {
                    this.meshes.get(actor.textureKey).draw(gl,actor);
                }
            }
        }
        for (final GlesButton button:this.buttons) {
            if (!button.visible || !this.layerVisible(button.layer)) { continue; }
            gl.glPushMatrix();
            gl.glTranslatef((float)this.shakeOffset(button.name,1),(float)-this.shakeOffset(button.name,2),0);
            if (this.panels.containsKey(button)) {
                final boolean hover=this.hit>=0 && this.buttons.get(this.hit)==button;
                this.meshes.get(button.textureKey+(hover ? this.pressed ? 2 : 1 : 0)).draw(gl,button);
            } else {
                final String skin=!button.checked.isEmpty() && this.tool(button.name).equals(button.animation) ? button.checked : button.textureKey;
                this.meshes.get(skin).draw(gl,button);
            }
            if (button.outlined) {
                gl.glPushMatrix();
                gl.glTranslatef((float)button.x,(float)-button.y,0);
                gl.glScalef((float)button.width,(float)button.height,1);
                gl.glDisable(GL10.GL_TEXTURE_2D);
                gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
                gl.glDisableClientState(GL10.GL_COLOR_ARRAY);
                gl.glColor4f(1,1,1,1);
                gl.glLineWidth(3);
                this.border.rewind();
                gl.glVertexPointer(3,GL10.GL_FLOAT,0,this.border);
                gl.glDrawArrays(GL10.GL_LINE_LOOP,0,4);
                gl.glPopMatrix();
            }
            gl.glPopMatrix();
        }
        this.drawParticles(gl);
        this.widgets.draw(gl);
        for (final GDGlesPrompt prompt:this.prompts.values()) { prompt.draw(gl); }
        this.tweens.draw(gl);
        for (final GDGlesChoiceDialog dialog:this.dialogs) {
            if (this.layerVisible(dialog.layer)) { dialog.draw(gl,this); }
        }
        for (final GDGlesLabel label:this.labels.values()) {
            if (this.layerVisible(label.layer) && !this.floatingLabels.contains(label.name)) { label.draw(gl,this); }
        }
        for (int i=this.captions.size()-1;i>=0;i--) {
            final Caption caption=this.captions.get(i);
            final double age=this.elapsed-caption.start;
            if (age>=caption.duration) { this.captions.remove(i); continue; }
            final GDGlesLabel label=this.labels.get(caption.name);
            label.x=caption.x+this.shakeOffset(label.name,1);
            label.y=caption.y+this.floatingOffset(label.name,age)+this.shakeOffset(label.name,2);
            label.opacity=(float)(1-age/caption.duration);
            label.draw(gl,this);
        }
        for (final GlesStick stick:this.sticks) {
            if (!stick.visible || !this.layerVisible(stick.layer)) { continue; }
            this.meshes.get(stick.base.asset).draw(gl,stick.base);
            this.meshes.get(stick.thumb.asset).draw(gl,stick.thumb);
        }
        gl.glMatrixMode(GL10.GL_PROJECTION);
        gl.glPopMatrix();
        gl.glMatrixMode(GL10.GL_MODELVIEW);
        gl.glEnable(GL10.GL_DEPTH_TEST);
    }

    static class GlesActor extends GDSceneBody {
        final String asset;
        String textureKey;
        String caption="";
        boolean borderOnly;
        boolean panelBackground;
        final String[] groups;
        final boolean draggable;
        final boolean repeat;
        boolean overlay;
        float opacity=1;
        String leftTexture="";
        String rightTexture="";
        String topTexture="";
        boolean topRepeat;
        boolean solid;
        boolean front;
        boolean hasFace=true;
        boolean transparent;
        boolean casts;
        boolean eye;
        boolean fit;


        double tileScale=1;
        float[] tint={1,1,1};
        double brightness;
        private String key="";
        private String ease="";
        private double from;
        private double to;
        private double duration;
        private double elapsed;

        GlesActor(final String name,final String asset,final String[] groups,final boolean model,
                final boolean draggable,final boolean repeat,final double x,final double y,final double z,
                final double width,final double height,final double depth,final double angle,final double rotationY) {
            super(name,model,angle);
            this.asset=asset;
            this.textureKey=asset;
            this.groups=groups;
            this.draggable=draggable;
            this.repeat=repeat;
            this.move(x,y);
            this.z=z;
            this.width=width;
            this.height=height;
            this.depth=depth;
            this.angle=angle;
            this.rotationY=rotationY;
        }

        boolean matches(final String name) {
            if (name.equals(this.name)) { return true; }
            for (final String group:this.groups) {
                if (name.equals(group)) { return true; }
            }
            return false;
        }



        void snap(final double width,final double height,final double dx,final double dy) {
            this.move(dx+width*Math.round((this.x-dx)/width),dy+height*Math.round((this.y-dy)/height));
        }

        boolean finished(final String name) { return this.scaleFinished(name) || this.valueFinished(name); }
        boolean hasTween(final String name) { return this.valueKey.equals(name) || this.scaleKey.equals(name) || this.key.equals(name); }
        void removeTween(final String name) {
            this.stopValue(name,false);
            if (name.equals(this.scaleKey)) { this.scaleKey=""; }
            if (name.equals(this.key)) { this.key=""; }
        }

        void tweenZ(final String name,final double target,final String ease,final double duration) {
            this.key=name;
            this.from=this.z;
            this.to=target;
            this.ease=ease;
            this.duration=duration;
            this.elapsed=0;
        }

        void tick(final GDGlesScene scene,final double seconds) {
            this.advanceTurn(scene.elapsed);

            if (this.key.isEmpty()) { return; }
            this.elapsed+=seconds;
            final double progress=this.duration<=0 ? 1 : Math.min(1,this.elapsed/this.duration);
            final double fraction="easeInQuad".equals(this.ease) ? progress*progress
                    : "easeInCubic".equals(this.ease) ? progress*progress*progress
                    : "easeOutQuad".equals(this.ease) ? progress*(2-progress) : progress;
            this.z=this.from+(this.to-this.from)*fraction;
            if (progress>=1) {
                final String finished=this.key;
                this.key="";
                scene.completed(this,finished);
            }
        }
    }

    protected GDGlesScene nextScene(final int index) throws Exception { return this; }
    protected void start() {}
    protected void frame(final double seconds) {}
    protected void dragged(final GlesActor actor) {}
    protected void dropped(final GlesActor actor) {}
    protected void completed(final GlesActor actor,final String key) {}
    protected void clicked(final GlesButton button) {}

    static float[] color(final String rgb) {
        final String[] parts=rgb.split(";");
        return new float[]{Integer.parseInt(parts[0])/255f,Integer.parseInt(parts[1])/255f,Integer.parseInt(parts[2])/255f};
    }

    static double randomStep(final double low,final double high,final double step) {
        if (step<=0) { return low; }
        return low+step*Math.floor(Math.random()*(1+Math.floor((high-low)/step)));
    }

    void registerIllumination(final String name,final String type,final double level) {
        this.effects.put(name,type);
        this.intensity.put(name,level);
    }

    void light(final double angle,final double elevation) {
        final double horizontal=Math.cos(Math.toRadians(elevation));
        this.lightX=(float)(horizontal*Math.cos(Math.toRadians(angle)));
        this.lightY=(float)(-horizontal*Math.sin(Math.toRadians(angle)));
        this.lightZ=(float)Math.sin(Math.toRadians(elevation));
    }

    private final HashMap<String,ArrayList<String>> groups=new HashMap<>();
    final GDScenePlacements<GlesActor,GlesButton> placements=new GDScenePlacements<>(this,this.buttons,this.groups.keySet(),
            button -> this.overlayProxy(button.name,button.x,button.y,button.width,button.height),
            (button,visible) -> button.visible=visible);
    void addToGroup(final String name,final String member) {
        if (!this.groups.containsKey(name)) { this.groups.put(name,new ArrayList<>()); }
        this.groups.get(name).add(member);
    }

    @Override protected void add(final GlesActor piece) { super.add(piece); this.sets.clear(); }

    void fitModel(final GlesActor actor) { actor.fit=true; }

    void camera(final GlesActor view) {
        view.eye=true;
        this.cameraX=view.x+(view.model ? 0 : view.width/2);
        this.cameraY=view.y+(view.model ? 0 : view.height/2);
        this.cameraZ=view.z;
        this.yaw=Math.toRadians(view.angle);
        this.pitch=Math.toRadians(view.rotationY);
        if (this.litBoxes) { Log.d(GDGlesScene.TAG,"Camera eye "+this.cameraX+","+this.cameraY+","+this.cameraZ); }
    }

    void sound(final String name,final double volume,final double rate) {
        if (this.audio.containsKey(name)) {
            final float gain=(float)this.soundLevel(volume);
            this.sounds.play(this.audio.get(name),gain,gain,1,0,(float)rate);
        }
    }

    void release() { this.sounds.release(); }

    @Override
    public void onSurfaceCreated(final GL10 gl,final EGLConfig config) {
        this.meshes.clear();
        try {
            if (this.surfaces.isEmpty()) {
                for (final GDGlesTerrain.Factory factory:this.terrains) { this.surfaces.add(factory.create(this.assets)); }
            }
            if (!this.started) {
                if (!this.configured) {
                    this.cameraX=this.width/2.0;
                    this.cameraY=this.height/2.0;
                    this.cameraZ=this.height/(2*Math.tan(Math.toRadians(this.fov/2)));
                }
                for (final String name:this.assets.list("gdscene3d")) {
                    if (name.endsWith(".wav") || name.endsWith(".ogg") || name.endsWith(".mp3")) {
                        try (final AssetFileDescriptor fd=this.assets.openFd(GDGlesScene.ROOT+name)) {
                            this.audio.put(name,this.sounds.load(fd,1));
                        } catch (final IOException failure) {
                            Log.w(GDGlesScene.TAG,"Cannot preload "+name,failure);
                        }
                    }
                }
                if (this.overlays.enabled) {
                    for (final GlesActor template:this.templates.values()) {
                        this.templateDefaults.put(template,new HashMap<>(template.variables));
                    }
                }
                this.start();
                this.started=true;
            }
            if (this.litBoxes) {
                this.vegetation.prepare(this,gl,this.surfaces);
                this.lighting.initialize(this,gl);
                if (!this.buttons.isEmpty() || !this.labels.isEmpty()) {
                    if (this.overlays3D.isEmpty()) { this.overlays3D.add(new GDGlesOverlay()); }
                    this.overlays3D.get(0).initialize(this);
                }
                this.previous=System.nanoTime();
                return;
            }
            for (final GlesStick stick:this.sticks) {
                this.prepare(gl,stick.base);
                this.prepare(gl,stick.thumb);
                stick.move(stick.x,stick.y);
            }
            for (final GDGlesTerrain terrain:this.surfaces) { terrain.upload(gl,this); }
            this.vegetation.prepare(this,gl,this.surfaces);
            if (this.waves.isEmpty()) {
                for (final GDGlesWater.Factory factory:this.water) { this.waves.add(factory.create(this.assets)); }
            }
            this.backgrounds.clear();
            if (!this.backdrop.isEmpty()) {
                final GlesActor image=new GlesActor("",this.backdrop,new String[0],false,false,true,0,0,0,this.width,this.height,0,0,0);
                image.textureKey=this.backdrop+"#background";
                this.prepare(gl,image);
                this.backgrounds.add(image);
            }
            this.faces.clear();
            if (!this.sky.isEmpty()) {
                final GDGlesSky textures=new GDGlesSky(this.assets,this.sky);
                for (int i=0;i<this.sky.size();i++) {
                    final GlesActor face=new GlesActor("",this.sky.get(i),new String[0],false,false,false,0,0,0,2,2,0,0,0);
                    face.textureKey=face.asset+"#sky"+i;
                    this.meshes.put(face.textureKey,new GDGlesMesh(gl,textures.texture(i),face));
                    this.faces.add(face);
                }
            }
            for (final GlesActor piece:this.pieces) {
                if (piece.sphere && piece.pushable) {
                    this.spheres.active=true;
                    piece.centerAtOrigin=true;
                }
                if (piece.eye || piece.overlay || piece.asset.isEmpty()) { continue; }
                this.prepare(gl,piece);
                for (final GDSceneTurret joint:piece.turrets) {
                    for (final String file:new String[]{joint.top,joint.barrel}) {
                        this.prepare(gl,new GlesActor("",file,new String[0],true,false,false,0,0,0,1,1,1,0,0));
                    }
                }
            }
            this.prepareTemplates(gl);
            this.particleImages.clear();
            for (final Emitter emitter:this.emitters.values()) {
                final GlesActor image=new GlesActor("",emitter.image,new String[0],false,false,false,
                        0,0,0,emitter.size,emitter.size,0,0,0);
                image.overlay=true;
                this.prepare(gl,image);
                this.particleImages.put(emitter,image);
            }
            this.widgets.prepare(gl);
            for (final GDGlesChoiceDialog dialog:this.dialogs) { dialog.prepare(gl,this); }
            for (final GDGlesPrompt prompt:this.prompts.values()) { prompt.prepare(gl); }
            this.resolveCaptions();
            for (final GlesButton button:this.buttons) {
                if (this.panels.containsKey(button)) {
                    this.panels.get(button).upload(this,gl,button);
                    continue;
                }
                this.prepare(gl,button);
                if (!button.checked.isEmpty()) {
                    this.prepare(gl,new GlesActor("",button.checked,new String[0],false,false,false,0,0,0,1,1,1,0,0));
                }
                final GDGlesMesh mesh=this.meshes.get(button.textureKey);
                if (!button.overlay && !button.originApplied) {
                    button.move(button.x-button.originX*button.width/mesh.imageWidth,
                            button.y-button.originY*button.height/mesh.imageHeight);
                    button.originApplied=true;
                }
            }
            for (final GlesMarker marker:this.markers.values()) {
                for (final GlesActor pose:marker.frames.values()) { this.prepare(gl,pose); }
            }
        } catch (final Exception failure) {
            throw new IllegalStateException("Cannot prepare "+this.title,failure);
        }
        gl.glEnable(GL10.GL_DEPTH_TEST);
        gl.glDepthFunc(GL10.GL_LEQUAL);
        gl.glEnable(GL10.GL_BLEND);
        gl.glBlendFunc(GL10.GL_SRC_ALPHA,GL10.GL_ONE_MINUS_SRC_ALPHA);
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
        gl.glClearColor(this.background[0],this.background[1],this.background[2],1);
        this.previous=System.nanoTime();
        Log.i(GDGlesScene.TAG,this.title+" ready, actors="+this.pieces.size()+" meshes="+this.meshes.size());
    }

    @Override
    public void onSurfaceChanged(final GL10 gl,final int width,final int height) {
        this.screenWidth=width;
        this.screenHeight=height;
        this.adaptViewport(width,height);
        // Preserve the authored horizontal field on narrow portrait devices.
        final double scale=Math.min(1,(double)width*this.height/(height*this.width));
        this.focalLength=height*scale/(2*Math.tan(Math.toRadians(this.fov/2)));
        final double vertical=2*Math.toDegrees(Math.atan(height/(2*this.focalLength)));
        if (this.litBoxes) {
            this.lighting.resize(width,height,vertical,this.near,this.far);
            return;
        }
        gl.glViewport(0,0,width,height);
        gl.glMatrixMode(GL10.GL_PROJECTION);
        gl.glLoadIdentity();
        GLU.gluPerspective(gl,(float)vertical,(float)width/height,(float)this.near,(float)this.far);
        gl.glMatrixMode(GL10.GL_MODELVIEW);
    }

    @Override
    public void onDrawFrame(final GL10 gl) {
        final long now=System.nanoTime();
        final double dt=Math.min(0.1,(now-this.previous)*1e-9);
        this.previous=now;
        this.elapsed+=dt*this.clockScale;
        this.events.update();
        this.tweens.advance(dt*this.clockScale);
        this.widgets.update(dt*this.clockScale);
        for (final GlesActor actor:this.pieces) {
            actor.advanceScale(dt*this.clockScale);
            actor.advanceValue(dt*this.clockScale);
        }
        this.advanceParticles(dt*this.clockScale);
        this.platformMotion.advance(dt*this.clockScale);
        this.ballistics.update(dt*this.clockScale,this.terrainIndices.keySet());
        this.spheres.step(dt*this.clockScale,this.hasProjectileBodies,!this.controllers.isEmpty());
        if (this.spheres.customSolver) {
            this.lastPhysicsReport += dt;
            if (this.lastPhysicsReport >= 2) {
                this.lastPhysicsReport = 0;
                Log.d(GDGlesScene.TAG, this.spheres.statistics() + " strikes=" + this.spheres.strikes);
            }
        }
        this.bombs.advance(dt*this.clockScale);
        this.forces(dt*this.clockScale);
        this.advanceRoutes(dt*this.clockScale);
        this.picked.clear();
        this.visited.clear();
        for (final GDGlesPrompt prompt:this.prompts.values()) { prompt.begin(); }
        this.placements.begin();
        this.frame(dt*this.clockScale);
        this.placements.release();
        for (final GDGlesChoiceDialog dialog:this.dialogs) { dialog.choice=-1; }
        this.pendingStick=-1;
        this.justPressed=false;
        this.firstFrame=false;
        this.contactsLast.clear();
        this.contactsLast.addAll(this.contactsNow);
        this.contactsNow.clear();
        for (final GDSceneCharacterMotion<GlesActor> control:this.controllers) { control.update(dt*this.clockScale); }
        if (!this.controllers.isEmpty() && this.tracking.isEmpty()) {
            this.lastReport+=dt;
            if (this.lastReport>=2) {
                this.lastReport=0;
                Log.d(GDGlesScene.TAG,"First-person eye "+this.cameraX+","+this.cameraY+","+this.cameraZ
                        +" yaw="+this.viewAngle()+" pitch="+this.viewPitch()+" jumps="+this.jumps+" landings="+this.landings+" forces="+this.forces+" contacts="+this.contacts);
            }
        }
        for (final GlesActor actor:this.pieces) {
            for (final GDSceneCar3D controller:actor.carControllers) { controller.update(dt*this.clockScale); }
        }
        this.triggers.keySet().retainAll(this.visited);
        this.platforms(dt*this.clockScale);
        if (this.shots>0 && !this.fired.isEmpty()) {
            Log.d(GDGlesScene.TAG,"Fire "+this.fired+" shots="+this.shots+" expired="+this.expired+" bursts="+this.bursts);
        }
        if (this.restartTime>=0 && this.elapsed>=this.restartTime) {
            Log.i(GDGlesScene.TAG,"Restart "+this.title);
            this.pendingScene=-2;
        }
        if (this.selection.get(this.clickName) instanceof GlesButton) { this.selection.remove(this.clickName); }
        this.wheel=0;
        this.clickName="";
        this.deltaX=0;
        this.deltaY=0;
        this.releasedLeft=false;
        this.releasedRight=false;
        this.events.released.clear();
        this.keyEdges.clear();
        if (!this.tracking.isEmpty()) { this.follow(dt); }
        if (this.spheres.active) {
            this.lastReport+=dt;
            if (this.lastReport>=2) {
                this.lastReport=0;
                for (final GlesActor piece:this.pieces) {
                    if (piece.sphere) { Log.d(GDGlesScene.TAG,"Body "+piece.name+" xyz="+piece.x+","+piece.y+","+piece.z+" contacts="+this.spheres.strikes); }
                }
            }
        }
        final float x=(float)this.cameraX;
        final float y=(float)-this.cameraY;
        final float z=(float)this.cameraZ;
        final float a=(float)Math.cos(this.yaw);
        final float b=(float)-Math.sin(this.yaw);
        final float c=(float)Math.cos(this.pitch);
        final float s=(float)Math.sin(this.pitch);
        if (this.litBoxes) {
            this.updateLights();
            this.lighting.draw(this,x,y,z,a,b,c,s);
            for (final GDGlesOverlay overlay:this.overlays3D) { overlay.draw(this,this.hit,this.elapsed); }
            return;
        }
        gl.glClear(GL10.GL_COLOR_BUFFER_BIT|GL10.GL_DEPTH_BUFFER_BIT);
        gl.glLoadIdentity();
        if (!this.backgrounds.isEmpty()) { this.drawBackdrop(gl); }
        if (this.fogDensity>0 || this.fogFar>this.fogNear) {
            System.arraycopy(this.fogColor,0,this.fog,0,3);
            gl.glEnable(GL10.GL_FOG);
            if (this.fogFar>this.fogNear) {
                gl.glFogf(GL10.GL_FOG_MODE,GL10.GL_LINEAR);
                gl.glFogf(GL10.GL_FOG_START,this.fogNear);
                gl.glFogf(GL10.GL_FOG_END,this.fogFar);
            } else {
                gl.glFogf(GL10.GL_FOG_MODE,GL10.GL_EXP2);
                gl.glFogf(GL10.GL_FOG_DENSITY,(float)this.fogDensity);
            }
            gl.glFogfv(GL10.GL_FOG_COLOR,this.fog,0);
        }
        if (this.cameraRoll!=0) { gl.glRotatef((float)this.cameraRoll,0,0,1); }
        if (this.elapsed<this.shakeUntil) {
            final float zoom=(float)this.overlayZoom("");
            gl.glScalef(zoom,zoom,1);
            gl.glTranslatef((float)(this.shakeX*Math.sin(97*this.elapsed)),(float)(this.shakeY*Math.sin(127*this.elapsed)),0);
            gl.glRotatef((float)(this.shakeAmplitude*Math.sin(this.elapsed*this.shakeFrequency*2*Math.PI)),0,0,1);
        }
        GLU.gluLookAt(gl,x,y,z,x+a*c,y+b*c,z-s,a*s,b*s,c);
        if (!this.faces.isEmpty()) { this.drawSky(gl); }
        for (final GDGlesTerrain terrain:this.surfaces) { terrain.draw(gl); }
        if (!this.fields.empty()) {
            gl.glDisable(GL10.GL_TEXTURE_2D);
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY);
            gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);
            gl.glEnableClientState(GL10.GL_COLOR_ARRAY);
            this.fields.draw((points,colors,indices,count) -> {
                gl.glVertexPointer(3,GL10.GL_FLOAT,0,points);
                gl.glColorPointer(4,GL10.GL_FLOAT,0,colors);
                gl.glDrawElements(GL10.GL_TRIANGLES,count,GL10.GL_UNSIGNED_SHORT,indices);
            });
            gl.glDisableClientState(GL10.GL_COLOR_ARRAY);
            gl.glColor4f(1,1,1,1);
        }
        for (final GlesActor actor:this.pieces) { actor.tick(this,dt); }
        for (int pass=0;pass<2;pass++) {
            gl.glDepthMask(pass==0);
            for (final GlesActor actor:this.pieces) {
                if (actor.transparent!=(pass==1)) { continue; }
                if (actor.overlayFov>0 || actor.overlay || (this.overlays.enabled && !actor.model && actor.depth==0)) { continue; }
                if (actor.model && !this.tracking.isEmpty() && this.occluded(actor)) { continue; }
                if (!actor.transparent && actor.encloses(this.cameraX,this.cameraY,this.cameraZ)) { continue; }
                if (!actor.eye && actor.hasFace && actor.visible && !actor.asset.isEmpty()) {
                    final double base=actor.angle;
                    if (actor.shakeUntil>this.elapsed) { actor.angle+=4*Math.sin(380*this.elapsed); }
                    final GDGlesMesh mesh=this.meshes.get(actor.frontTexture.isEmpty()?actor.textureKey:actor.frontTexture);
                    if (actor.turrets.isEmpty()) { mesh.draw(gl,actor); }
                    else {
                        final GDSceneTurret joint=actor.turrets.get(0);
                        mesh.drawTurret(gl,actor,joint,this.meshes.get(joint.top),this.meshes.get(joint.barrel));
                    }
                    actor.angle=base;
                }
            }
        }
        gl.glDepthMask(true);
        this.vegetation.draw(gl);
        for (final GDGlesWater surface:this.waves) { surface.draw(gl,this.elapsed); }
        if (this.fogDensity>0 || this.fogFar>this.fogNear) { gl.glDisable(GL10.GL_FOG); }
        this.drawForeground(gl);
        this.drawControls(gl);
    }

    double screenAspect() { return (double)this.screenWidth/Math.max(1,this.screenHeight); }

    private void drawForeground(final GL10 gl) {
        boolean started=false;
        for (final GlesActor actor:this.pieces) {
            if (!actor.model || actor.overlayFov<=0 || !actor.visible || !this.layerVisible(actor.layer) || actor.eye || actor.asset.isEmpty()) { continue; }
            if (!started) {
                gl.glClear(GL10.GL_DEPTH_BUFFER_BIT);
                gl.glMatrixMode(GL10.GL_PROJECTION);
                gl.glPushMatrix();
                gl.glMatrixMode(GL10.GL_MODELVIEW);
                gl.glPushMatrix();
                started=true;
            }
            gl.glMatrixMode(GL10.GL_PROJECTION);
            gl.glLoadIdentity();
            GLU.gluPerspective(gl,(float)actor.overlayFov,(float)this.screenAspect(),(float)this.near,(float)this.far);
            gl.glMatrixMode(GL10.GL_MODELVIEW);
            gl.glLoadIdentity();
            gl.glTranslatef(-this.width/2f,this.height/2f,(float)-this.overlayDistance(actor));
            this.meshes.get(actor.textureKey).draw(gl,actor);
        }
        if (started) {
            gl.glPopMatrix();
            gl.glMatrixMode(GL10.GL_PROJECTION);
            gl.glPopMatrix();
            gl.glMatrixMode(GL10.GL_MODELVIEW);
        }
    }

    float brightness(final float x,final float y,final float z) {
        return (float)Math.min(1,this.ambient+this.direct*Math.max(0,this.lightX*x+this.lightY*y+this.lightZ*z));
    }

    private double[] plane(final float x,final float y,final double z) {
        final double focal=this.focalLength;
        final double right=(x-this.screenWidth/2.0)/focal;
        final double down=(y-this.screenHeight/2.0)/focal;
        final double scale=(this.cameraZ-z)/(Math.sin(this.pitch)+down*Math.cos(this.pitch));
        final double forward=Math.cos(this.pitch)-down*Math.sin(this.pitch);
        return new double[]{this.cameraX+scale*(forward*Math.cos(this.yaw)-right*Math.sin(this.yaw)),
            this.cameraY+scale*(forward*Math.sin(this.yaw)+right*Math.cos(this.yaw))};
    }

    void touch(final int action,final float x,final float y) {
        if (!this.started || this.screenHeight==0) { return; }
        if (this.pointerLocked && action==MotionEvent.ACTION_MOVE) {
            // Relative drags feed the scene's pointer deltas. No browser or system pointer grab.
            this.deltaX+=x*this.width/this.screenWidth-this.pointerX;
            this.deltaY+=y*this.height/this.screenHeight-this.pointerY;
        }
        this.pointerX=x*this.width/this.screenWidth;
        this.pointerY=y*this.height/this.screenHeight;
        if (this.widgets.touch(action,this.pointerX,this.pointerY)) { return; }
        this.releasedRight = action == MotionEvent.ACTION_UP && this.secondaryRelease;
        this.releasedLeft = action == MotionEvent.ACTION_UP && !this.releasedRight;
        if (this.releasedLeft) {
            for (final GDGlesChoiceDialog dialog:this.dialogs) {
                if (!this.layerVisible(dialog.layer)) { continue; }
                dialog.release(this.pointerX,this.pointerY);
                if (dialog.choice>=0) { Log.i(GDGlesScene.TAG,"Dialog "+dialog.name+" choice="+dialog.choice); }
            }
        }
        final double[] ground=this.plane(x,y,0);
        this.cursorX=ground[0];
        this.cursorY=ground[1];
        if (this.spheres.active && action==MotionEvent.ACTION_UP) {
            Log.d(GDGlesScene.TAG,"Pointer release "+this.cursorX+","+this.cursorY);
            for (final GlesActor body:this.pieces) {
                if (body.kinematic) { Log.d(GDGlesScene.TAG,"Kinematic "+body.name+" "+body.x+","+body.y); }
            }
        }
        final int before=this.hit;
        this.hit=this.hitButton(x,y);
        this.pressed=action==MotionEvent.ACTION_DOWN || action==MotionEvent.ACTION_MOVE;
        if (this.releasedLeft && this.hit>=0 && before==this.hit && this.selected<0) {
            final GlesButton button=this.buttons.get(this.hit);
            if (button.overlay) { this.selection.put(button.name,button); }
            this.clickName=button.name;
            this.clickFlipped=button.flippedX;
            if (!button.checked.isEmpty()) {
                this.tool(button.name,this.tool(button.name).equals(button.animation) ? "None" : button.animation);
            }
            this.placements.choose(button);
            this.clicked(button);
            Log.i(GDGlesScene.TAG,"Button "+button.name+" "+button.animation+" outlined="+button.outlined);
        }
        if (action==MotionEvent.ACTION_DOWN) {
            if (this.hit>=0) { return; }
            if (!this.markers.isEmpty() || !this.navigation.isEmpty()) { this.frame(0); }
            for (int index=this.pieces.size()-1;index>=0;index--) {
                final GlesActor actor=this.pieces.get(index);
                if (!actor.draggable) { continue; }
                final double[] hit=this.plane(x,y,actor.z+actor.depth/2);
                if (Math.abs(hit[0]-actor.x)>actor.width/2 || Math.abs(hit[1]-actor.y)>actor.height/2) { continue; }
                this.selected=index;
                this.grabX=actor.x-ground[0];
                this.grabY=actor.y-ground[1];
                this.dragged(actor);
                Log.i(GDGlesScene.TAG,"Drag "+actor.name+" "+actor.x+","+actor.y);
                break;
            }
        } else if (this.selected>=0) {
            final GlesActor actor=this.pieces.get(this.selected);
            if (action!=MotionEvent.ACTION_CANCEL) { actor.move(ground[0]+this.grabX,ground[1]+this.grabY); }
            if (action!=MotionEvent.ACTION_MOVE) {
                this.dropped(actor);
                Log.i(GDGlesScene.TAG,"Drop "+actor.name+" "+actor.x+","+actor.y);
                this.selected=-1;
            }
        }
    }
}
