
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.util.BasicArrayList
import org.jbox2d.dynamics.Body
import org.jbox2d.dynamics.BodyDef
import org.jbox2d.dynamics.BodyType
import org.jbox2d.collision.shapes.CircleShape
import org.jbox2d.dynamics.FixtureDef
import org.jbox2d.dynamics.joints.FrictionJointDef
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import org.allbinary.game.layout.GDUtil
import org.jbox2d.dynamics.joints.GearJointDef
import java.util.HashMap
import java.util.IdentityHashMap
import org.jbox2d.dynamics.joints.Joint
import org.jbox2d.dynamics.joints.MouseJoint
import org.jbox2d.dynamics.joints.MouseJointDef
import org.jbox2d.collision.shapes.PolygonShape
import org.jbox2d.dynamics.joints.PrismaticJoint
import org.jbox2d.dynamics.joints.RevoluteJoint
import org.jbox2d.dynamics.joints.RevoluteJointDef
import org.jbox2d.common.Vec2
import org.jbox2d.dynamics.joints.WheelJoint
import org.jbox2d.dynamics.World

open class GDPhysicsWorld : java.lang.Object {
    constructor() : super()

    private val pool: GDPhysicsPool = GDPhysicsPool()

    private val world: World? = World.withPool(Vec2.of(0.0f, 9.8f), this.pool)

    private val fixed: Body? = this.world!!.createBody(BodyDef())

    private val bodies: IdentityHashMap<GDGameLayer?, GDPhysicsWorld.Entry?> = IdentityHashMap<GDGameLayer?, GDPhysicsWorld.Entry?>()

    private val contactQueries: ArrayList<GDPhysicsWorld.Entry?> = ArrayList<GDPhysicsWorld.Entry?>()

    private val joints: HashMap<Int?, Joint?> = HashMap<Int?, Joint?>()

    private val cameraTargets: HashMap<String?, GDGameLayer?> = HashMap<String?, GDGameLayer?>()

    open fun followCamera(name: String?, layer: GDGameLayer?) {
        this.cameraTargets.put(name, layer)
    }

    private val templates: HashMap<String?, GDPhysicsWorld.Config?> = HashMap<String?, GDPhysicsWorld.Config?>()

    private var sequence: Int = 0

    private var scale: Float = 100.0f

    private var rate: Double = 1.0

    open fun timeScale(): Double {
        return this.rate
    }

    open fun timeScale(rate: Double) {
        if (rate >= 0.0) {
            this.rate = rate
        }
    }

    open fun gravity(x: Double, y: Double) {
        this.world!!.setGravity(Vec2.of(x.toFloat(), y.toFloat()))
        for (entry in this.bodies.values) {
            entry!!.body!!.setAwake(true)
        }
    }

    private var frame: Int = 0

    open class Config : java.lang.Object {
        constructor() : super()

        @JvmField var activationName: String? = ""

        @JvmField val body: BodyDef = BodyDef()

        @JvmField val fixture: FixtureDef = FixtureDef()

        @JvmField val anchors: HashMap<String?, Vec2?> = HashMap<String?, Vec2?>()

        @JvmField var circle: Boolean = false

        @JvmField var width: Double = 0.0

        @JvmField var height: Double = 0.0

        @JvmField var offsetX: Double = 0.0

        @JvmField var offsetY: Double = 0.0

        @JvmField var draggable: Boolean = false

        @JvmField var button: String? = "Left"

        @JvmField var force: Double = 0.0

        @JvmField var frequency: Double = 0.0

        @JvmField var damping: Double = 0.0

    }

    open class Entry : java.lang.Object {
        @JvmField var body: Body? = null

        @JvmField var config: GDPhysicsWorld.Config? = null

        @JvmField var x: Int = 0

        @JvmField var y: Int = 0

        @JvmField var angle: Short = 0

        @JvmField var seen: Int = 0

        @JvmField var dragId: Int = 0

        @JvmField var dragPointer: Int = GDInstructionState.NO_PHYSICS_POINTER

        @JvmField var trackingContacts: Boolean = false

        @JvmField val contacts: GDPhysicsContacts = GDPhysicsContacts()

        constructor(body: Body?, config: GDPhysicsWorld.Config?, anyType: GDObject?) : super() {
            this.body = body
            this.config = config
            this.x = anyType!!.X()
            this.y = anyType!!.Y()
            this.angle = anyType!!.Angle()
        }

    }

    open fun ready(): Boolean {
        return this.frame > 0
    }

