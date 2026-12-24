package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.Iterator;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;
import org.jbox2d.collision.shapes.CircleShape;
import org.jbox2d.collision.shapes.PolygonShape;
import org.jbox2d.common.Vec2;
import org.jbox2d.dynamics.Body;
import org.jbox2d.dynamics.BodyDef;
import org.jbox2d.dynamics.BodyType;
import org.jbox2d.dynamics.FixtureDef;
import org.jbox2d.dynamics.World;
import org.jbox2d.dynamics.contacts.ContactEdge;
import org.jbox2d.dynamics.joints.Joint;
import org.jbox2d.dynamics.joints.MouseJoint;
import org.jbox2d.dynamics.joints.MouseJointDef;
import org.jbox2d.dynamics.joints.RevoluteJointDef;

/** One Box2D world per active scene. Only layouts with Physics2 request this class. */
public final class GDPhysicsWorld {
    private final World world = new World(new Vec2(0, 9.8f));
    private final Body fixed = this.world.createBody(new BodyDef());
    private final IdentityHashMap<GDGameLayer, Entry> bodies = new IdentityHashMap<>();
    private final HashMap<Integer, Joint> joints = new HashMap<>();
    private final HashMap<String, Config> templates = new HashMap<>();
    private int sequence;
    private float scale = 100;
    private int frame;

    private static final class Config {
        final BodyDef body = new BodyDef();
        final FixtureDef fixture = new FixtureDef();
        boolean circle;
        double width;
        double height;
        double offsetX;
        double offsetY;
        boolean draggable;
        String button = "Left";
        double force;
        double frequency;
        double damping;
    }

    private static final class Entry {
        final Body body;
        final Config config;
        int x;
        int y;
        short angle;
        int seen;
        int dragId;

        Entry(final Body body, final Config config, final GDObject object) {
            this.body = body;
            this.config = config;
            this.x = object.X();
            this.y = object.Y();
            this.angle = object.Angle();
        }
    }

    boolean ready() { return this.frame > 0; }

    public void begin(final double scale, final double gravityX, final double gravityY) {
        if (this.frame == 0) {
            this.scale = scale > 0 ? (float)scale : 100;
            this.world.setGravity(new Vec2((float)gravityX,(float)gravityY));
            this.world.setAutoClearForces(false);
        }
        this.frame++;
    }

    public void bind(final BasicArrayList layers, final String name, final String bodyType, final String shape,
            final double width, final double height, final double offsetX, final double offsetY,
            final double density, final double friction, final double restitution, final double gravityScale,
            final double linearDamping, final double angularDamping, final boolean fixedRotation,
            final boolean bullet, final boolean canSleep, final int category, final int mask,
            final boolean draggable, final String button, final double force, final double frequency, final double damping) throws Exception {
        if (!this.templates.containsKey(name)) {
            final Config config = new Config();
            config.body.type = "Static".equals(bodyType) ? BodyType.STATIC : "Kinematic".equals(bodyType) ? BodyType.KINEMATIC : BodyType.DYNAMIC;
            config.body.bullet = bullet;
            config.body.fixedRotation = fixedRotation;
            config.body.allowSleep = canSleep;
            config.body.gravityScale = (float)gravityScale;
            config.body.linearDamping = (float)linearDamping;
            config.body.angularDamping = (float)angularDamping;
            config.fixture.filter.categoryBits = category;
            config.fixture.filter.maskBits = mask;
            config.fixture.density = (float)Math.max(0,density);
            config.fixture.friction = (float)Math.max(0,friction);
            config.fixture.restitution = (float)Math.max(0,restitution);
            config.circle = "Circle".equals(shape);
            config.width = width;
            config.height = height;
            config.offsetX = offsetX;
            config.offsetY = offsetY;
            config.draggable = draggable;
            config.button = button;
            config.force = force;
            config.frequency = frequency;
            config.damping = damping;
            this.templates.put(name, config);
        }
        for (int i=0; i<layers.size(); i++) {
            final GDGameLayer layer = (GDGameLayer)layers.get(i);
            if (layer.isDestroyed()) { continue; }
            final Entry entry = this.attach(layer, name);
            final GDObject object = layer.gdObject;
            entry.seen = this.frame;
            if (entry.x != object.X() || entry.y != object.Y() || entry.angle != object.Angle()) {
                entry.body.setTransform(this.center(object),(float)Math.toRadians(object.Angle()));
                entry.body.setAwake(true);
            }
        }
    }

    private Vec2 point(final double x, final double y) {
        return new Vec2((float)(x / this.scale), (float)(y / this.scale));
    }

    private Vec2 center(final GDObject object) {
        return this.point(object.X()+object.width*0.5, object.Y()+object.height*0.5);
    }

    private Entry attach(final GDGameLayer layer, final String name) {
        if (this.bodies.containsKey(layer)) { return this.bodies.get(layer); }
        final Config config = this.templates.get(name);
        if (config == null) { throw new IllegalStateException("Missing Physics2 definition " + name); }
        final GDObject object = layer.gdObject;
        config.body.position.set(this.center(object));
        config.body.angle = (float)Math.toRadians(object.Angle());
        final Body body = this.world.createBody(config.body);
        if (config.circle) {
            final CircleShape circle = new CircleShape();
            circle.m_p.set(this.point(config.offsetX, config.offsetY));
            final double radius = config.width > 0 ? config.width : (object.width+object.height)*0.25;
            circle.m_radius = (float)(Math.max(0.1,radius)/this.scale);
            config.fixture.shape = circle;
        } else {
            final PolygonShape rectangle = new PolygonShape();
            final double w = config.width > 0 ? config.width : object.width;
            final double h = config.height > 0 ? config.height : object.height;
            rectangle.setAsBox((float)(Math.max(0.1,w)*0.5/this.scale), (float)(Math.max(0.1,h)*0.5/this.scale),
                    this.point(config.offsetX, config.offsetY), 0);
            config.fixture.shape = rectangle;
        }
        body.createFixture(config.fixture);
        final Entry entry = new Entry(body,config,object);
        entry.seen = this.frame;
        this.bodies.put(layer,entry);
        return entry;
    }

