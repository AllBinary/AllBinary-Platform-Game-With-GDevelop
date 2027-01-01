/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.HashMap
import _root_.java.util.IdentityHashMap
import _root_.java.util.Iterator
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.game.layout.GDUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.jbox2d.collision.shapes.CircleShape
import _root_.org.jbox2d.collision.shapes.PolygonShape
import _root_.org.jbox2d.common.Vec2
import _root_.org.jbox2d.dynamics.Body
import _root_.org.jbox2d.dynamics.BodyDef
import _root_.org.jbox2d.dynamics.BodyType
import _root_.org.jbox2d.dynamics.FixtureDef
import _root_.org.jbox2d.dynamics.World
import _root_.org.jbox2d.dynamics.joints.FrictionJointDef
import _root_.org.jbox2d.dynamics.joints.GearJointDef
import _root_.org.jbox2d.dynamics.joints.Joint
import _root_.org.jbox2d.dynamics.joints.PrismaticJoint
import _root_.org.jbox2d.dynamics.joints.RevoluteJoint
import _root_.org.jbox2d.dynamics.joints.WheelJoint
import _root_.org.jbox2d.dynamics.joints.MouseJoint
import _root_.org.jbox2d.dynamics.joints.MouseJointDef
import _root_.org.jbox2d.dynamics.joints.RevoluteJointDef

/** One Box2D world per active scene. Only layouts with Physics2 request this class. */
final class GDPhysicsWorld {
    import _root_.org.allbinary.game.canvas.GDPhysicsWorld.{*}

    private val pool : GDPhysicsPool = new GDPhysicsPool()

    private val world : World = World.withPool(Vec2.of(0, 9.8f), this.pool)

    private val fixed : Body = this.world.createBody(new BodyDef())

    private val bodies : IdentityHashMap[GDGameLayer, Entry] = new IdentityHashMap[GDGameLayer, Entry]()

    private val contactQueries : ArrayList[Entry] = new ArrayList[Entry]()

    private val joints : HashMap[Integer, Joint] = new HashMap[Integer, Joint]()

    private val cameraTargets : HashMap[String, GDGameLayer] = new HashMap[String, GDGameLayer]()

    private val templates : HashMap[String, Config] = new HashMap[String, Config]()

    private var sequence : Int = scala.compiletime.uninitialized

    private var scale : Float = 100

    private var rate : Double = 1

    private var frame : Int = scala.compiletime.uninitialized

    private val drives : IdentityHashMap[Joint, Drive] = new IdentityHashMap[Joint, Drive]()

    private var inverseStep : Float = 60

    def followCamera(name : String, layer : GDGameLayer) : Unit = {
        this.cameraTargets.put(name, layer)
    }

    def timeScale() : Double = {
        return this.rate
    }

    def timeScale(rate : Double) : Unit = {
        if (rate >= 0) {
            this.rate = rate
        }
    }

    def gravity(x : Double, y : Double) : Unit = {
        this.world.setGravity(Vec2.of(x.toFloat, y.toFloat))

        {
            val iterator_N98815 = this.bodies.values().iterator()
            while (iterator_N98815.hasNext()) {
                val entry : Entry = iterator_N98815.next().asInstanceOf[Entry]
                entry.body.setAwake(true)
            }
        }
    }

    def ready() : Boolean = {
        return this.frame > 0
    }

    // pose with the same resting velocity as freshly created sprite instances.
    def restorePlacement(layer : GDGameLayer) : Unit = {
        if (!this.bodies.containsKey(layer)) {
            return
        }
        val entry : Entry = this.bodies.get(layer)
        val anyType : GDObject = layer.gdObject
        entry.x = anyType.X()
        entry.y = anyType.Y()
        entry.angle = anyType.Angle()
        entry.body.setTransform(this.center(anyType), Math.toRadians(entry.angle).toFloat)
        entry.body.setLinearVelocity(new Vec2())
        entry.body.setAngularVelocity(0)
        entry.body.setAwake(true)
    }

    def begin(scale : Double, gravityX : Double, gravityY : Double) : Unit = {
        this.cameraTargets.clear()
        if (this.frame == 0) {
            this.scale = (if (scale > 0) scale.toFloat else 100)
            this.world.setGravity(Vec2.of(gravityX.toFloat, gravityY.toFloat))
            this.world.setAutoClearForces(false)
        }
        this.frame += 1
    }