    open fun restorePlacement(layer: GDGameLayer?) {
        if (!this.bodies.containsKey(layer)) {
            return
        }
        val entry: GDPhysicsWorld.Entry? = this.bodies.get(layer)
        val anyType: GDObject = layer!!.gdObject
        entry!!.x = anyType.X()
        entry!!.y = anyType.Y()
        entry!!.angle = anyType.Angle()
        entry!!.body!!.setTransform(this.center(anyType), Math.toRadians(entry!!.angle.toDouble()).toFloat())
        entry!!.body!!.setLinearVelocity(Vec2())
        entry!!.body!!.setAngularVelocity(0.0f)
        entry!!.body!!.setAwake(true)
    }

    open fun begin(scale: Double, gravityX: Double, gravityY: Double) {
        this.cameraTargets.clear()
        if (this.frame == 0) {
            this.scale = if (scale > 0.0) scale.toFloat() else 100.0f
            this.world!!.setGravity(Vec2.of(gravityX.toFloat(), gravityY.toFloat()))
            this.world!!.setAutoClearForces(false)
        }
        this.frame++
    }

    open fun bind(layers: BasicArrayList?, name: String?, bodyType: String?, shape: String?, width: Double, height: Double, offsetX: Double, offsetY: Double, density: Double, friction: Double, restitution: Double, gravityScale: Double, linearDamping: Double, angularDamping: Double, fixedRotation: Boolean, bullet: Boolean, canSleep: Boolean, category: Int, mask: Int, draggable: Boolean, button: String?, force: Double, frequency: Double, damping: Double) {
        if (!this.templates.containsKey(name)) {
            val config: GDPhysicsWorld.Config = GDPhysicsWorld.Config()
            config.body.type = if ("Static".equals(bodyType)) BodyType.STATIC else if ("Kinematic".equals(bodyType)) BodyType.KINEMATIC else BodyType.DYNAMIC
            config.body.bullet = bullet
            config.body.fixedRotation = fixedRotation
            config.body.allowSleep = canSleep
            config.body.gravityScale = gravityScale.toFloat()
            config.body.linearDamping = linearDamping.toFloat()
            config.body.angularDamping = angularDamping.toFloat()
            config.fixture.filter!!.categoryBits = category
            config.fixture.filter!!.maskBits = mask
            config.fixture.density = Math.max(0.0, density).toFloat()
            config.fixture.friction = Math.max(0.0, friction).toFloat()
            config.fixture.restitution = Math.max(0.0, restitution).toFloat()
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
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < layers!!.size())) {
                break
            }
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (layer.isDestroyed()) {
                continue
            }
            val entry: GDPhysicsWorld.Entry? = this.attach(layer, name)
            val anyType: GDObject = layer.gdObject
            entry!!.seen = this.frame
            if (entry!!.x != anyType.X() || entry!!.y != anyType.Y() || entry!!.angle.toInt() != anyType.Angle().toInt()) {
                entry!!.body!!.setTransform(this.center(anyType), Math.toRadians(anyType.Angle().toDouble()).toFloat())
                entry!!.body!!.setAwake(true)
            }
        }
    }

    open fun configureActivation(anyType: String?, behavior: String?) {
        this.templates.get(anyType)!!.activationName = behavior
    }

    open fun anchor(anyType: String?, point: String?, x: Double, y: Double) {
        if (this.frame == 1) {
            this.templates.get(anyType)!!.anchors.put(point, Vec2.of(x.toFloat(), y.toFloat()))
        }
    }

    open fun hasAnchor(layer: GDGameLayer?, name: String?): Boolean {
        return this.bodies.containsKey(layer) && (this.bodies.get(layer)!!.config!!.anchors.containsKey(name) || "Centre".equals(name, ignoreCase = true) || "Center".equals(name, ignoreCase = true))
    }

    open fun anchorValue(layer: GDGameLayer?, name: String?, horizontal: Boolean): Double {
        val entry: GDPhysicsWorld.Entry? = this.bodies.get(layer)
        val anyType: GDObject = layer!!.gdObject
        if (!entry!!.config!!.anchors.containsKey(name)) {
            return (if (horizontal) anyType.CenterX() else anyType.CenterY()).toDouble()
        }
        val point: Vec2? = entry!!.config!!.anchors.get(name)
        val local: Vec2? = this.point((point!!.x * Math.abs(anyType.scaleX)).toDouble() - anyType.width.toDouble() * 0.5, (point!!.y * Math.abs(anyType.scaleY)).toDouble() - anyType.height.toDouble() * 0.5)
        val worldPoint: Vec2? = entry!!.body!!.getWorldPoint(local)
        return (this.scale * (if (horizontal) worldPoint!!.x else worldPoint!!.y)).toDouble()
    }

    private fun point(x: Double, y: Double): Vec2? {
        return Vec2.of((x / this.scale.toDouble()).toFloat(), (y / this.scale.toDouble()).toFloat())
    }

    private fun center(anyType: GDObject?): Vec2? {
        return this.point(anyType!!.X().toDouble() + anyType!!.width.toDouble() * 0.5, anyType!!.Y().toDouble() + anyType!!.height.toDouble() * 0.5)
    }

    private fun attach(layer: GDGameLayer?, name: String?): GDPhysicsWorld.Entry? {
        if (this.bodies.containsKey(layer)) {
            return this.bodies.get(layer)
        }
        val config: GDPhysicsWorld.Config? = this.templates.get(name)
        if (config == null) {
            throw IllegalStateException("Missing Physics2 definition " + name)
        }
        val anyType: GDObject = layer!!.gdObject
        config!!.body.position!!.set(this.center(anyType))
        config!!.body.angle = Math.toRadians(anyType.Angle().toDouble()).toFloat()
        val body: Body? = this.world!!.createBody(config!!.body)
        if (config!!.circle) {
            val circle: CircleShape = CircleShape()
            circle.m_p!!.set(this.point(config!!.offsetX, config!!.offsetY))
            val radius: Double = if (config!!.width > 0.0) config!!.width else (anyType.width + anyType.height).toDouble() * 0.25
            circle.m_radius = (Math.max(0.1, radius) / this.scale.toDouble()).toFloat()
            config!!.fixture.shape = circle
        } else {
            val rectangle: PolygonShape = PolygonShape()
            val w: Double = if (config!!.width > 0.0) config!!.width else anyType.width.toDouble()
            val h: Double = if (config!!.height > 0.0) config!!.height else anyType.height.toDouble()
            rectangle.setAsOrientedBox((Math.max(0.1, w) * 0.5 / this.scale.toDouble()).toFloat(), (Math.max(0.1, h) * 0.5 / this.scale.toDouble()).toFloat(), this.point(config!!.offsetX, config!!.offsetY), 0.0f)
            config!!.fixture.shape = rectangle
        }
        body!!.createFixture(config!!.fixture)
        val entry: GDPhysicsWorld.Entry = GDPhysicsWorld.Entry(body, config, anyType)
        entry.seen = this.frame
        this.bodies.put(layer, entry)
        return entry
    }

    open class Drive : java.lang.Object {
        @JvmField var offset: Vec2? = null

        @JvmField var angle: Float = 0.0f

        @JvmField var force: Float = 0.0f

        @JvmField var torque: Float = 0.0f

        @JvmField var correction: Float = 0.0f

        constructor(data: GDInstruction?, scale: Float) : super() {
            this.offset = Vec2.of(data!!.n(3).toFloat() / scale, data!!.n(4).toFloat() / scale)
            this.angle = Math.toRadians(data!!.n(5)).toFloat()
            this.force = Math.max(0.0, data!!.n(6)).toFloat()
            this.torque = Math.max(0.0, data!!.n(7)).toFloat()
            this.correction = if (data!!.p(8)!!.length == 0) 0.3f else Math.max(0.0, Math.min(1.0, data!!.n(8))).toFloat()
        }

        open fun step(joint: Joint?, dt: Float) {
            val a: Body? = joint!!.getBodyA()
            val b: Body? = joint!!.getBodyB()
            val target: Vec2? = a!!.getWorldPoint(this.offset)
            val error: Vec2? = target!!.sub(b!!.getPosition())
            val desired: Vec2? = error!!.mulLocal(this.correction / dt)!!.addLocal(a!!.getLinearVelocityFromWorldPoint(target))!!.subLocal(b!!.getLinearVelocity())
            val speed: Float = desired!!.normalize()
            val arm: Float = Vec2.cross(target!!.sub(a!!.getWorldCenter()), desired)
            val inverse: Float = a!!.m_invMass + b!!.m_invMass + arm * arm * a!!.m_invI
            if (inverse > 0.0f && speed > 0.0f) {
                val impulse: Vec2? = desired!!.mulLocal(Math.min(this.force * dt, speed / inverse))
                b!!.applyLinearImpulse(impulse, b!!.getWorldCenter())
                a!!.applyLinearImpulse(impulse!!.negate(), target)
            }
            val angularInverse: Float = a!!.m_invI + b!!.m_invI
            if (angularInverse > 0.0f) {
                val delta: Float = a!!.getAngle() + this.angle - b!!.getAngle()
                val required: Float = (delta * this.correction / dt + a!!.getAngularVelocity() - b!!.getAngularVelocity()) / angularInverse
                val impulse_1: Float = Math.max(-this.torque * dt, Math.min(this.torque * dt, required))
                b!!.applyAngularImpulse(impulse_1)
                a!!.applyAngularImpulse(-impulse_1)
            }
        }

    }

    private val drives: IdentityHashMap<Joint?, GDPhysicsWorld.Drive?> = IdentityHashMap<Joint?, GDPhysicsWorld.Drive?>()

    open fun connect(type: String?, first: GDGameLayer?, second: GDGameLayer?, data: GDInstruction?): Int {
        if (first === second) {
            return 0
        }
        val a: Body? = this.body(first)
        val b: Body? = this.body(second)
        if (type!!.equals("Physics2::AddMotorJoint")) {
            val link: FrictionJointDef = FrictionJointDef()
            link.bodyA = a
            link.bodyB = b
            link.collideConnected = GDPhysicsJoints.enabled(data!!.p(9))
            val drive: GDPhysicsWorld.Drive = GDPhysicsWorld.Drive(data, this.scale)
            val handle: Joint? = this.world!!.createJoint(link)
            this.drives.put(handle, drive)
            return this.add(handle)
        }
        return this.add(this.world!!.createJoint(GDPhysicsJoints.create(type, a, b, data, this.scale)))
    }

    open fun gear(data: GDInstruction?): Int {
        val first: Joint? = this.joints.get(data!!.n(2).toInt())
        val second: Joint? = this.joints.get(data!!.n(3).toInt())
        if (first === second || !(first is RevoluteJoint || first is PrismaticJoint) || !(second is RevoluteJoint || second is PrismaticJoint)) {
            return 0
        }
        val gear: GearJointDef = GearJointDef()
        gear.joint1 = first
        gear.joint2 = second
        gear.bodyA = first!!.getBodyB()
        gear.bodyB = second!!.getBodyB()
        gear.ratio = if (data!!.p(4)!!.length == 0) 1.0f else data!!.n(4).toFloat()
        gear.collideConnected = GDPhysicsJoints.enabled(data!!.p(5))
        return this.add(this.world!!.createJoint(gear))
    }

    private var inverseStep: Float = 60.0f

    open fun sleeping(layer: GDGameLayer?): Boolean {
        return this.bodies.containsKey(layer) && !this.body(layer)!!.isAwake()
    }

    open fun firstJointBody(layer: GDGameLayer?, id: Int): Boolean {
        return this.joints.containsKey(id) && this.bodies.containsKey(layer) && this.joints.get(id)!!.getBodyA() === this.body(layer)
    }

    open fun changeGravityY(data: GDInstruction?) {
        this.gravity(this.world!!.getGravity()!!.x.toDouble(), data!!.speedValue(this.world!!.getGravity()!!.y.toDouble(), 2))
    }

    open fun jointValue(property: String?, id: Int): Double {
        val joint: Joint? = this.joints.get(id)
        if (this.drives.containsKey(joint)) {
            val drive: GDPhysicsWorld.Drive? = this.drives.get(joint)
            if ("MotorJointOffsetX".equals(property)) {
                return (drive!!.offset!!.x * this.scale).toDouble()
            }
            if ("MotorJointOffsetY".equals(property)) {
                return (drive!!.offset!!.y * this.scale).toDouble()
            }
            if ("MotorJointAngularOffset".equals(property)) {
                return Math.toDegrees(drive!!.angle.toDouble())
            }
            if ("MotorJointMaxForce".equals(property)) {
                return drive!!.force.toDouble()
            }
            if ("MotorJointMaxTorque".equals(property)) {
                return drive!!.torque.toDouble()
            }
            if ("MotorJointCorrectionFactor".equals(property)) {
                return drive!!.correction.toDouble()
            }
            return 0.0
        }
        return GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep)
    }

    open fun adjustJoint(type: String?, data: GDInstruction?) {
        val id: Int = data!!.n(2).toInt()
        if (!this.joints.containsKey(id)) {
            return
        }
        val joint: Joint? = this.joints.get(id)
        val property: String = type!!.substring("Physics2::".length)
        joint!!.getBodyA()!!.setAwake(true)
        joint!!.getBodyB()!!.setAwake(true)
        if (property.startsWith("Enable")) {
            val enabled: Boolean = GDPhysicsJoints.enabled(data!!.p(3))
            if (joint is RevoluteJoint) {
                if (property.equals("EnableRevoluteJointLimits")) {
                    (joint as RevoluteJoint?)!!.enableLimit(enabled)
                } else if (property.equals("EnableRevoluteJointMotor")) {
                    (joint as RevoluteJoint?)!!.enableMotor(enabled)
                }
            } else if (joint is PrismaticJoint) {
                if (property.equals("EnablePrismaticJointLimits")) {
                    (joint as PrismaticJoint?)!!.enableLimit(enabled)
                } else if (property.equals("EnablePrismaticJointMotor")) {
                    (joint as PrismaticJoint?)!!.enableMotor(enabled)
                }
            } else if (joint is WheelJoint && property.equals("EnableWheelJointMotor")) {
                (joint as WheelJoint?)!!.enableMotor(enabled)
            }
        } else if (property.equals("RevoluteJointLimits") && joint is RevoluteJoint) {
            val lower: Float = Math.toRadians(data!!.n(3)).toFloat()
            val upper: Float = Math.toRadians(data!!.n(4)).toFloat()
            if (lower <= upper) {
                (joint as RevoluteJoint?)!!.setLimits(lower, upper)
            }
        } else if (property.equals("PrismaticJointLimits") && joint is PrismaticJoint) {
            val lower_1: Float = data!!.n(3).toFloat() / this.scale
            val upper_1: Float = data!!.n(4).toFloat() / this.scale
            if (lower_1 <= upper_1) {
                (joint as PrismaticJoint?)!!.setLimits(lower_1, upper_1)
            }
        } else if (this.drives.containsKey(joint)) {
            val drive: GDPhysicsWorld.Drive? = this.drives.get(joint)
            if (property.equals("MotorJointOffset")) {
                drive!!.offset!!.setXY(data!!.n(3).toFloat() / this.scale, data!!.n(4).toFloat() / this.scale)
            } else {
                val value: Float = data!!.speedValue(this.jointValue(property, id), 3).toFloat()
                if (property.equals("MotorJointMaxForce") && value >= 0.0f) {
                    drive!!.force = value
                } else if (property.equals("MotorJointMaxTorque") && value >= 0.0f) {
                    drive!!.torque = value
                } else if (property.equals("MotorJointCorrectionFactor") && value >= 0.0f && value <= 1.0f) {
                    drive!!.correction = value
                } else if (property.equals("MotorJointAngularOffset")) {
                    drive!!.angle = Math.toRadians(value.toDouble()).toFloat()
                }
            }
        } else {
            GDPhysicsJointSettings.update(joint, property, data!!.speedValue(this.jointValue(property, id), 3), this.scale)
        }
    }

    private fun add(joint: Joint?): Int {
        val id: Int = ++this.sequence
        this.joints.put(id, joint)
        joint!!.getBodyB()!!.setAwake(true)
        return id
    }

    open fun mouse(layer: GDGameLayer?, x: Double, y: Double, force: Double, frequency: Double, damping: Double): Int {
        val joint: MouseJointDef = MouseJointDef()
        joint.bodyA = this.fixed
        joint.bodyB = this.attach(layer, layer!!.gdObject.name)!!.body
        joint.target.set(this.point(x, y))
        joint.maxForce = Math.max(0.0, force).toFloat()
        joint.frequencyHz = if (frequency > 0.0) frequency.toFloat() else 1.0f
        joint.dampingRatio = Math.max(0.0, damping).toFloat()
        return this.add(this.world!!.createJoint(joint))
    }

    open fun target(id: Int, x: Double, y: Double) {
        if (this.joints.get(id) is MouseJoint) {
            (this.joints.get(id) as MouseJoint?)!!.setTarget(this.point(x, y))
        }
    }

    open fun remove(id: Int) {
        if (this.joints.containsKey(id)) {
            val joint: Joint? = this.joints.remove(id)
            this.drives.remove(joint)
            this.world!!.destroyJoint(joint)
        }
    }

    open fun pivot(layer: GDGameLayer?, x: Double, y: Double, limit: Boolean, reference: Double, lower: Double, upper: Double, motor: Boolean, speed: Double, torque: Double): Int {
        val joint: RevoluteJointDef = RevoluteJointDef()
        joint.initialize(this.fixed, this.attach(layer, layer!!.gdObject.name)!!.body, this.point(x, y))
        joint.referenceAngle = Math.toRadians(reference).toFloat()
        joint.enableLimit = limit
        joint.lowerAngle = Math.toRadians(lower).toFloat()
        joint.upperAngle = Math.toRadians(upper).toFloat()
        joint.enableMotor = motor
        joint.motorSpeed = Math.toRadians(speed).toFloat()
        joint.maxMotorTorque = torque.toFloat()
        return this.add(this.world!!.createJoint(joint))
    }

    open fun reactionForce(id: Int): Double {
        if (!this.joints.containsKey(id)) {
            return 0.0
        }
        val force: Vec2 = Vec2()
        this.joints.get(id)!!.getReactionForce(60.0f, force)
        return force.length().toDouble()
    }

    private fun body(layer: GDGameLayer?): Body? {
        return this.attach(layer, layer!!.gdObject.name)!!.body
    }

    open fun stationary(layer: GDGameLayer?): Boolean {
        return this.body(layer)!!.getType() === BodyType.STATIC
    }

    open fun stationaryMode(layer: GDGameLayer?) {
        this.body(layer)!!.setType(BodyType.STATIC)
    }

    open fun fixedRotation(layer: GDGameLayer?, fixed: Boolean) {
        val body: Body? = this.body(layer)
        if (body!!.isFixedRotation() != fixed) {
            if (fixed) {
                body!!.setAngularVelocity(0.0f)
            }
            body!!.setFixedRotation(fixed)
            body!!.setAwake(true)
        }
    }

    open fun resizeCircle(layer: GDGameLayer?, diameter: Int) {
        val entry: GDPhysicsWorld.Entry? = this.bodies.get(layer)
        if (entry == null || !entry!!.config!!.circle) {
            return
        }
        val circle: CircleShape = CircleShape()
        circle.m_p!!.set(this.point(entry!!.config!!.offsetX, entry!!.config!!.offsetY))
        circle.m_radius = (Math.max(0.1, diameter.toDouble() * 0.5) / this.scale.toDouble()).toFloat()
        entry!!.config!!.fixture.shape = circle
        entry!!.body!!.destroyFixture(entry!!.body!!.getFixtureList())
        entry!!.body!!.createFixture(entry!!.config!!.fixture)
        entry!!.body!!.setTransform(this.center(layer!!.gdObject), entry!!.body!!.getAngle())
    }

    open fun velocity(layer: GDGameLayer?, velocityX: Boolean): Double {
        val v: Vec2? = this.body(layer)!!.getLinearVelocity()
        return ((if (velocityX) v!!.x else v!!.y) * this.scale).toDouble()
    }

    open fun velocity(layer: GDGameLayer?, x: Double, y: Double) {
        val body: Body? = this.body(layer)
        body!!.setLinearVelocity(this.point(x, y))
        body!!.setAwake(true)
    }

    open fun damping(layer: GDGameLayer?): Double {
        return this.body(layer)!!.getLinearDamping().toDouble()
    }

    open fun damping(layer: GDGameLayer?, value: Double) {
        this.body(layer)!!.setLinearDamping(Math.max(0.0, value).toFloat())
    }

    open fun torque(layer: GDGameLayer?, value: Double) {
        this.body(layer)!!.applyTorque(value.toFloat())
    }

    open fun dragging(layer: GDGameLayer?): Boolean {
        return this.bodies.containsKey(layer) && this.bodies.get(layer)!!.dragId > 0
    }

    open fun release(layer: GDGameLayer?) {
        if (this.dragging(layer)) {
            val entry: GDPhysicsWorld.Entry? = this.bodies.get(layer)
            this.remove(entry!!.dragId)
            entry!!.dragId = 0
        }
    }

    open fun dragButton(layer: GDGameLayer?, name: String?) {
        if (this.bodies.containsKey(layer)) {
            this.bodies.get(layer)!!.config!!.button = name
        }
    }

    open fun dragSetting(layer: GDGameLayer?, property: String?, value: Double) {
        if (!this.bodies.containsKey(layer)) {
            return
        }
        val config: GDPhysicsWorld.Config? = this.bodies.get(layer)!!.config
        if ("SetMaxForce".equals(property)) {
            config!!.force = value
        }
        if ("SetFrequency".equals(property)) {
            config!!.frequency = value
        }
        if ("SetDamping".equals(property)) {
            config!!.damping = value
        }
    }

    open fun mass(layer: GDGameLayer?): Double {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer!!.gdObject.name)) {
            return 0.0
        }
        val body: Body? = this.body(layer)
        body!!.setAwake(true)
        return body!!.getMass().toDouble()
    }

    open fun massCenter(layer: GDGameLayer?, horizontal: Boolean): Double {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer!!.gdObject.name)) {
            return (if (horizontal) layer!!.gdObject.CenterX() else layer!!.gdObject.CenterY()).toDouble()
        }
        val center: Vec2? = this.body(layer)!!.getWorldCenter()
        return ((if (horizontal) center!!.x else center!!.y) * this.scale).toDouble()
    }

    open fun impulseToward(layer: GDGameLayer?, magnitude: Double, x: Double, y: Double, px: Double, py: Double) {
        val position: Vec2? = this.body(layer)!!.getPosition()
        val angle: Double = Math.atan2(y / this.scale.toDouble() - position!!.y.toDouble(), x / this.scale.toDouble() - position!!.x.toDouble())
        this.impulseAt(layer, magnitude * Math.cos(angle), magnitude * Math.sin(angle), px, py)
    }

    open fun impulseAt(layer: GDGameLayer?, x: Double, y: Double, px: Double, py: Double) {
        this.body(layer)!!.applyLinearImpulse(Vec2.of(x.toFloat(), y.toFloat()), this.point(px, py))
    }

    open fun forceAt(layer: GDGameLayer?, x: Double, y: Double, px: Double, py: Double) {
        this.body(layer)!!.applyForce(Vec2.of(x.toFloat(), y.toFloat()), this.point(px, py))
    }

    open fun dynamic(layer: GDGameLayer?) {
        this.attach(layer, layer!!.gdObject.name)!!.body!!.setType(BodyType.DYNAMIC)
    }

    open fun force(layer: GDGameLayer?, strength: Double, x: Double, y: Double, px: Double, py: Double) {
        val body: Body? = this.attach(layer, layer!!.gdObject.name)!!.body
        val direction: Vec2? = this.point(x, y)!!.sub(body!!.getPosition())
        if (direction!!.normalize() > 0.0f) {
            body!!.applyForce(direction!!.mulLocal(strength.toFloat()), this.point(px, py))
        }
    }

    open fun touching(layer: GDGameLayer?, others: ArrayList<GDGameLayer?>?, started: Boolean): Boolean {
        for (other in others!!) {
            if (this.touching(layer, other, started)) {
                return true
            }
        }
        return false
    }

    open fun touching(layer: GDGameLayer?, other: GDGameLayer?, started: Boolean): Boolean {
        if (!this.bodies.containsKey(layer)) {
            return false
        }
        val entry: GDPhysicsWorld.Entry? = this.bodies.get(layer)
        if (!entry!!.trackingContacts) {
            entry!!.trackingContacts = true
            entry!!.contacts.sample(entry!!.body)
        }
        return this.bodies.containsKey(other) && entry!!.contacts.touching(this.bodies.get(other)!!.body, started)
    }

    open fun step(state: GDInstructionState?, elapsed: Long) {
        this.contactQueries.clear()
        val it: MutableIterator<GDGameLayer?>? = this.bodies.keys.iterator()
        while (it!!.hasNext()) {
            val layer: GDGameLayer? = it!!.next()
            val entry: GDPhysicsWorld.Entry? = this.bodies.get(layer)
            if (entry!!.seen == this.frame && !layer!!.isDestroyed()) {
                val anyType: GDObject = layer!!.gdObject
                val moved: Boolean = (entry!!.x != anyType.X() || entry!!.y != anyType.Y()) && state!!.eventForces.speed(layer) > 0.0
                if (moved || entry!!.angle.toInt() != anyType.Angle().toInt()) {
                    val position: Vec2? = if (moved) this.center(anyType) else entry!!.body!!.getPosition()
                    entry!!.body!!.setTransform(position, Math.toRadians(anyType.Angle().toDouble()).toFloat())
                    entry!!.body!!.setAwake(true)
                }
            }
            if (entry!!.seen != this.frame || layer!!.isDestroyed()) {
                val joints: MutableIterator<Joint?>? = this.joints.values.iterator()
                while (joints!!.hasNext()) {
                    val joint: Joint? = joints!!.next()
                    if (joint!!.getBodyB() === entry!!.body || joint!!.getBodyA() === entry!!.body) {
                        this.drives.remove(joint)
                        joints!!.remove()
                    }
                }
                this.world!!.destroyBody(entry!!.body)
                it!!.remove()
                continue
            }
            val config: GDPhysicsWorld.Config? = entry!!.config
            if (config!!.activationName!!.length > 0) {
                val active: Boolean = state!!.enabled(layer, config!!.activationName)
                if (entry!!.body!!.isActive() != active) {
                    if (active) {
                        entry!!.body!!.setTransform(this.center(layer!!.gdObject), Math.toRadians(layer!!.gdObject.Angle().toDouble()).toFloat())
                        entry!!.body!!.setAwake(true)
                    }
                    entry!!.body!!.setActive(active)
                }
                if (!active) {
                    if (entry!!.dragId > 0) {
                        this.remove(entry!!.dragId)
                        entry!!.dragId = 0
                    }
                    entry!!.contacts.begin(entry!!.body)
                    continue
                }
            }
            if (entry!!.trackingContacts) {
                this.contactQueries.add(entry)
            }
            if (!config!!.draggable) {
                continue
            }
            if (entry!!.dragId == 0 && state!!.touchStarted && state!!.pointerDown(config!!.button)) {
                entry!!.dragPointer = state!!.physicsPress(layer)
                if (entry!!.dragPointer != GDInstructionState.NO_PHYSICS_POINTER) {
                    entry!!.dragId = this.mouse(layer, state!!.physicsPointer(layer, entry!!.dragPointer, true, true), state!!.physicsPointer(layer, entry!!.dragPointer, true, false), config!!.force, config!!.frequency, config!!.damping)
                }
            }
            if (entry!!.dragId > 0) {
                if (state!!.pointerDown(config!!.button) && state!!.physicsHeld(entry!!.dragPointer)) {
                    this.target(entry!!.dragId, state!!.physicsPointer(layer, entry!!.dragPointer, false, true), state!!.physicsPointer(layer, entry!!.dragPointer, false, false))
                } else {
                    this.remove(entry!!.dragId)
                    entry!!.dragId = 0
                }
            }
        }
        if (elapsed <= 0L) {
            return
        }
        if (this.rate == 0.0) {
            this.world!!.clearForces()
            return
        }
        val seconds: Float = (Math.min(100L, elapsed).toDouble() * this.rate / 1000.0).toFloat()
        for (entry_1 in this.contactQueries) {
            entry_1!!.contacts.begin(entry_1!!.body)
        }
        val steps: Int = Math.min(60, Math.max(1, Math.ceil((seconds * 60.0f).toDouble()).toInt()))
        var frameIndex: Int = 0
        while (frameIndex < steps) {
            if (!this.drives.isEmpty()) {
                for (joint_1 in this.drives.keys) {
                    this.drives.get(joint_1)!!.step(joint_1, seconds / steps.toFloat())
                }
            }
            if (seconds > 0.0f) {
                this.inverseStep = steps.toFloat() / seconds
            }
            this.pool.step(this.world, seconds / steps.toFloat(), 8, 4)
            for (entry_2 in this.contactQueries) {
                entry_2!!.contacts.sample(entry_2!!.body)
            }
            frameIndex++
        }
        this.world!!.clearForces()
        for (layer_1 in this.bodies.keys) {
            val entry_3: GDPhysicsWorld.Entry? = this.bodies.get(layer_1)
            if (!entry_3!!.body!!.isActive() || entry_3!!.body!!.getType() === BodyType.STATIC) {
                continue
            }
            val anyType_1: GDObject = layer_1!!.gdObject
            val position_1: Vec2? = entry_3!!.body!!.getPosition()
            entry_3!!.x = Math.round(position_1!!.x * this.scale - anyType_1.width.toFloat() * 0.5f)
            entry_3!!.y = Math.round(position_1!!.y * this.scale - anyType_1.height.toFloat() * 0.5f)
            entry_3!!.angle = Math.round(Math.toDegrees(entry_3!!.body!!.getAngle().toDouble()) % 360.0).toShort()
            layer_1!!.setPosition(entry_3!!.x, entry_3!!.y, layer_1!!.getZP())
            if (entry_3!!.angle.toInt() != anyType_1.Angle().toInt()) {
                anyType_1.setAngle(entry_3!!.angle, layer_1)
            }
            layer_1!!.updateGDObject(elapsed)
            entry_3!!.angle = anyType_1.Angle()
        }
        for (camera in this.cameraTargets.keys) {
            val target: GDGameLayer? = this.cameraTargets.get(camera)
            if (this.bodies.containsKey(target) && !target!!.isDestroyed()) {
                val focus: GDObject = target!!.gdObject
                val util: GDUtil? = GDUtil.getInstance()
                state!!.centerWorldView(camera, focus.X() + focus.width / 2 - util!!.SceneWindowWidth() / 2, focus.Y() + focus.height / 2 - util!!.SceneWindowHeight() / 2)
            }
        }
        this.cameraTargets.clear()
    }

}


