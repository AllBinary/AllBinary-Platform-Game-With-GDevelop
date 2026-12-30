# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# One Box2D world per active scene. Only layouts with Physics2 request this class. 
class GDPhysicsWorld:
    class Config:

        def _init_fields(self) -> None:
            from java.util.HashMap import HashMap
            from org.jbox2d.common.Vec2 import Vec2
            from org.jbox2d.dynamics.BodyDef import BodyDef
            from org.jbox2d.dynamics.FixtureDef import FixtureDef
            self.activationName: str = ""
            self.body: BodyDef = BodyDef()
            self.fixture: FixtureDef = FixtureDef()
            self.anchors: HashMap[str, Vec2] = HashMap()
            if "circle" not in vars(self): self.circle: bool = False
            if "width" not in vars(self): self.width: float = 0.0
            if "height" not in vars(self): self.height: float = 0.0
            if "offsetX" not in vars(self): self.offsetX: float = 0.0
            if "offsetY" not in vars(self): self.offsetY: float = 0.0
            if "draggable" not in vars(self): self.draggable: bool = False
            self.button: str = "Left"
            if "force" not in vars(self): self.force: float = 0.0
            if "frequency" not in vars(self): self.frequency: float = 0.0
            if "damping" not in vars(self): self.damping: float = 0.0

        def __init__(self) -> None:
            __class__._init_fields(self)
    class Entry:

        def _init_fields(self) -> None:
            if "body" not in vars(self): self.body: Body = None
            if "config" not in vars(self): self.config: Config = None
            if "x" not in vars(self): self.x: int = 0
            if "y" not in vars(self): self.y: int = 0
            if "angle" not in vars(self): self.angle: int = 0
            if "seen" not in vars(self): self.seen: int = 0
            if "dragId" not in vars(self): self.dragId: int = 0
            self.dragPointer: int = GDInstructionState.NO_PHYSICS_POINTER
            if "trackingContacts" not in vars(self): self.trackingContacts: bool = False
            self.contacts: GDPhysicsContacts = GDPhysicsContacts()
        

        def __init__(self, body: Body, config: Config, anyType: GDObject) -> None:
            from org.allbinary.game.layout.GDObject import GDObject
            from org.jbox2d.dynamics.Body import Body
            __class__._init_fields(self)
            self.body = body
            self.config = config
            self.x = anyType.X()
            self.y = anyType.Y()
            self.angle = anyType.Angle()
    # collision filtering, while a bounded impulse follows the requested relative pose.
    class Drive:

        def _init_fields(self) -> None:
            if "offset" not in vars(self): self.offset: Vec2 = None
            if "angle" not in vars(self): self.angle: float = 0.0
            if "force" not in vars(self): self.force: float = 0.0
            if "torque" not in vars(self): self.torque: float = 0.0
            if "correction" not in vars(self): self.correction: float = 0.0
        

        def __init__(self, data: GDInstruction, scale: float) -> None:
            from org.jbox2d.common.Vec2 import Vec2
            __class__._init_fields(self)
            self.offset = Vec2.of((float(data.n(3)) / scale if scale else java_fdiv(float(data.n(3)), scale)), (float(data.n(4)) / scale if scale else java_fdiv(float(data.n(4)), scale)))
            self.angle = math.radians(data.n(5))
            self.force = float(max(0, data.n(6)))
            self.torque = float(max(0, data.n(7)))
            self.correction = (0.3 if len(data.p(8)) == 0 else float(max(0, min(1, data.n(8)))))
        

        def step(self, joint: Joint, dt: float) -> None:
            from org.jbox2d.common.Vec2 import Vec2
            from org.jbox2d.dynamics.Body import Body
            from org.jbox2d.dynamics.joints.Joint import Joint
            a: Body = joint.getBodyA()
            b: Body = joint.getBodyB()
            target: Vec2 = a.getWorldPoint(self.offset)
            error: Vec2 = target.sub(b.getPosition())
            desired: Vec2 = error.mulLocal((self.correction / dt if dt else java_fdiv(self.correction, dt))).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity())
            speed: float = desired.normalize()
            arm: float = Vec2.cross(target.sub(a.getWorldCenter()), desired)
            inverse: float = a.m_invMass + b.m_invMass + arm * arm * a.m_invI
            if inverse > 0.0 and speed > 0.0:
                impulse: Vec2 = desired.mulLocal(java_fmin(self.force * dt, (speed / inverse if inverse else java_fdiv(speed, inverse))))
                b.applyLinearImpulse(impulse, b.getWorldCenter())
                a.applyLinearImpulse(impulse.negate(), target)
            angularInverse: float = a.m_invI + b.m_invI
            if angularInverse > 0.0:
                delta: float = a.getAngle() + self.angle - b.getAngle()
                required: float = java_fdiv(((delta * self.correction / dt if dt else java_fdiv(delta * self.correction, dt)) + a.getAngularVelocity() - b.getAngularVelocity()), angularInverse)
                impulse: float = java_fmax(-self.torque * dt, java_fmin(self.torque * dt, required))
                b.applyAngularImpulse(impulse)
                a.applyAngularImpulse(-impulse)

    def _init_fields(self) -> None:
        from java.util.ArrayList import ArrayList
        from java.util.HashMap import HashMap
        from java.util.IdentityHashMap import IdentityHashMap
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.common.Vec2 import Vec2
        from org.jbox2d.dynamics.BodyDef import BodyDef
        from org.jbox2d.dynamics.World import World
        from org.jbox2d.dynamics.joints.Joint import Joint
        self.pool: GDPhysicsPool = GDPhysicsPool()
        self.world: World = World.withPool(Vec2.of(0.0, 9.8), self.pool)
        self.fixed: Body = self.world.createBody(BodyDef())
        self.bodies: IdentityHashMap[GDGameLayer, Entry] = IdentityHashMap()
        self.contactQueries: ArrayList[Entry] = ArrayList()
        self.joints: HashMap[int, Joint] = HashMap()
        self.cameraTargets: HashMap[str, GDGameLayer] = HashMap()
        self.templates: HashMap[str, Config] = HashMap()
        if "sequence" not in vars(self): self.sequence: int = 0
        self.scale: float = 100.0
        self.rate: float = 1.0
        if "frame" not in vars(self): self.frame: int = 0
        self.drives: IdentityHashMap[Joint, Drive] = IdentityHashMap()
        self.inverseStep: float = 60.0

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def followCamera(self, name: str, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.cameraTargets.put(name, layer)
    

    def timeScale_j0(self) -> float:
        return self.rate
    

    def timeScale_j1(self, rate: float) -> None:
        if rate >= 0.0:
            self.rate = rate

    def timeScale(self, *args):
        implementation = __class__.__dict__.get("timeScale_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().timeScale(*args)
    

    def gravity(self, x: float, y: float) -> None:
        from org.jbox2d.common.Vec2 import Vec2
        self.world.setGravity(Vec2.of(x, y))
        for entry in self.bodies.values():
            entry.body.setAwake(True)
    

    def ready(self) -> bool:
        return self.frame > 0
    

    def restorePlacement(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.jbox2d.common.Vec2 import Vec2
        if not (self.bodies.containsKey(layer)):
            return
        entry: Entry = self.bodies.get(layer)
        anyType: GDObject = layer.gdObject
        entry.x = anyType.X()
        entry.y = anyType.Y()
        entry.angle = anyType.Angle()
        entry.body.setTransform(self.center(anyType), math.radians(entry.angle))
        entry.body.setLinearVelocity(Vec2())
        entry.body.setAngularVelocity(0.0)
        entry.body.setAwake(True)
    

    def begin(self, scale: float, gravityX: float, gravityY: float) -> None:
        from org.jbox2d.common.Vec2 import Vec2
        self.cameraTargets.clear()
        if self.frame == 0:
            self.scale = (scale if scale > 0.0 else 100)
            self.world.setGravity(Vec2.of(gravityX, gravityY))
            self.world.setAutoClearForces(False)
        self.frame = self.frame + 1 if self.frame != 2147483647 else -2147483648
    

    # throws Exception
    def bind(self, layers: BasicArrayList, name: str, bodyType: str, shape: str, width: float, height: float, offsetX: float, offsetY: float, density: float, friction: float, restitution: float, gravityScale: float, linearDamping: float, angularDamping: float, fixedRotation: bool, bullet: bool, canSleep: bool, category: int, mask: int, draggable: bool, button: str, force: float, frequency: float, damping: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.jbox2d.dynamics.BodyType import BodyType
        if not (self.templates.containsKey(name)):
            config: Config = GDPhysicsWorld.Config()
            setattr(config.body, "type_", (BodyType.STATIC if java_equals("Static", bodyType) else (BodyType.KINEMATIC if java_equals("Kinematic", bodyType) else BodyType.DYNAMIC)))
            config.body.bullet = bullet
            config.body.fixedRotation = fixedRotation
            config.body.allowSleep = canSleep
            config.body.gravityScale = gravityScale
            config.body.linearDamping = linearDamping
            config.body.angularDamping = angularDamping
            config.fixture.filter.categoryBits = category
            config.fixture.filter.maskBits = mask
            setattr(config.fixture, "density", java_fmax(0, density))
            setattr(config.fixture, "friction", java_fmax(0, friction))
            setattr(config.fixture, "restitution", java_fmax(0, restitution))
            config.circle = java_equals("Circle", shape)
            config.width = width
            config.height = height
            config.offsetX = offsetX
            config.offsetY = offsetY
            config.draggable = draggable
            config.button = button
            config.force = force
            config.frequency = frequency
            config.damping = damping
            self.templates.put(name, config)
        for i in range(0, layers.size()):
            layer: GDGameLayer = layers.get(i)
            if java_predicate(layer, "isDestroyed"):
                continue
            entry: Entry = self.attach(layer, name)
            anyType: GDObject = layer.gdObject
            entry.seen = self.frame
            if entry.x != anyType.X() or entry.y != anyType.Y() or entry.angle != anyType.Angle():
                entry.body.setTransform(self.center(anyType), math.radians(anyType.Angle()))
                entry.body.setAwake(True)
    

    def configureActivation(self, anyType: str, behavior: str) -> None:
        self.templates.get(anyType).activationName = behavior
    

    def anchor(self, anyType: str, point: str, x: float, y: float) -> None:
        from org.jbox2d.common.Vec2 import Vec2
        if self.frame == 1:
            self.templates.get(anyType).anchors.put(point, Vec2.of(x, y))
    

    def hasAnchor(self, layer: GDGameLayer, name: str) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.bodies.containsKey(layer) and (self.bodies.get(layer).config.anchors.containsKey(name) or ("Centre".lower() == str(name).lower()) or ("Center".lower() == str(name).lower()))
    

    def anchorValue(self, layer: GDGameLayer, name: str, horizontal: bool) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.jbox2d.common.Vec2 import Vec2
        entry: Entry = self.bodies.get(layer)
        anyType: GDObject = layer.gdObject
        if not (entry.config.anchors.containsKey(name)):
            return (anyType.CenterX() if horizontal else anyType.CenterY())
        point: Vec2 = entry.config.anchors.get(name)
        local: Vec2 = self.point(point.x * abs(anyType.scaleX) - float(anyType.width) * 0.5, point.y * abs(anyType.scaleY) - float(anyType.height) * 0.5)
        worldPoint: Vec2 = entry.body.getWorldPoint(local)
        return self.scale * ((worldPoint.x if horizontal else worldPoint.y))
    

    def point(self, x: float, y: float) -> Vec2:
        from org.jbox2d.common.Vec2 import Vec2
        return Vec2.of(((x / self.scale if self.scale else java_fdiv(x, self.scale))), ((y / self.scale if self.scale else java_fdiv(y, self.scale))))
    

    def center(self, anyType: GDObject) -> Vec2:
        from org.allbinary.game.layout.GDObject import GDObject
        from org.jbox2d.common.Vec2 import Vec2
        return self.point(anyType.X() + float(anyType.width) * 0.5, anyType.Y() + float(anyType.height) * 0.5)
    

    def attach(self, layer: GDGameLayer, name: str) -> Entry:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.jbox2d.collision.shapes.CircleShape import CircleShape
        from org.jbox2d.collision.shapes.PolygonShape import PolygonShape
        from org.jbox2d.dynamics.Body import Body
        if self.bodies.containsKey(layer):
            return self.bodies.get(layer)
        config: Config = self.templates.get(name)
        if config is None:
            raise RuntimeError("Missing Physics2 definition " + (name if name is not None else "null"))
        anyType: GDObject = layer.gdObject
        config.body.position.set(self.center(anyType))
        setattr(config.body, "angle", math.radians(anyType.Angle()))
        body: Body = self.world.createBody(config.body)
        if config.circle:
            circle: CircleShape = CircleShape()
            circle.m_p.set(self.point(config.offsetX, config.offsetY))
            radius: float = (config.width if config.width > 0.0 else float(((_jw if (_jw := anyType.width + anyType.height) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * 0.25)
            circle.m_radius = ((java_fmax(0.1, radius) / self.scale if self.scale else java_fdiv(java_fmax(0.1, radius), self.scale)))
            config.fixture.shape = circle
        else:
            rectangle: PolygonShape = PolygonShape()
            w: float = (config.width if config.width > 0.0 else anyType.width)
            h: float = (config.height if config.height > 0.0 else anyType.height)
            rectangle.setAsOrientedBox(((java_fmax(0.1, w) * 0.5 / self.scale if self.scale else java_fdiv(java_fmax(0.1, w) * 0.5, self.scale))), ((java_fmax(0.1, h) * 0.5 / self.scale if self.scale else java_fdiv(java_fmax(0.1, h) * 0.5, self.scale))), self.point(config.offsetX, config.offsetY), 0.0)
            config.fixture.shape = rectangle
        body.createFixture(config.fixture)
        entry: Entry = GDPhysicsWorld.Entry(body, config, anyType)
        entry.seen = self.frame
        self.bodies.put(layer, entry)
        return entry
    

    # throws Exception
    def connect(self, type_: str, first: GDGameLayer, second: GDGameLayer, data: GDInstruction) -> int:
        from org.allbinary.game.canvas.GDPhysicsJoints import GDPhysicsJoints
        from org.allbinary.game.canvas.GDPhysicsJoints import GDPhysicsJoints
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.Body import Body
        from org.jbox2d.dynamics.joints.FrictionJointDef import FrictionJointDef
        from org.jbox2d.dynamics.joints.Joint import Joint
        if first is second:
            return 0
        a: Body = self.body(first)
        b: Body = self.body(second)
        if java_equals(type_, "Physics2::AddMotorJoint"):
            link: FrictionJointDef = FrictionJointDef()
            link.bodyA = a
            link.bodyB = b
            link.collideConnected = GDPhysicsJoints.enabled(data.p(9))
            drive: Drive = GDPhysicsWorld.Drive(data, self.scale)
            handle: Joint = self.world.createJoint(link)
            self.drives.put(handle, drive)
            return self.add(handle)
        return self.add(self.world.createJoint(GDPhysicsJoints.create(type_, a, b, data, self.scale)))
    

    # throws Exception
    def gear(self, data: GDInstruction) -> int:
        from org.allbinary.game.canvas.GDPhysicsJoints import GDPhysicsJoints
        from org.jbox2d.dynamics.joints.GearJointDef import GearJointDef
        from org.jbox2d.dynamics.joints.Joint import Joint
        from org.jbox2d.dynamics.joints.PrismaticJoint import PrismaticJoint
        from org.jbox2d.dynamics.joints.RevoluteJoint import RevoluteJoint
        first: Joint = self.joints.get(int(data.n(2)))
        second: Joint = self.joints.get(int(data.n(3)))
        if first is second or not (isinstance(first, RevoluteJoint) or isinstance(first, PrismaticJoint)) or not (isinstance(second, RevoluteJoint) or isinstance(second, PrismaticJoint)):
            return 0
        gear: GearJointDef = GearJointDef()
        gear.joint1 = first
        gear.joint2 = second
        gear.bodyA = first.getBodyB()
        gear.bodyB = second.getBodyB()
        gear.ratio = (1 if len(data.p(4)) == 0 else float(data.n(4)))
        gear.collideConnected = GDPhysicsJoints.enabled(data.p(5))
        return self.add(self.world.createJoint(gear))
    

    def sleeping(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.bodies.containsKey(layer) and not (java_predicate(self.body(layer), "isAwake"))
    

    def firstJointBody(self, layer: GDGameLayer, id: int) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.joints.containsKey(id) and self.bodies.containsKey(layer) and self.joints.get(id).getBodyA() == self.body(layer)
    

    # throws Exception
    def changeGravityY(self, data: GDInstruction) -> None:
        self.gravity(self.world.getGravity().x, data.speedValue(self.world.getGravity().y, 2))
    

    def jointValue(self, property: str, id: int) -> float:
        from org.allbinary.game.canvas.GDPhysicsJointSettings import GDPhysicsJointSettings
        from org.jbox2d.dynamics.joints.Joint import Joint
        joint: Joint = self.joints.get(id)
        if self.drives.containsKey(joint):
            drive: Drive = self.drives.get(joint)
            if java_equals("MotorJointOffsetX", property):
                return drive.offset.x * self.scale
            if java_equals("MotorJointOffsetY", property):
                return drive.offset.y * self.scale
            if java_equals("MotorJointAngularOffset", property):
                return math.degrees(drive.angle)
            if java_equals("MotorJointMaxForce", property):
                return drive.force
            if java_equals("MotorJointMaxTorque", property):
                return drive.torque
            if java_equals("MotorJointCorrectionFactor", property):
                return drive.correction
            return 0.0
        return GDPhysicsJointSettings.read(self.joints, joint, property, self.scale, self.inverseStep)
    

    # throws Exception
    def adjustJoint(self, type_: str, data: GDInstruction) -> None:
        from org.allbinary.game.canvas.GDPhysicsJointSettings import GDPhysicsJointSettings
        from org.allbinary.game.canvas.GDPhysicsJoints import GDPhysicsJoints
        from org.jbox2d.dynamics.joints.Joint import Joint
        from org.jbox2d.dynamics.joints.PrismaticJoint import PrismaticJoint
        from org.jbox2d.dynamics.joints.RevoluteJoint import RevoluteJoint
        from org.jbox2d.dynamics.joints.WheelJoint import WheelJoint
        id: int = int(data.n(2))
        if not (self.joints.containsKey(id)):
            return
        joint: Joint = self.joints.get(id)
        property: str = java_substring(type_, len("Physics2::"))
        joint.getBodyA().setAwake(True)
        joint.getBodyB().setAwake(True)
        if property.startswith("Enable"):
            enabled: bool = GDPhysicsJoints.enabled(data.p(3))
            if isinstance(joint, RevoluteJoint):
                if java_equals(property, "EnableRevoluteJointLimits"):
                    (joint).enableLimit(enabled)
                elif java_equals(property, "EnableRevoluteJointMotor"):
                    (joint).enableMotor(enabled)
            elif isinstance(joint, PrismaticJoint):
                if java_equals(property, "EnablePrismaticJointLimits"):
                    (joint).enableLimit(enabled)
                elif java_equals(property, "EnablePrismaticJointMotor"):
                    (joint).enableMotor(enabled)
            elif isinstance(joint, WheelJoint) and java_equals(property, "EnableWheelJointMotor"):
                (joint).enableMotor(enabled)
        elif java_equals(property, "RevoluteJointLimits") and isinstance(joint, RevoluteJoint):
            lower: float = math.radians(data.n(3))
            upper: float = math.radians(data.n(4))
            if lower <= upper:
                (joint).setLimits(lower, upper)
        elif java_equals(property, "PrismaticJointLimits") and isinstance(joint, PrismaticJoint):
            lower: float = (float(data.n(3)) / self.scale if self.scale else java_fdiv(float(data.n(3)), self.scale))
            upper: float = (float(data.n(4)) / self.scale if self.scale else java_fdiv(float(data.n(4)), self.scale))
            if lower <= upper:
                (joint).setLimits(lower, upper)
        elif self.drives.containsKey(joint):
            drive: Drive = self.drives.get(joint)
            if java_equals(property, "MotorJointOffset"):
                drive.offset.setXY((float(data.n(3)) / self.scale if self.scale else java_fdiv(float(data.n(3)), self.scale)), (float(data.n(4)) / self.scale if self.scale else java_fdiv(float(data.n(4)), self.scale)))
            else:
                value: float = float(data.speedValue(self.jointValue(property, id), 3))
                if java_equals(property, "MotorJointMaxForce") and value >= 0.0:
                    drive.force = value
                elif java_equals(property, "MotorJointMaxTorque") and value >= 0.0:
                    drive.torque = value
                elif java_equals(property, "MotorJointCorrectionFactor") and value >= 0.0 and value <= 1.0:
                    drive.correction = value
                elif java_equals(property, "MotorJointAngularOffset"):
                    drive.angle = math.radians(value)
        else:
            GDPhysicsJointSettings.update(joint, property, data.speedValue(self.jointValue(property, id), 3), self.scale)
    

    def add(self, joint: Joint) -> int:
        from org.jbox2d.dynamics.joints.Joint import Joint
        id: int = (setattr(self, "sequence", (_jv0 := self.sequence + 1 if self.sequence < 1073741823 else (self.sequence + 1 if self.sequence != 2147483647 else -2147483648))) or _jv0)
        self.joints.put(id, joint)
        joint.getBodyB().setAwake(True)
        return id
    

    def mouse(self, layer: GDGameLayer, x: float, y: float, force: float, frequency: float, damping: float) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.joints.MouseJointDef import MouseJointDef
        joint: MouseJointDef = MouseJointDef()
        joint.bodyA = self.fixed
        joint.bodyB = self.attach(layer, layer.gdObject.name).body
        joint.target.set(self.point(x, y))
        joint.maxForce = java_fmax(0, force)
        joint.frequencyHz = (frequency if frequency > 0.0 else 1)
        joint.dampingRatio = java_fmax(0, damping)
        return self.add(self.world.createJoint(joint))
    

    def target(self, id: int, x: float, y: float) -> None:
        from org.jbox2d.dynamics.joints.MouseJoint import MouseJoint
        if isinstance(self.joints.get(id), MouseJoint):
            (self.joints.get(id)).setTarget(self.point(x, y))
    

    def remove(self, id: int) -> None:
        from org.jbox2d.dynamics.joints.Joint import Joint
        if self.joints.containsKey(id):
            joint: Joint = self.joints.remove(id)
            self.drives.remove(joint)
            self.world.destroyJoint(joint)
    

    def pivot(self, layer: GDGameLayer, x: float, y: float, limit: bool, reference: float, lower: float, upper: float, motor: bool, speed: float, torque: float) -> int:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.joints.RevoluteJointDef import RevoluteJointDef
        joint: RevoluteJointDef = RevoluteJointDef()
        joint.initialize(self.fixed, self.attach(layer, layer.gdObject.name).body, self.point(x, y))
        joint.referenceAngle = math.radians(reference)
        joint.enableLimit = limit
        joint.lowerAngle = math.radians(lower)
        joint.upperAngle = math.radians(upper)
        joint.enableMotor = motor
        joint.motorSpeed = math.radians(speed)
        joint.maxMotorTorque = torque
        return self.add(self.world.createJoint(joint))
    

    def reactionForce(self, id: int) -> float:
        from org.jbox2d.common.Vec2 import Vec2
        if not (self.joints.containsKey(id)):
            return 0.0
        force: Vec2 = Vec2()
        self.joints.get(id).getReactionForce(60, force)
        return float(force.length())
    

    def body(self, layer: GDGameLayer) -> Body:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.Body import Body
        return self.attach(layer, layer.gdObject.name).body
    

    def stationary(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.BodyType import BodyType
        return self.body(layer).getType() is BodyType.STATIC
    

    def stationaryMode(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.BodyType import BodyType
        self.body(layer).setType(BodyType.STATIC)
    

    def fixedRotation(self, layer: GDGameLayer, fixed: bool) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.Body import Body
        body: Body = self.body(layer)
        if java_predicate(body, "isFixedRotation") != fixed:
            if fixed:
                body.setAngularVelocity(0.0)
            body.setFixedRotation(fixed)
            body.setAwake(True)
    

    def resizeCircle(self, layer: GDGameLayer, diameter: int) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.collision.shapes.CircleShape import CircleShape
        entry: Entry = self.bodies.get(layer)
        if entry is None or not (entry.config.circle):
            return
        circle: CircleShape = CircleShape()
        circle.m_p.set(self.point(entry.config.offsetX, entry.config.offsetY))
        circle.m_radius = ((java_fmax(0.1, float(diameter) * 0.5) / self.scale if self.scale else java_fdiv(java_fmax(0.1, float(diameter) * 0.5), self.scale)))
        entry.config.fixture.shape = circle
        entry.body.destroyFixture(entry.body.getFixtureList())
        entry.body.createFixture(entry.config.fixture)
        entry.body.setTransform(self.center(layer.gdObject), entry.body.getAngle())
    

    def velocity_j2(self, layer: GDGameLayer, velocityX: bool) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.common.Vec2 import Vec2
        v: Vec2 = self.body(layer).getLinearVelocity()
        return ((v.x if velocityX else v.y)) * self.scale
    

    def velocity_j3(self, layer: GDGameLayer, x: float, y: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.Body import Body
        body: Body = self.body(layer)
        body.setLinearVelocity(self.point(x, y))
        body.setAwake(True)

    def velocity(self, *args):
        implementation = __class__.__dict__.get("velocity_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().velocity(*args)
    

    def damping_j1(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.body(layer).getLinearDamping()
    

    def damping_j2(self, layer: GDGameLayer, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.body(layer).setLinearDamping(java_fmax(0, value))

    def damping(self, *args):
        implementation = __class__.__dict__.get("damping_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().damping(*args)
    

    def torque(self, layer: GDGameLayer, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        self.body(layer).applyTorque(value)
    

    def dragging(self, layer: GDGameLayer) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        return self.bodies.containsKey(layer) and self.bodies.get(layer).dragId > 0
    

    def release(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.dragging(layer):
            entry: Entry = self.bodies.get(layer)
            self.remove(entry.dragId)
            entry.dragId = 0
    

    def dragButton(self, layer: GDGameLayer, name: str) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if self.bodies.containsKey(layer):
            self.bodies.get(layer).config.button = name
    

    def dragSetting(self, layer: GDGameLayer, property: str, value: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.bodies.containsKey(layer)):
            return
        config: Config = self.bodies.get(layer).config
        if java_equals("SetMaxForce", property):
            config.force = value
        if java_equals("SetFrequency", property):
            config.frequency = value
        if java_equals("SetDamping", property):
            config.damping = value
    

    def mass(self, layer: GDGameLayer) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.Body import Body
        if not (self.bodies.containsKey(layer)) and not (self.templates.containsKey(layer.gdObject.name)):
            return 0.0
        body: Body = self.body(layer)
        body.setAwake(True)
        return body.getMass()
    

    def massCenter(self, layer: GDGameLayer, horizontal: bool) -> float:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.common.Vec2 import Vec2
        if not (self.bodies.containsKey(layer)) and not (self.templates.containsKey(layer.gdObject.name)):
            return (layer.gdObject.CenterX() if horizontal else layer.gdObject.CenterY())
        center: Vec2 = self.body(layer).getWorldCenter()
        return ((center.x if horizontal else center.y)) * self.scale
    

    def impulseToward(self, layer: GDGameLayer, magnitude: float, x: float, y: float, px: float, py: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.common.Vec2 import Vec2
        position: Vec2 = self.body(layer).getPosition()
        angle: float = math.atan2((y / self.scale if self.scale else java_fdiv(y, self.scale)) - position.y, (x / self.scale if self.scale else java_fdiv(x, self.scale)) - position.x)
        self.impulseAt(layer, magnitude * math.cos(angle), magnitude * math.sin(angle), px, py)
    

    def impulseAt(self, layer: GDGameLayer, x: float, y: float, px: float, py: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.common.Vec2 import Vec2
        self.body(layer).applyLinearImpulse(Vec2.of(x, y), self.point(px, py))
    

    def forceAt(self, layer: GDGameLayer, x: float, y: float, px: float, py: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.common.Vec2 import Vec2
        self.body(layer).applyForce(Vec2.of(x, y), self.point(px, py))
    

    def dynamic(self, layer: GDGameLayer) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.dynamics.BodyType import BodyType
        self.attach(layer, layer.gdObject.name).body.setType(BodyType.DYNAMIC)
    

    def force(self, layer: GDGameLayer, strength: float, x: float, y: float, px: float, py: float) -> None:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.jbox2d.common.Vec2 import Vec2
        from org.jbox2d.dynamics.Body import Body
        body: Body = self.attach(layer, layer.gdObject.name).body
        direction: Vec2 = self.point(x, y).sub(body.getPosition())
        if direction.normalize() > 0:
            body.applyForce(direction.mulLocal(strength), self.point(px, py))
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def touching_j3_1(self, layer: GDGameLayer, others: ArrayList[GDGameLayer], started: bool) -> bool:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        for other in others:
            if getattr(self, "touching_j3_2", self.touching)(layer, other, started):
                return True
        return False
    

    # Java overloaded method with the same parameter count: Python keeps the last definition
    def touching_j3_2(self, layer: GDGameLayer, other: GDGameLayer, started: bool) -> bool:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        if not (self.bodies.containsKey(layer)):
            return False
        entry: Entry = self.bodies.get(layer)
        if not (entry.trackingContacts):
            entry.trackingContacts = True
            entry.contacts.sample(entry.body)
        return self.bodies.containsKey(other) and entry.contacts.touching(self.bodies.get(other).body, started)

    def touching(self, *args):
        if len(args) == 3 and True and (args[0] is None or any(base.__name__ == "GDGameLayer" for base in type(args[0]).__mro__)) and (args[1] is None or any(base.__name__ == "ArrayList" for base in type(args[1]).__mro__)) and isinstance(args[2], bool):
            return __class__.__dict__["touching_j3_1"].__get__(self, __class__)(*args)
        if len(args) == 3:
            return __class__.__dict__["touching_j3_2"].__get__(self, __class__)(*args)
        implementation = __class__.__dict__.get("touching_j" + str(len(args)))
        if implementation is not None: return implementation.__get__(self, __class__)(*args)
        return super().touching(*args)
    

    # throws Exception
    def step(self, state: GDInstructionState, elapsed: long) -> None:
        from org.allbinary.game.canvas.GDInstructionState import GDInstructionState
        from java.util.Iterator import Iterator
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.jbox2d.common.Vec2 import Vec2
        from org.jbox2d.dynamics.BodyType import BodyType
        from org.jbox2d.dynamics.joints.Joint import Joint
        self.contactQueries.clear()
        it: Iterator[GDGameLayer] = self.bodies.keySet().iterator()
        while java_predicate(it, "hasNext"):
            layer: GDGameLayer = it.next()
            entry: Entry = self.bodies.get(layer)
            if entry.seen == self.frame and not (java_predicate(layer, "isDestroyed")):
                anyType: GDObject = layer.gdObject
                moved: bool = (entry.x != anyType.X() or entry.y != anyType.Y()) and state.eventForces.speed(layer) > 0
                if moved or entry.angle != anyType.Angle():
                    position: Vec2 = (self.center(anyType) if moved else entry.body.getPosition())
                    entry.body.setTransform(position, math.radians(anyType.Angle()))
                    entry.body.setAwake(True)
            if entry.seen != self.frame or java_predicate(layer, "isDestroyed"):
                joints: Iterator[Joint] = self.joints.values().iterator()
                while java_predicate(joints, "hasNext"):
                    joint: Joint = joints.next()
                    if joint.getBodyB() is entry.body or joint.getBodyA() is entry.body:
                        self.drives.remove(joint)
                        joints.remove()
                self.world.destroyBody(entry.body)
                it.remove()
                continue
            config: Config = entry.config
            if len(config.activationName) > 0:
                active: bool = state.enabled(layer, config.activationName)
                if java_predicate(entry.body, "isActive") != active:
                    if active:
                        entry.body.setTransform(self.center(layer.gdObject), math.radians(layer.gdObject.Angle()))
                        entry.body.setAwake(True)
                    entry.body.setActive(active)
                if not (active):
                    if entry.dragId > 0:
                        self.remove(entry.dragId)
                        entry.dragId = 0
                    entry.contacts.begin(entry.body)
                    continue
            if entry.trackingContacts:
                self.contactQueries.add(entry)
            if not (config.draggable):
                continue
            if entry.dragId == 0 and state.touchStarted and state.pointerDown(config.button):
                entry.dragPointer = state.physicsPress(layer)
                if entry.dragPointer != GDInstructionState.NO_PHYSICS_POINTER:
                    entry.dragId = self.mouse(layer, state.physicsPointer(layer, entry.dragPointer, True, True), state.physicsPointer(layer, entry.dragPointer, True, False), config.force, config.frequency, config.damping)
            if entry.dragId > 0:
                if state.pointerDown(config.button) and state.physicsHeld(entry.dragPointer):
                    self.target(entry.dragId, state.physicsPointer(layer, entry.dragPointer, False, True), state.physicsPointer(layer, entry.dragPointer, False, False))
                else:
                    self.remove(entry.dragId)
                    entry.dragId = 0
        if elapsed <= 0:
            return
        if self.rate == 0.0:
            self.world.clearForces()
            return
        seconds: float = (float(min(100, elapsed)) * self.rate / 1000.0)
        for entry in self.contactQueries:
            entry.contacts.begin(entry.body)
        steps: int = min(60, max(1, java_d2i(math.ceil(seconds * 60.0))))
        for frameIndex in range(0, steps):
            if not (java_predicate(self.drives, "isEmpty")):
                for joint in self.drives.keySet():
                    self.drives.get(joint).step(joint, (seconds / float(steps) if float(steps) else java_fdiv(seconds, float(steps))))
            if seconds > 0.0:
                self.inverseStep = (float(steps) / seconds if seconds else java_fdiv(float(steps), seconds))
            self.pool.step(self.world, (seconds / float(steps) if float(steps) else java_fdiv(seconds, float(steps))), 8, 4)
            for entry in self.contactQueries:
                entry.contacts.sample(entry.body)
        self.world.clearForces()
        for layer in self.bodies.keySet():
            entry: Entry = self.bodies.get(layer)
            if not (java_predicate(entry.body, "isActive")) or entry.body.getType() is BodyType.STATIC:
                continue
            anyType: GDObject = layer.gdObject
            position: Vec2 = entry.body.getPosition()
            entry.x = java_round(position.x * self.scale - float(anyType.width) * 0.5, 32)
            entry.y = java_round(position.y * self.scale - float(anyType.height) * 0.5, 32)
            entry.angle = ((int(java_round(java_frem(math.degrees(entry.body.getAngle()), 360.0))) + 32768) % 65536 - 32768)
            layer.setPosition(entry.x, entry.y, layer.getZP())
            if entry.angle != anyType.Angle():
                anyType.setAngle(entry.angle, layer)
            layer.updateGDObject(elapsed)
            entry.angle = anyType.Angle()
        for camera in self.cameraTargets.keySet():
            target: GDGameLayer = self.cameraTargets.get(camera)
            if self.bodies.containsKey(target) and not (java_predicate(target, "isDestroyed")):
                focus: GDObject = target.gdObject
                util: GDUtil = GDUtil.getInstance()
                state.centerWorldView(camera, focus.X() + java_idiv(focus.width, 2) - java_divide(util.SceneWindowWidth(), 2), focus.Y() + java_idiv(focus.height, 2) - java_divide(util.SceneWindowHeight(), 2))
        self.cameraTargets.clear()
# from java.util.ArrayList import ArrayList
# from java.util.HashMap import HashMap
# from java.util.IdentityHashMap import IdentityHashMap
# from java.util.Iterator import Iterator
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.jbox2d.collision.shapes.CircleShape import CircleShape
# from org.jbox2d.collision.shapes.PolygonShape import PolygonShape
# from org.jbox2d.common.Vec2 import Vec2
# from org.jbox2d.dynamics.Body import Body
# from org.jbox2d.dynamics.BodyDef import BodyDef
# from org.jbox2d.dynamics.BodyType import BodyType
# from org.jbox2d.dynamics.FixtureDef import FixtureDef
# from org.jbox2d.dynamics.World import World
# from org.jbox2d.dynamics.joints.FrictionJointDef import FrictionJointDef
# from org.jbox2d.dynamics.joints.GearJointDef import GearJointDef
# from org.jbox2d.dynamics.joints.Joint import Joint
# from org.jbox2d.dynamics.joints.PrismaticJoint import PrismaticJoint
# from org.jbox2d.dynamics.joints.RevoluteJoint import RevoluteJoint
# from org.jbox2d.dynamics.joints.WheelJoint import WheelJoint
# from org.jbox2d.dynamics.joints.MouseJoint import MouseJoint
# from org.jbox2d.dynamics.joints.MouseJointDef import MouseJointDef
# from org.jbox2d.dynamics.joints.RevoluteJointDef import RevoluteJointDef
from org.allbinary.game.canvas.GDPhysicsPool import GDPhysicsPool
from org.allbinary.game.canvas.GDInstructionState import GDInstructionState
from org.allbinary.game.canvas.GDPhysicsContacts import GDPhysicsContacts