    def bind(layers : BasicArrayList, name : String, bodyType : String, shape : String, width : Double, height : Double, offsetX : Double, offsetY : Double, density : Double, friction : Double, restitution : Double, gravityScale : Double, linearDamping : Double, angularDamping : Double, fixedRotation : Boolean, bullet : Boolean, canSleep : Boolean, category : Int, mask : Int, draggable : Boolean, button : String, force : Double, frequency : Double, damping : Double) : Unit = {
        if (!this.templates.containsKey(name)) {
            val config : Config = new Config()
            config.body.`type` = (if ("Static".equals(bodyType)) BodyType.STATIC else (if ("Kinematic".equals(bodyType)) BodyType.KINEMATIC else BodyType.DYNAMIC))
            config.body.bullet = bullet
            config.body.fixedRotation = fixedRotation
            config.body.allowSleep = canSleep
            config.body.gravityScale = gravityScale.toFloat
            config.body.linearDamping = linearDamping.toFloat
            config.body.angularDamping = angularDamping.toFloat
            config.fixture.filter.categoryBits = category
            config.fixture.filter.maskBits = mask
            config.fixture.density = Math.max(0, density).toFloat
            config.fixture.friction = Math.max(0, friction).toFloat
            config.fixture.restitution = Math.max(0, restitution).toFloat
            config.circle = "Circle".equals(shape)
            config.width = width
            config.height = height
            config.offsetX = offsetX
            config.offsetY = offsetY
            config.draggable = draggable
            config.button = button
            config.force = force
            config.frequency = frequency
            config.damping = damping
            this.templates.put(name, config)
        }

        {
            var i : Int = 0
            while (i < layers.size()) {
                scala.util.boundary { (continue_N102060 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                    if (layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N102060)
                    }
                    val entry : Entry = this.attach(layer, name)
                    val anyType : GDObject = layer.gdObject
                    entry.seen = this.frame
                    if (((entry.x != anyType.X()) || (entry.y != anyType.Y())) || (entry.angle != anyType.Angle())) {
                        entry.body.setTransform(this.center(anyType), Math.toRadians(anyType.Angle()).toFloat)
                        entry.body.setAwake(true)
                    }
                }
                i += 1
            }
        }
    }

    def configureActivation(anyType : String, behavior : String) : Unit = {
        this.templates.get(anyType).activationName = behavior
    }

    def anchor(anyType : String, point : String, x : Double, y : Double) : Unit = {
        if (this.frame == 1) {
            this.templates.get(anyType).anchors.put(point, Vec2.of(x.toFloat, y.toFloat))
        }
    }

    def hasAnchor(layer : GDGameLayer, name : String) : Boolean = {
        return this.bodies.containsKey(layer) && ((this.bodies.get(layer).config.anchors.containsKey(name) || "Centre".equalsIgnoreCase(name)) || "Center".equalsIgnoreCase(name))
    }

    def anchorValue(layer : GDGameLayer, name : String, horizontal : Boolean) : Double = {
        val entry : Entry = this.bodies.get(layer)
        val anyType : GDObject = layer.gdObject
        if (!entry.config.anchors.containsKey(name)) {
            return (if (horizontal) anyType.CenterX() else anyType.CenterY())
        }
        val point : Vec2 = entry.config.anchors.get(name)
        val local : Vec2 = this.point((point.x * Math.abs(anyType.scaleX)) - (anyType.width * 0.5), (point.y * Math.abs(anyType.scaleY)) - (anyType.height * 0.5))
        val worldPoint : Vec2 = entry.body.getWorldPoint(local)
        return this.scale * ((if (horizontal) worldPoint.x else worldPoint.y))
    }

    private def point(x : Double, y : Double) : Vec2 = {
        return Vec2.of((x / this.scale).toFloat, (y / this.scale).toFloat)
    }

    private def center(anyType : GDObject) : Vec2 = {
        return this.point(anyType.X() + (anyType.width * 0.5), anyType.Y() + (anyType.height * 0.5))
    }