    private int add(final Joint joint) {
        final int id = ++this.sequence;
        this.joints.put(id,joint);
        joint.getBodyB().setAwake(true);
        return id;
    }

    int mouse(final GDGameLayer layer, final double x, final double y, final double force, final double frequency, final double damping) {
        final MouseJointDef joint = new MouseJointDef();
        joint.bodyA = this.fixed;
        joint.bodyB = this.attach(layer,layer.gdObject.name).body;
        joint.target.set(this.point(x,y));
        joint.maxForce = (float)Math.max(0,force);
        joint.frequencyHz = frequency > 0 ? (float)frequency : 1;
        joint.dampingRatio = (float)Math.max(0,damping);
        return this.add(this.world.createJoint(joint));
    }

    void target(final int id, final double x, final double y) {
        if (this.joints.get(id) instanceof MouseJoint) {
            ((MouseJoint)this.joints.get(id)).setTarget(this.point(x,y));
        }
    }

    void remove(final int id) {
        if (this.joints.containsKey(id)) { this.world.destroyJoint(this.joints.remove(id)); }
    }

    int pivot(final GDGameLayer layer, final double x, final double y, final boolean limit, final double reference,
            final double lower, final double upper, final boolean motor, final double speed, final double torque) {
        final RevoluteJointDef joint = new RevoluteJointDef();
        joint.initialize(this.fixed,this.attach(layer,layer.gdObject.name).body,this.point(x,y));
        joint.referenceAngle = (float)Math.toRadians(reference);
        joint.enableLimit = limit;
        joint.lowerAngle = (float)Math.toRadians(lower);
        joint.upperAngle = (float)Math.toRadians(upper);
        joint.enableMotor = motor;
        joint.motorSpeed = (float)Math.toRadians(speed);
        joint.maxMotorTorque = (float)torque;
        return this.add(this.world.createJoint(joint));
    }

    void dynamic(final GDGameLayer layer) {
        this.attach(layer,layer.gdObject.name).body.setType(BodyType.DYNAMIC);
    }

    void force(final GDGameLayer layer, final double strength, final double x, final double y, final double px, final double py) {
        final Body body = this.attach(layer,layer.gdObject.name).body;
        final Vec2 direction = this.point(x,y).sub(body.getPosition());
        if (direction.normalize() > 0) { body.applyForce(direction.mulLocal((float)strength),this.point(px,py)); }
    }

    boolean touching(final GDGameLayer layer, final ArrayList<GDGameLayer> others) {
        if (!this.bodies.containsKey(layer)) { return false; }
        for (ContactEdge edge = this.bodies.get(layer).body.getContactList(); edge != null; edge = edge.next) {
            if (!edge.contact.isTouching()) { continue; }
            for (final GDGameLayer other : others) {
                if (this.bodies.containsKey(other) && this.bodies.get(other).body == edge.other) { return true; }
            }
        }
        return false;
    }

    public void step(final GDInstructionState state, final long elapsed) throws Exception {
        final Iterator<GDGameLayer> it = this.bodies.keySet().iterator();
        while (it.hasNext()) {
            final GDGameLayer layer = it.next();
            final Entry entry = this.bodies.get(layer);
            if (entry.seen != this.frame || layer.isDestroyed()) {
                final Iterator<Joint> joints = this.joints.values().iterator();
                while (joints.hasNext()) {
                    if (joints.next().getBodyB() == entry.body) { joints.remove(); }
                }
                this.world.destroyBody(entry.body);
                it.remove();
                continue;
            }
            final Config config = entry.config;
            if (!config.draggable) { continue; }
            if (entry.dragId == 0 && state.touchStarted && state.pointerDown(config.button) && state.pressing(layer)) {
                entry.dragId = this.mouse(layer,state.pointerX(),state.pointerY(),config.force,config.frequency,config.damping);
            }
            if (entry.dragId > 0) {
                if (state.pointerDown(config.button)) { this.target(entry.dragId,state.pointerX(),state.pointerY()); }
                else { this.remove(entry.dragId); entry.dragId = 0; }
            }
        }
        if (elapsed <= 0) { return; }
        final float seconds = Math.min(100,elapsed)/1000f;
        final int steps = Math.max(1,(int)Math.ceil(seconds*60));
        for (int frameIndex=0; frameIndex<steps; frameIndex++) { this.world.step(seconds/steps,8,4); }
        this.world.clearForces();
        for (final GDGameLayer layer : this.bodies.keySet()) {
            final Entry entry = this.bodies.get(layer);
            if (entry.body.getType() == BodyType.STATIC) { continue; }
            final GDObject object = layer.gdObject;
            final Vec2 position = entry.body.getPosition();
            entry.x = Math.round(position.x*this.scale-object.width*0.5f);
            entry.y = Math.round(position.y*this.scale-object.height*0.5f);
            entry.angle = (short)Math.round(Math.toDegrees(entry.body.getAngle()) % 360);
            layer.setPosition(entry.x, entry.y, layer.getZP());
            if (entry.angle != object.Angle()) { object.setAngle(entry.angle, layer); }
            layer.updateGDObject(elapsed);
            entry.angle = object.Angle();
        }
    }
}