    private def attach(layer : GDGameLayer, name : String) : Entry = {
        if (this.bodies.containsKey(layer)) {
            return this.bodies.get(layer)
        }
        val config : Config = this.templates.get(name)
        if (config == null) {
            throw new IllegalStateException("Missing Physics2 definition " + name)
        }
        val anyType : GDObject = layer.gdObject
        config.body.position.set(this.center(anyType))
        config.body.angle = Math.toRadians(anyType.Angle()).toFloat
        val body : Body = this.world.createBody(config.body)
        if (config.circle) {
            val circle : CircleShape = new CircleShape()
            circle.m_p.set(this.point(config.offsetX, config.offsetY))
            val radius : Double = (if (config.width > 0) config.width else (anyType.width + anyType.height) * 0.25)
            circle.m_radius = (Math.max(0.1, radius) / this.scale).toFloat
            config.fixture.shape = circle
        } else {
            val rectangle : PolygonShape = new PolygonShape()
            val w : Double = (if (config.width > 0) config.width else anyType.width.toDouble)
            val h : Double = (if (config.height > 0) config.height else anyType.height.toDouble)
            rectangle.setAsOrientedBox(((Math.max(0.1, w) * 0.5) / this.scale).toFloat, ((Math.max(0.1, h) * 0.5) / this.scale).toFloat, this.point(config.offsetX, config.offsetY), 0)
            config.fixture.shape = rectangle
        }
        body.createFixture(config.fixture)
        val entry : Entry = new Entry(body, config, anyType)
        entry.seen = this.frame
        this.bodies.put(layer, entry)
        return entry
    }

    def connect(`type` : String, first : GDGameLayer, second : GDGameLayer, data : GDInstruction) : Int = {
        if (first eq second) {
            return 0
        }
        val a : Body = this.body(first)
        val b : Body = this.body(second)
        if (`type`.equals("Physics2::AddMotorJoint")) {
            val link : FrictionJointDef = new FrictionJointDef()
            link.bodyA = a
            link.bodyB = b
            link.collideConnected = GDPhysicsJoints.enabled(data.p(9))
            val drive : Drive = new Drive(data, this.scale)
            val handle : Joint = this.world.createJoint(link)
            this.drives.put(handle, drive)
            return this.add(handle)
        }
        return this.add(this.world.createJoint(GDPhysicsJoints.create(`type`, a, b, data, this.scale)))
    }

    def gear(data : GDInstruction) : Int = {
        val first : Joint = this.joints.get(Integer.valueOf(data.n(2).toInt))
        val second : Joint = this.joints.get(Integer.valueOf(data.n(3).toInt))
        if (((first eq second) || !(first.isInstanceOf[RevoluteJoint] || first.isInstanceOf[PrismaticJoint])) || !(second.isInstanceOf[RevoluteJoint] || second.isInstanceOf[PrismaticJoint])) {
            return 0
        }
        val gear : GearJointDef = new GearJointDef()
        gear.joint1 = first
        gear.joint2 = second
        gear.bodyA = first.getBodyB()
        gear.bodyB = second.getBodyB()
        gear.ratio = (if (data.p(4).length() == 0) 1 else data.n(4).toFloat)
        gear.collideConnected = GDPhysicsJoints.enabled(data.p(5))
        return this.add(this.world.createJoint(gear))
    }

    def sleeping(layer : GDGameLayer) : Boolean = {
        return this.bodies.containsKey(layer) && !this.body(layer).isAwake()
    }

    def firstJointBody(layer : GDGameLayer, id : Int) : Boolean = {
        return (this.joints.containsKey(Integer.valueOf(id)) && this.bodies.containsKey(layer)) && (this.joints.get(Integer.valueOf(id)).getBodyA() eq this.body(layer))
    }

    def changeGravityY(data : GDInstruction) : Unit = {
        this.gravity(this.world.getGravity().x, data.speedValue(this.world.getGravity().y, 2))
    }

    def jointValue(property : String, id : Int) : Double = {
        val joint : Joint = this.joints.get(Integer.valueOf(id))
        if (this.drives.containsKey(joint)) {
            val drive : Drive = this.drives.get(joint)
            if ("MotorJointOffsetX".equals(property)) {
                return drive.offset.x * this.scale
            }
            if ("MotorJointOffsetY".equals(property)) {
                return drive.offset.y * this.scale
            }
            if ("MotorJointAngularOffset".equals(property)) {
                return Math.toDegrees(drive.angle)
            }
            if ("MotorJointMaxForce".equals(property)) {
                return drive.force
            }
            if ("MotorJointMaxTorque".equals(property)) {
                return drive.torque
            }
            if ("MotorJointCorrectionFactor".equals(property)) {
                return drive.correction
            }
            return 0
        }
        return GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep)
    }

    def adjustJoint(`type` : String, data : GDInstruction) : Unit = {
        val id : Int = data.n(2).toInt
        if (!this.joints.containsKey(Integer.valueOf(id))) {
            return
        }
        val joint : Joint = this.joints.get(Integer.valueOf(id))
        val property : String = `type`.substring("Physics2::".length())
        joint.getBodyA().setAwake(true)
        joint.getBodyB().setAwake(true)
        if (property.startsWith("Enable")) {
            val enabled : Boolean = GDPhysicsJoints.enabled(data.p(3))
            if (joint.isInstanceOf[RevoluteJoint]) {
                if (property.equals("EnableRevoluteJointLimits")) {
                    (joint.asInstanceOf[RevoluteJoint]).enableLimit(enabled)
                } else if (property.equals("EnableRevoluteJointMotor")) {
                    (joint.asInstanceOf[RevoluteJoint]).enableMotor(enabled)
                }
            } else if (joint.isInstanceOf[PrismaticJoint]) {
                if (property.equals("EnablePrismaticJointLimits")) {
                    (joint.asInstanceOf[PrismaticJoint]).enableLimit(enabled)
                } else if (property.equals("EnablePrismaticJointMotor")) {
                    (joint.asInstanceOf[PrismaticJoint]).enableMotor(enabled)
                }
            } else if (joint.isInstanceOf[WheelJoint] && property.equals("EnableWheelJointMotor")) {
                (joint.asInstanceOf[WheelJoint]).enableMotor(enabled)
            }
        } else if (property.equals("RevoluteJointLimits") && joint.isInstanceOf[RevoluteJoint]) {
            val lower : Float = Math.toRadians(data.n(3)).toFloat
            val upper : Float = Math.toRadians(data.n(4)).toFloat
            if (lower <= upper) {
                (joint.asInstanceOf[RevoluteJoint]).setLimits(lower, upper)
            }
        } else if (property.equals("PrismaticJointLimits") && joint.isInstanceOf[PrismaticJoint]) {
            val lower : Float = data.n(3).toFloat / this.scale
            val upper : Float = data.n(4).toFloat / this.scale
            if (lower <= upper) {
                (joint.asInstanceOf[PrismaticJoint]).setLimits(lower, upper)
            }
        } else if (this.drives.containsKey(joint)) {
            val drive : Drive = this.drives.get(joint)
            if (property.equals("MotorJointOffset")) {
                drive.offset.setXY(data.n(3).toFloat / this.scale, data.n(4).toFloat / this.scale)
            } else {
                val value : Float = data.speedValue(this.jointValue(property, id), 3).toFloat
                if (property.equals("MotorJointMaxForce") && (value >= 0)) {
                    drive.force = value
                } else if (property.equals("MotorJointMaxTorque") && (value >= 0)) {
                    drive.torque = value
                } else if ((property.equals("MotorJointCorrectionFactor") && (value >= 0)) && (value <= 1)) {
                    drive.correction = value
                } else if (property.equals("MotorJointAngularOffset")) {
                    drive.angle = Math.toRadians(value).toFloat
                }
            }
        } else {
            GDPhysicsJointSettings.update(joint, property, data.speedValue(this.jointValue(property, id), 3), this.scale)
        }
    }

    private def add(joint : Joint) : Int = {
        val id : Int = { this.sequence += 1; this.sequence }
        this.joints.put(Integer.valueOf(id), joint)
        joint.getBodyB().setAwake(true)
        return id
    }

    def mouse(layer : GDGameLayer, x : Double, y : Double, force : Double, frequency : Double, damping : Double) : Int = {
        val joint : MouseJointDef = new MouseJointDef()
        joint.bodyA = this.fixed
        joint.bodyB = this.attach(layer, layer.gdObject.name).body
        joint.target.set(this.point(x, y))
        joint.maxForce = Math.max(0, force).toFloat
        joint.frequencyHz = (if (frequency > 0) frequency.toFloat else 1)
        joint.dampingRatio = Math.max(0, damping).toFloat
        return this.add(this.world.createJoint(joint))
    }

    def target(id : Int, x : Double, y : Double) : Unit = {
        if (this.joints.get(Integer.valueOf(id)).isInstanceOf[MouseJoint]) {
            (this.joints.get(Integer.valueOf(id)).asInstanceOf[MouseJoint]).setTarget(this.point(x, y))
        }
    }

    def remove(id : Int) : Unit = {
        if (this.joints.containsKey(Integer.valueOf(id))) {
            val joint : Joint = this.joints.remove(Integer.valueOf(id))
            this.drives.remove(joint)
            this.world.destroyJoint(joint)
        }
    }

    def pivot(layer : GDGameLayer, x : Double, y : Double, limit : Boolean, reference : Double, lower : Double, upper : Double, motor : Boolean, speed : Double, torque : Double) : Int = {
        val joint : RevoluteJointDef = new RevoluteJointDef()
        joint.initialize(this.fixed, this.attach(layer, layer.gdObject.name).body, this.point(x, y))
        joint.referenceAngle = Math.toRadians(reference).toFloat
        joint.enableLimit = limit
        joint.lowerAngle = Math.toRadians(lower).toFloat
        joint.upperAngle = Math.toRadians(upper).toFloat
        joint.enableMotor = motor
        joint.motorSpeed = Math.toRadians(speed).toFloat
        joint.maxMotorTorque = torque.toFloat
        return this.add(this.world.createJoint(joint))
    }

    def reactionForce(id : Int) : Double = {
        if (!this.joints.containsKey(Integer.valueOf(id))) {
            return 0
        }
        val force : Vec2 = new Vec2()
        this.joints.get(Integer.valueOf(id)).getReactionForce(60, force)
        return force.length()
    }

    private def body(layer : GDGameLayer) : Body = {
        return this.attach(layer, layer.gdObject.name).body
    }

    def stationary(layer : GDGameLayer) : Boolean = {
        return this.body(layer).getType() eq BodyType.STATIC
    }

    def stationaryMode(layer : GDGameLayer) : Unit = {
        this.body(layer).setType(BodyType.STATIC)
    }

    def fixedRotation(layer : GDGameLayer, fixed : Boolean) : Unit = {
        val body : Body = this.body(layer)
        if (body.isFixedRotation() != fixed) {
            if (fixed) {
                body.setAngularVelocity(0)
            }
            body.setFixedRotation(fixed)
            body.setAwake(true)
        }
    }

    def resizeCircle(layer : GDGameLayer, diameter : Int) : Unit = {
        val entry : Entry = this.bodies.get(layer)
        if ((entry == null) || !entry.config.circle) {
            return
        }
        val circle : CircleShape = new CircleShape()
        circle.m_p.set(this.point(entry.config.offsetX, entry.config.offsetY))
        circle.m_radius = (Math.max(0.1, diameter * 0.5) / this.scale).toFloat
        entry.config.fixture.shape = circle
        entry.body.destroyFixture(entry.body.getFixtureList())
        entry.body.createFixture(entry.config.fixture)
        entry.body.setTransform(this.center(layer.gdObject), entry.body.getAngle())
    }

    def velocity(layer : GDGameLayer, velocityX : Boolean) : Double = {
        val v : Vec2 = this.body(layer).getLinearVelocity()
        return ((if (velocityX) v.x else v.y)) * this.scale
    }

    def velocity(layer : GDGameLayer, x : Double, y : Double) : Unit = {
        val body : Body = this.body(layer)
        body.setLinearVelocity(this.point(x, y))
        body.setAwake(true)
    }

    def damping(layer : GDGameLayer) : Double = {
        return this.body(layer).getLinearDamping()
    }

    def damping(layer : GDGameLayer, value : Double) : Unit = {
        this.body(layer).setLinearDamping(Math.max(0, value).toFloat)
    }

    def torque(layer : GDGameLayer, value : Double) : Unit = {
        this.body(layer).applyTorque(value.toFloat)
    }

    def dragging(layer : GDGameLayer) : Boolean = {
        return this.bodies.containsKey(layer) && (this.bodies.get(layer).dragId > 0)
    }

    def release(layer : GDGameLayer) : Unit = {
        if (this.dragging(layer)) {
            val entry : Entry = this.bodies.get(layer)
            this.remove(entry.dragId)
            entry.dragId = 0
        }
    }

    def dragButton(layer : GDGameLayer, name : String) : Unit = {
        if (this.bodies.containsKey(layer)) {
            this.bodies.get(layer).config.button = name
        }
    }

    def dragSetting(layer : GDGameLayer, property : String, value : Double) : Unit = {
        if (!this.bodies.containsKey(layer)) {
            return
        }
        val config : Config = this.bodies.get(layer).config
        if ("SetMaxForce".equals(property)) {
            config.force = value
        }
        if ("SetFrequency".equals(property)) {
            config.frequency = value
        }
        if ("SetDamping".equals(property)) {
            config.damping = value
        }
    }

    def mass(layer : GDGameLayer) : Double = {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.gdObject.name)) {
            return 0
        }
        val body : Body = this.body(layer)
        body.setAwake(true)
        return body.getMass()
    }

    def massCenter(layer : GDGameLayer, horizontal : Boolean) : Double = {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.gdObject.name)) {
            return (if (horizontal) layer.gdObject.CenterX() else layer.gdObject.CenterY())
        }
        val center : Vec2 = this.body(layer).getWorldCenter()
        return ((if (horizontal) center.x else center.y)) * this.scale
    }

    def impulseToward(layer : GDGameLayer, magnitude : Double, x : Double, y : Double, px : Double, py : Double) : Unit = {
        val position : Vec2 = this.body(layer).getPosition()
        val angle : Double = Math.atan2((y / this.scale) - position.y, (x / this.scale) - position.x)
        this.impulseAt(layer, magnitude * Math.cos(angle), magnitude * Math.sin(angle), px, py)
    }

    def impulseAt(layer : GDGameLayer, x : Double, y : Double, px : Double, py : Double) : Unit = {
        this.body(layer).applyLinearImpulse(Vec2.of(x.toFloat, y.toFloat), this.point(px, py))
    }

    def forceAt(layer : GDGameLayer, x : Double, y : Double, px : Double, py : Double) : Unit = {
        this.body(layer).applyForce(Vec2.of(x.toFloat, y.toFloat), this.point(px, py))
    }

    def dynamic(layer : GDGameLayer) : Unit = {
        this.attach(layer, layer.gdObject.name).body.setType(BodyType.DYNAMIC)
    }

    def force(layer : GDGameLayer, strength : Double, x : Double, y : Double, px : Double, py : Double) : Unit = {
        val body : Body = this.attach(layer, layer.gdObject.name).body
        val direction : Vec2 = this.point(x, y).sub(body.getPosition())
        if (direction.normalize() > 0) {
            body.applyForce(direction.mulLocal(strength.toFloat), this.point(px, py))
        }
    }

    def touching(layer : GDGameLayer, others : ArrayList[GDGameLayer], started : Boolean) : Boolean = {

        {
            val iterator_N121350 = others.iterator()
            while (iterator_N121350.hasNext()) {
                val other : GDGameLayer = iterator_N121350.next().asInstanceOf[GDGameLayer]
                if (this.touching(layer, other, started)) {
                    return true
                }
            }
        }
        return false
    }

    def touching(layer : GDGameLayer, other : GDGameLayer, started : Boolean) : Boolean = {
        if (!this.bodies.containsKey(layer)) {
            return false
        }
        val entry : Entry = this.bodies.get(layer)
        if (!entry.trackingContacts) {
            entry.trackingContacts = true
            entry.contacts.sample(entry.body)
        }
        return this.bodies.containsKey(other) && entry.contacts.touching(this.bodies.get(other).body, started)
    }

    def step(state : GDInstructionState, elapsed : Long) : Unit = {
        this.contactQueries.clear()
        val it : Iterator[GDGameLayer] = this.bodies.keySet().iterator()

        {
            while (it.hasNext()) {
                scala.util.boundary { (continue_N122088 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = it.next()
                    val entry : Entry = this.bodies.get(layer)
                    // position so the body writeback does not discard each frame's displacement.
                    if ((entry.seen == this.frame) && !layer.isDestroyed()) {
                        val anyType : GDObject = layer.gdObject
                        val moved : Boolean = ((entry.x != anyType.X()) || (entry.y != anyType.Y())) && (state.eventForces.speed(layer) > 0)
                        if (moved || (entry.angle != anyType.Angle())) {
                            val position : Vec2 = (if (moved) this.center(anyType) else entry.body.getPosition())
                            entry.body.setTransform(position, Math.toRadians(anyType.Angle()).toFloat)
                            entry.body.setAwake(true)
                        }
                    }
                    if ((entry.seen != this.frame) || layer.isDestroyed()) {
                        val joints : Iterator[Joint] = this.joints.values().iterator()

                        {
                            while (joints.hasNext()) {
                                val joint : Joint = joints.next()
                                if ((joint.getBodyB() eq entry.body) || (joint.getBodyA() eq entry.body)) {
                                    this.drives.remove(joint)
                                    joints.remove()
                                }
                            }
                        }
                        this.world.destroyBody(entry.body)
                        it.remove()
                        scala.util.boundary.break()(using continue_N122088)
                    }
                    val config : Config = entry.config
                    if (config.activationName.length() > 0) {
                        val active : Boolean = state.enabled(layer, config.activationName)
                        if (entry.body.isActive() != active) {
                            if (active) {
                                entry.body.setTransform(this.center(layer.gdObject), Math.toRadians(layer.gdObject.Angle()).toFloat)
                                entry.body.setAwake(true)
                            }
                            entry.body.setActive(active)
                        }
                        if (!active) {
                            if (entry.dragId > 0) {
                                this.remove(entry.dragId)
                                entry.dragId = 0
                            }
                            entry.contacts.begin(entry.body)
                            scala.util.boundary.break()(using continue_N122088)
                        }
                    }
                    if (entry.trackingContacts) {
                        this.contactQueries.add(entry)
                    }
                    if (!config.draggable) {
                        scala.util.boundary.break()(using continue_N122088)
                    }
                    if (((entry.dragId == 0) && state.touchStarted) && state.pointerDown(config.button)) {
                        entry.dragPointer = state.physicsPress(layer)
                        if (entry.dragPointer != GDInstructionState.NO_PHYSICS_POINTER) {
                            entry.dragId = this.mouse(layer, state.physicsPointer(layer, entry.dragPointer, true, true), state.physicsPointer(layer, entry.dragPointer, true, false), config.force, config.frequency, config.damping)
                        }
                    }
                    if (entry.dragId > 0) {
                        if (state.pointerDown(config.button) && state.physicsHeld(entry.dragPointer)) {
                            this.target(entry.dragId, state.physicsPointer(layer, entry.dragPointer, false, true), state.physicsPointer(layer, entry.dragPointer, false, false))
                        } else {
                            this.remove(entry.dragId)
                            entry.dragId = 0
                        }
                    }
                }
            }
        }
        if (elapsed <= 0) {
            return
        }
        if (this.rate == 0) {
            this.world.clearForces()
            return
        }
        val seconds : Float = ((Math.min(100, elapsed) * this.rate) / 1000).toFloat

        {
            val iterator_N124803 = this.contactQueries.iterator()
            while (iterator_N124803.hasNext()) {
                val entry : Entry = iterator_N124803.next().asInstanceOf[Entry]
                entry.contacts.begin(entry.body)
            }
        }
        val steps : Int = Math.min(60, Math.max(1, Math.ceil(seconds * 60).toInt))

        {
            var frameIndex : Int = 0
            while (frameIndex < steps) {
                if (!this.drives.isEmpty()) {

                    {
                        val iterator_N125062 = this.drives.keySet().iterator()
                        while (iterator_N125062.hasNext()) {
                            val joint : Joint = iterator_N125062.next().asInstanceOf[Joint]
                            this.drives.get(joint).step(joint, seconds / steps)
                        }
                    }
                }
                if (seconds > 0) {
                    this.inverseStep = steps / seconds
                }
                this.pool.step(this.world, seconds / steps, 8, 4)

                {
                    val iterator_N125334 = this.contactQueries.iterator()
                    while (iterator_N125334.hasNext()) {
                        val entry : Entry = iterator_N125334.next().asInstanceOf[Entry]
                        entry.contacts.sample(entry.body)
                    }
                }
                frameIndex += 1
            }
        }
        this.world.clearForces()

        {
            val iterator_N125522 = this.bodies.keySet().iterator()
            while (iterator_N125522.hasNext()) {
                val layer : GDGameLayer = iterator_N125522.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N125522 : scala.util.boundary.Label[Unit]) ?=>
                    val entry : Entry = this.bodies.get(layer)
                    if (!entry.body.isActive() || (entry.body.getType() eq BodyType.STATIC)) {
                        scala.util.boundary.break()(using continue_N125522)
                    }
                    val anyType : GDObject = layer.gdObject
                    val position : Vec2 = entry.body.getPosition()
                    entry.x = Math.round((position.x * this.scale) - (anyType.width * 0.5f))
                    entry.y = Math.round((position.y * this.scale) - (anyType.height * 0.5f))
                    entry.angle = Math.round(Math.toDegrees(entry.body.getAngle()) % 360).toShort
                    layer.setPosition(entry.x, entry.y, layer.getZP())
                    if (entry.angle != anyType.Angle()) {
                        anyType.setAngle(entry.angle, layer)
                    }
                    layer.updateGDObject(elapsed)
                    entry.angle = anyType.Angle()
                }
            }
        }
        // A camera event sees the pre-step pose. Project the new pose for this frame's draw.

        {
            val iterator_N126401 = this.cameraTargets.keySet().iterator()
            while (iterator_N126401.hasNext()) {
                val camera : String = iterator_N126401.next().asInstanceOf[String]
                val target : GDGameLayer = this.cameraTargets.get(camera)
                if (this.bodies.containsKey(target) && !target.isDestroyed()) {
                    val focus : GDObject = target.gdObject
                    val util : GDUtil = GDUtil.getInstance()
                    state.centerWorldView(camera, (focus.X() + (focus.width / 2)) - (util.SceneWindowWidth() / 2), (focus.Y() + (focus.height / 2)) - (util.SceneWindowHeight() / 2))
                }
            }
        }
        this.cameraTargets.clear()
    }

}

object GDPhysicsWorld {
    final class Config {

        var activationName : String = ""

        val body : BodyDef = new BodyDef()

        val fixture : FixtureDef = new FixtureDef()

        val anchors : HashMap[String, Vec2] = new HashMap[String, Vec2]()

        var circle : Boolean = scala.compiletime.uninitialized

        var width : Double = scala.compiletime.uninitialized

        var height : Double = scala.compiletime.uninitialized

        var offsetX : Double = scala.compiletime.uninitialized

        var offsetY : Double = scala.compiletime.uninitialized

        var draggable : Boolean = scala.compiletime.uninitialized

        var button : String = "Left"

        var force : Double = scala.compiletime.uninitialized

        var frequency : Double = scala.compiletime.uninitialized

        var damping : Double = scala.compiletime.uninitialized

    }

    final class Entry(param_body : Body, param_config : GDPhysicsWorld.Config, param_anyType : GDObject) {

        var body : Body = scala.compiletime.uninitialized

        var config : Config = scala.compiletime.uninitialized

        var x : Int = scala.compiletime.uninitialized

        var y : Int = scala.compiletime.uninitialized

        var angle : Short = scala.compiletime.uninitialized

        var seen : Int = scala.compiletime.uninitialized

        var dragId : Int = scala.compiletime.uninitialized

        var dragPointer : Int = GDInstructionState.NO_PHYSICS_POINTER

        var trackingContacts : Boolean = scala.compiletime.uninitialized

        val contacts : GDPhysicsContacts = new GDPhysicsContacts()

        //Constructor
        {
            val body : Body = param_body
            val config : GDPhysicsWorld.Config = param_config
            val anyType : GDObject = param_anyType
            this.body = body
            this.config = config
            this.x = anyType.X()
            this.y = anyType.Y()
            this.angle = anyType.Angle()
        }

    }

    // collision filtering, while a bounded impulse follows the requested relative pose.
    final class Drive(param_data : GDInstruction, param_scale : Float) {

        var offset : Vec2 = scala.compiletime.uninitialized

        var angle : Float = scala.compiletime.uninitialized

        var force : Float = scala.compiletime.uninitialized

        var torque : Float = scala.compiletime.uninitialized

        var correction : Float = scala.compiletime.uninitialized

        //Constructor
        {
            val data : GDInstruction = param_data
            val scale : Float = param_scale
            this.offset = Vec2.of(data.n(3).toFloat / scale, data.n(4).toFloat / scale)
            this.angle = Math.toRadians(data.n(5)).toFloat
            this.force = Math.max(0, data.n(6)).toFloat
            this.torque = Math.max(0, data.n(7)).toFloat
            this.correction = (if (data.p(8).length() == 0) 0.3f else Math.max(0, Math.min(1, data.n(8))).toFloat)
        }

        def step(joint : Joint, dt : Float) : Unit = {
            val a : Body = joint.getBodyA()
            val b : Body = joint.getBodyB()
            val target : Vec2 = a.getWorldPoint(this.offset)
            val error : Vec2 = target.sub(b.getPosition())
            val desired : Vec2 = error.mulLocal(this.correction / dt).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity())
            val speed : Float = desired.normalize()
            val arm : Float = Vec2.cross(target.sub(a.getWorldCenter()), desired)
            val inverse : Float = (a.m_invMass + b.m_invMass) + ((arm * arm) * a.m_invI)
            if ((inverse > 0) && (speed > 0)) {
                val impulse : Vec2 = desired.mulLocal(Math.min(this.force * dt, speed / inverse))
                b.applyLinearImpulse(impulse, b.getWorldCenter())
                a.applyLinearImpulse(impulse.negate(), target)
            }
            val angularInverse : Float = a.m_invI + b.m_invI
            if (angularInverse > 0) {
                val delta : Float = (a.getAngle() + this.angle) - b.getAngle()
                val required : Float = ((((delta * this.correction) / dt) + a.getAngularVelocity()) - b.getAngularVelocity()) / angularInverse
                val impulse : Float = Math.max(-this.torque * dt, Math.min(this.torque * dt, required))
                b.applyAngularImpulse(impulse)
                a.applyAngularImpulse(-impulse)
            }
        }

    }

}


