# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPhysicsWorld
extends JObject

const jinterfaces_GDPhysicsWorld = " "
const jclassname_GDPhysicsWorld = "org.allbinary.game.canvas.GDPhysicsWorld"
var pool_pGDPhysicsWorld = null
var world_pGDPhysicsWorld = null
var fixed_pGDPhysicsWorld = null
var bodies_pGDPhysicsWorld = null
var contactQueries_pGDPhysicsWorld = null
var joints_pGDPhysicsWorld = null
var cameraTargets_pGDPhysicsWorld = null
var templates_pGDPhysicsWorld = null
var sequence_pGDPhysicsWorld = 0
var scale_pGDPhysicsWorld = 100.0
var rate_pGDPhysicsWorld = 1.0
var frame_pGDPhysicsWorld = 0
var drives_pGDPhysicsWorld = null
var inverseStep_pGDPhysicsWorld = 60.0

func jfields_GDPhysicsWorld():
    self.pool_pGDPhysicsWorld = GDPhysicsPool.new().jinit_GDPhysicsPool_0()
    self.world_pGDPhysicsWorld = World.withPool_2(Vec2.of_2(0.0, 9.8), self.pool_pGDPhysicsWorld)
    self.fixed_pGDPhysicsWorld = self.world_pGDPhysicsWorld.createBody_1(BodyDef.new().jinit_BodyDef_0())
    self.bodies_pGDPhysicsWorld = IdentityHashMap.new().jinit_IdentityHashMap_0()
    self.contactQueries_pGDPhysicsWorld = ArrayList.new().jinit_ArrayList_0()
    self.joints_pGDPhysicsWorld = HashMap.new().jinit_HashMap_0()
    self.cameraTargets_pGDPhysicsWorld = HashMap.new().jinit_HashMap_0()
    self.templates_pGDPhysicsWorld = HashMap.new().jinit_HashMap_0()
    self.drives_pGDPhysicsWorld = IdentityHashMap.new().jinit_IdentityHashMap_0()
    return self

func jinit_GDPhysicsWorld_0():
    super.jinit_JObject_0()
    self.jfields_GDPhysicsWorld()
    return self

func followCamera_2(name, layer):
    self.cameraTargets_pGDPhysicsWorld.put_2(name, layer)
    if jexc_pending[0] and JThrowable.pending != null: return

func timeScale_0():
    return self.rate_pGDPhysicsWorld

func timeScale_1(rate):
    if (rate >= 0.0):
        self.rate_pGDPhysicsWorld = rate

func gravity_2(x, y):
    var jcN136419 = Vec2.of_2(J.jtofloat(x), J.jtofloat(y))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.world_pGDPhysicsWorld.setGravity_1(jcN136419)
    if jexc_pending[0] and JThrowable.pending != null: return
    for entry in J.jiterable(self.bodies_pGDPhysicsWorld.values_0()):
        entry.body.setAwake_1(true)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func ready_0():
    return (self.frame_pGDPhysicsWorld > 0)

func restorePlacement_1(layer):
    if ((not self.bodies_pGDPhysicsWorld.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var entry = self.bodies_pGDPhysicsWorld.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var anyType = layer.gdObject
    var jcN137832 = anyType.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    entry.x = jcN137832
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN137873 = anyType.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    entry.y = jcN137873
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN137914 = anyType.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    entry.angle = jcN137914
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN137942 = entry.body
    var jcN137960 = center_1(anyType)
    if jexc_pending[0] and JThrowable.pending != null: return
    jrN137942.setTransform_2(jcN137960, J.jtofloat(Math.toRadians_1(float(entry.angle))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN138038 = entry.body
    var jcN138056 = Vec2.new().jinit_Vec2_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jrN138038.setLinearVelocity_1(jcN138056)
    if jexc_pending[0] and JThrowable.pending != null: return
    entry.body.setAngularVelocity_1(0.0)
    if jexc_pending[0] and JThrowable.pending != null: return
    entry.body.setAwake_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return

func begin_3(scale, gravityX, gravityY):
    self.cameraTargets_pGDPhysicsWorld.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.frame_pGDPhysicsWorld == 0):
        self.scale_pGDPhysicsWorld = (J.jtofloat(scale) if (scale > 0.0) else float(100))
        var jcN138325 = Vec2.of_2(J.jtofloat(gravityX), J.jtofloat(gravityY))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.world_pGDPhysicsWorld.setGravity_1(jcN138325)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.world_pGDPhysicsWorld.setAutoClearForces_1(false)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.frame_pGDPhysicsWorld = J.jint(self.frame_pGDPhysicsWorld + 1)

func bind_24(layers, name, bodyType, shape, width, height, offsetX, offsetY, density, friction, restitution, gravityScale, linearDamping, angularDamping, fixedRotation, bullet, canSleep, category, mask, draggable, button, force, frequency, damping):
    if ((not self.templates_pGDPhysicsWorld.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        var config = Config.new().jinit_Config_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN138643 = J.s_equals_1("Static", bodyType)
        if jexc_pending[0] and JThrowable.pending != null: return
        config.body.type = (BodyType.jget_STATIC() if jcN138643 else (BodyType.jget_KINEMATIC() if J.s_equals_1("Kinematic", bodyType) else BodyType.jget_DYNAMIC()))
        if jexc_pending[0] and JThrowable.pending != null: return
        config.body.bullet = bullet
        config.body.fixedRotation = fixedRotation
        config.body.allowSleep = canSleep
        config.body.gravityScale = J.jtofloat(gravityScale)
        config.body.linearDamping = J.jtofloat(linearDamping)
        config.body.angularDamping = J.jtofloat(angularDamping)
        config.fixture.filter.categoryBits = category
        config.fixture.filter.maskBits = mask
        config.fixture.density = J.jtofloat(Math.max_2(0, density))
        if jexc_pending[0] and JThrowable.pending != null: return
        config.fixture.friction = J.jtofloat(Math.max_2(0, friction))
        if jexc_pending[0] and JThrowable.pending != null: return
        config.fixture.restitution = J.jtofloat(Math.max_2(0, restitution))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN139351 = J.s_equals_1("Circle", shape)
        if jexc_pending[0] and JThrowable.pending != null: return
        config.circle = jcN139351
        if jexc_pending[0] and JThrowable.pending != null: return
        config.width = width
        config.height = height
        config.offsetX = offsetX
        config.offsetY = offsetY
        config.draggable = draggable
        config.button = button
        config.force = force
        config.frequency = frequency
        config.damping = damping
        self.templates_pGDPhysicsWorld.put_2(name, config)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                i = J.jint(i + 1)
            if not (((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            if layer.isDestroyed_0():
                continue
            if jexc_pending[0] and JThrowable.pending != null: return
            var entry = attach_2(layer, name)
            if jexc_pending[0] and JThrowable.pending != null: return
            var anyType = layer.gdObject
            entry.seen = self.frame_pGDPhysicsWorld
            var jrN139994 = entry.x
            var jcN140010 = anyType.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((((jrN139994 != jcN140010) or (entry.y != anyType.Y_0())) or (entry.angle != anyType.Angle_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN140118 = entry.body
                var jcN140136 = center_1(anyType)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN140178 = anyType.Angle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                jrN140118.setTransform_2(jcN140136, J.jtofloat(Math.toRadians_1(float(jcN140178))))
                if jexc_pending[0] and JThrowable.pending != null: return
                entry.body.setAwake_1(true)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func configureActivation_2(anyType, behavior):
    var jcN140869 = self.templates_pGDPhysicsWorld.get_1(anyType)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN140869.activationName = behavior
    if jexc_pending[0] and JThrowable.pending != null: return

func anchor_4(anyType, point, x, y):
    if (self.frame_pGDPhysicsWorld == 1):
        var jcN141031 = self.templates_pGDPhysicsWorld.get_1(anyType)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN141072 = Vec2.of_2(J.jtofloat(x), J.jtofloat(y))
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN141031.anchors.put_2(point, jcN141072)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func hasAnchor_2(layer, name):
    var jcN141252 = self.bodies_pGDPhysicsWorld.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN141252 and (((self.bodies_pGDPhysicsWorld.get_1(layer).config.anchors.containsKey_1(name) or J.s_equalsIgnoreCase_1("Centre", name)) or J.s_equalsIgnoreCase_1("Center", name))))

func anchorValue_3(layer, name, horizontal):
    var entry = self.bodies_pGDPhysicsWorld.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var anyType = layer.gdObject
    if ((not entry.config.anchors.containsKey_1(name))) and not (jexc_pending[0] and JThrowable.pending != null):
        return float((anyType.CenterX_0() if horizontal else anyType.CenterY_0()))
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var point = entry.config.anchors.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var local = point_2((float(J.jtofloat(point.x * Math.abs_1(anyType.scaleX))) - (float(anyType.width) * 0.5)), (float(J.jtofloat(point.y * Math.abs_1(anyType.scaleY))) - (float(anyType.height) * 0.5)))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var worldPoint = entry.body.getWorldPoint_1(local)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return float(J.jtofloat(self.scale_pGDPhysicsWorld * ((worldPoint.x if horizontal else worldPoint.y))))

func point_2(x, y):
    var jcN142250 = (float(x) / float(self.scale_pGDPhysicsWorld))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN142286 = (float(y) / float(self.scale_pGDPhysicsWorld))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return Vec2.of_2(J.jtofloat((jcN142250)), J.jtofloat((jcN142286)))

func center_1(anyType):
    var jcN142411 = anyType.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jrN142431 = anyType.width
    var jcN142457 = anyType.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return point_2((float(jcN142411) + (float(jrN142431) * 0.5)), (float(jcN142457) + (float(anyType.height) * 0.5)))

func attach_2(layer, name):
    if self.bodies_pGDPhysicsWorld.containsKey_1(layer):
        return self.bodies_pGDPhysicsWorld.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var config = self.templates_pGDPhysicsWorld.get_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (config == null):
        JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1((J.jstrs("Missing Physics2 definition ") + J.jstrs(name))))
        return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var anyType = layer.gdObject
    var jrN142821 = config.body.position
    var jcN142847 = center_1(anyType)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    jrN142821.set_1(jcN142847)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN142923 = anyType.Angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    config.body.angle = J.jtofloat(Math.toRadians_1(float(jcN142923)))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var body = self.world_pGDPhysicsWorld.createBody_1(config.body)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if config.circle:
        var circle = CircleShape.new().jinit_CircleShape_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jrN143585 = circle.m_p
        var jcN143603 = point_2(config.offsetX, config.offsetY)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        jrN143585.set_1(jcN143603)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var radius = (config.width if (config.width > 0.0) else (float(((((int(anyType.width + anyType.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * 0.25))
        var jcN143806 = (float(Math.max_2(0.1, radius)) / float(self.scale_pGDPhysicsWorld))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        circle.m_radius = J.jtofloat((jcN143806))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        config.fixture.shape = circle
    else:
        var rectangle = PolygonShape.new().jinit_PolygonShape_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var w = (config.width if (config.width > 0.0) else float(anyType.width))
        var h = (config.height if (config.height > 0.0) else float(anyType.height))
        var jcN143298 = (float((Math.max_2(0.1, w) * 0.5)) / float(self.scale_pGDPhysicsWorld))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN143366 = (float((Math.max_2(0.1, h) * 0.5)) / float(self.scale_pGDPhysicsWorld))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN143428 = point_2(config.offsetX, config.offsetY)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        rectangle.setAsOrientedBox_4(J.jtofloat((jcN143298)), J.jtofloat((jcN143366)), jcN143428, 0.0)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        config.fixture.shape = rectangle
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    body.createFixture_1(config.fixture)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var entry = Entry.new().jinit_Entry_3(body, config, anyType)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    entry.seen = self.frame_pGDPhysicsWorld
    self.bodies_pGDPhysicsWorld.put_2(layer, entry)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return entry

func connect_4(type, first, second, data):
    if J.jsame(first, second):
        return 0
    var a = body_1(first)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var b = body_1(second)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if J.s_equals_1(type, "Physics2::AddMotorJoint"):
        var link = FrictionJointDef.new().jinit_FrictionJointDef_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0
        link.bodyA = a
        link.bodyB = b
        var jcN146760 = data.p_1(9)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN146743 = GDPhysicsJoints.enabled_1(jcN146760)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        link.collideConnected = jcN146743
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var drive = Drive.new().jinit_Drive_2(data, self.scale_pGDPhysicsWorld)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var handle = self.world_pGDPhysicsWorld.createJoint_1(link)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        self.drives_pGDPhysicsWorld.put_2(handle, drive)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return add_1(handle)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN147025 = GDPhysicsJoints.create_5(type, a, b, data, self.scale_pGDPhysicsWorld)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN147005 = self.world_pGDPhysicsWorld.createJoint_1(jcN147025)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return add_1(jcN147005)

func gear_1(data):
    var jcN147262 = data.n_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var first = self.joints_pGDPhysicsWorld.get_1(J.jd2i(jcN147262))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN147349 = data.n_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var second = self.joints_pGDPhysicsWorld.get_1(J.jd2i(jcN147349))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if ((J.jsame(first, second) or (not ((J.jinstanceof(first, "RevoluteJoint") or J.jinstanceof(first, "PrismaticJoint"))))) or (not ((J.jinstanceof(second, "RevoluteJoint") or J.jinstanceof(second, "PrismaticJoint"))))):
        return 0
    var gear = GearJointDef.new().jinit_GearJointDef_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    gear.joint1 = first
    gear.joint2 = second
    var jcN147688 = first.getBodyB_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    gear.bodyA = jcN147688
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN147729 = second.getBodyB_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    gear.bodyB = jcN147729
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN147784 = data.p_1(4)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN147777 = J.s_length_0(jcN147784)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    gear.ratio = (float(1) if (jcN147777 == 0) else J.jtofloat(data.n_1(4)))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN147891 = data.p_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN147874 = GDPhysicsJoints.enabled_1(jcN147891)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    gear.collideConnected = jcN147874
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN147933 = self.world_pGDPhysicsWorld.createJoint_1(gear)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return add_1(jcN147933)

func sleeping_1(layer):
    var jcN148060 = self.bodies_pGDPhysicsWorld.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN148060 and (not body_1(layer).isAwake_0()))

func firstJointBody_2(layer, id):
    var jcN148184 = self.joints_pGDPhysicsWorld.containsKey_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((jcN148184 and self.bodies_pGDPhysicsWorld.containsKey_1(layer)) and J.jsame(self.joints_pGDPhysicsWorld.get_1(id).getBodyA_0(), body_1(layer)))

func changeGravityY_1(data):
    var jcN148400 = self.world_pGDPhysicsWorld.getGravity_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN148444 = self.world_pGDPhysicsWorld.getGravity_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN148420 = data.speedValue_2(jcN148444.y, 2)
    if jexc_pending[0] and JThrowable.pending != null: return
    gravity_2(jcN148400.x, jcN148420)
    if jexc_pending[0] and JThrowable.pending != null: return

func jointValue_2(property, id):
    var joint = self.joints_pGDPhysicsWorld.get_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if self.drives_pGDPhysicsWorld.containsKey_1(joint):
        var drive = self.drives_pGDPhysicsWorld.get_1(joint)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MotorJointOffsetX", property):
            return (drive.offset.x * self.scale_pGDPhysicsWorld)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MotorJointOffsetY", property):
            return (drive.offset.y * self.scale_pGDPhysicsWorld)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MotorJointAngularOffset", property):
            return Math.toDegrees_1(drive.angle)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MotorJointMaxForce", property):
            return float(drive.force)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MotorJointMaxTorque", property):
            return float(drive.torque)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_equals_1("MotorJointCorrectionFactor", property):
            return float(drive.correction)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return GDPhysicsJointSettings.read_5(self.joints_pGDPhysicsWorld, joint, property, self.scale_pGDPhysicsWorld, self.inverseStep_pGDPhysicsWorld)

func adjustJoint_2(type, data):
    var id = J.jd2i(data.n_1(2))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.joints_pGDPhysicsWorld.containsKey_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var joint = self.joints_pGDPhysicsWorld.get_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN149444 = J.s_length_0("Physics2::")
    if jexc_pending[0] and JThrowable.pending != null: return
    var property = J.s_substring_1(type, jcN149444)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN149484 = joint.getBodyA_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN149484.setAwake_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN149519 = joint.getBodyB_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN149519.setAwake_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_startsWith_1(property, "Enable"):
        var jcN151071 = data.p_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return
        var enabled = GDPhysicsJoints.enabled_1(jcN151071)
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.jinstanceof(joint, "RevoluteJoint"):
            if J.s_equals_1(property, "EnableRevoluteJointLimits"):
                (joint).enableLimit_1(enabled)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif J.s_equals_1(property, "EnableRevoluteJointMotor"):
                (joint).enableMotor_1(enabled)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif J.jinstanceof(joint, "PrismaticJoint"):
            if J.s_equals_1(property, "EnablePrismaticJointLimits"):
                (joint).enableLimit_1(enabled)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif J.s_equals_1(property, "EnablePrismaticJointMotor"):
                (joint).enableMotor_1(enabled)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif ((J.jinstanceof(joint, "WheelJoint") and J.s_equals_1(property, "EnableWheelJointMotor"))) and not (jexc_pending[0] and JThrowable.pending != null):
            (joint).enableMotor_1(enabled)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif ((J.s_equals_1(property, "RevoluteJointLimits") and J.jinstanceof(joint, "RevoluteJoint"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN150819 = data.n_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return
        var lower = J.jtofloat(Math.toRadians_1(jcN150819))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN150899 = data.n_1(4)
        if jexc_pending[0] and JThrowable.pending != null: return
        var upper = J.jtofloat(Math.toRadians_1(jcN150899))
        if jexc_pending[0] and JThrowable.pending != null: return
        if (lower <= upper):
            (joint).setLimits_2(lower, upper)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    elif ((J.s_equals_1(property, "PrismaticJointLimits") and J.jinstanceof(joint, "PrismaticJoint"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN150557 = data.n_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return
        var lower = J.jtofloat(J.jtofloat(jcN150557) / self.scale_pGDPhysicsWorld)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN150634 = data.n_1(4)
        if jexc_pending[0] and JThrowable.pending != null: return
        var upper = J.jtofloat(J.jtofloat(jcN150634) / self.scale_pGDPhysicsWorld)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (lower <= upper):
            (joint).setLimits_2(lower, upper)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    elif self.drives_pGDPhysicsWorld.containsKey_1(joint):
        var drive = self.drives_pGDPhysicsWorld.get_1(joint)
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.s_equals_1(property, "MotorJointOffset"):
            var jrN150406 = drive.offset
            var jcN150431 = data.n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN150424 = J.jtofloat(J.jtofloat(jcN150431) / self.scale_pGDPhysicsWorld)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN150478 = data.n_1(4)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN150471 = J.jtofloat(J.jtofloat(jcN150478) / self.scale_pGDPhysicsWorld)
            if jexc_pending[0] and JThrowable.pending != null: return
            jrN150406.setXY_2(jcN150424, jcN150471)
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            var jcN149953 = jointValue_2(property, id)
            if jexc_pending[0] and JThrowable.pending != null: return
            var value = J.jtofloat(data.speedValue_2(jcN149953, 3))
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((J.s_equals_1(property, "MotorJointMaxForce") and (value >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
                drive.force = value
            elif jexc_pending[0] and JThrowable.pending != null: return
            elif ((J.s_equals_1(property, "MotorJointMaxTorque") and (value >= 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
                drive.torque = value
            elif jexc_pending[0] and JThrowable.pending != null: return
            elif (((J.s_equals_1(property, "MotorJointCorrectionFactor") and (value >= 0.0)) and (value <= 1.0))) and not (jexc_pending[0] and JThrowable.pending != null):
                drive.correction = value
            elif jexc_pending[0] and JThrowable.pending != null: return
            elif J.s_equals_1(property, "MotorJointAngularOffset"):
                drive.angle = J.jtofloat(Math.toRadians_1(value))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN149763 = jointValue_2(property, id)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN149746 = data.speedValue_2(jcN149763, 3)
        if jexc_pending[0] and JThrowable.pending != null: return
        GDPhysicsJointSettings.update_4(joint, property, jcN149746, self.scale_pGDPhysicsWorld)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func add_1(joint):
    self.sequence_pGDPhysicsWorld = J.jint(self.sequence_pGDPhysicsWorld + 1)
    var jtemp14 = self.sequence_pGDPhysicsWorld
    var id = jtemp14
    self.joints_pGDPhysicsWorld.put_2(id, joint)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN151781 = joint.getBodyB_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    jcN151781.setAwake_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return id

func mouse_6(layer, x, y, force, frequency, damping):
    var joint = MouseJointDef.new().jinit_MouseJointDef_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.bodyA = self.fixed_pGDPhysicsWorld
    var jcN151983 = attach_2(layer, layer.gdObject.name)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.bodyB = jcN151983.body
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jrN152042 = joint.target
    var jcN152060 = point_2(x, y)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    jrN152042.set_1(jcN152060)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.maxForce = J.jtofloat(Math.max_2(0, force))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.frequencyHz = (J.jtofloat(frequency) if (frequency > 0.0) else float(1))
    joint.dampingRatio = J.jtofloat(Math.max_2(0, damping))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN152302 = self.world_pGDPhysicsWorld.createJoint_1(joint)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return add_1(jcN152302)

func target_3(id, x, y):
    if (J.jinstanceof(self.joints_pGDPhysicsWorld.get_1(id), "MouseJoint")) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN152547 = self.joints_pGDPhysicsWorld.get_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN152589 = point_2(x, y)
        if jexc_pending[0] and JThrowable.pending != null: return
        (jcN152547).setTarget_1(jcN152589)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func remove_1(id):
    if self.joints_pGDPhysicsWorld.containsKey_1(id):
        var joint = self.joints_pGDPhysicsWorld.remove_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.drives_pGDPhysicsWorld.remove_1(joint)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.world_pGDPhysicsWorld.destroyJoint_1(joint)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func pivot_10(layer, x, y, limit, reference, lower, upper, motor, speed, torque):
    var joint = RevoluteJointDef.new().jinit_RevoluteJointDef_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jrN153024 = layer.gdObject.name
    var jcN153004 = attach_2(layer, jrN153024)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN153051 = point_2(x, y)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.initialize_3(self.fixed_pGDPhysicsWorld, jcN153004.body, jcN153051)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.referenceAngle = J.jtofloat(Math.toRadians_1(reference))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.enableLimit = limit
    joint.lowerAngle = J.jtofloat(Math.toRadians_1(lower))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.upperAngle = J.jtofloat(Math.toRadians_1(upper))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.enableMotor = motor
    joint.motorSpeed = J.jtofloat(Math.toRadians_1(speed))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    joint.maxMotorTorque = J.jtofloat(torque)
    var jcN153446 = self.world_pGDPhysicsWorld.createJoint_1(joint)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return add_1(jcN153446)

func reactionForce_1(id):
    if ((not self.joints_pGDPhysicsWorld.containsKey_1(id))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var force = Vec2.new().jinit_Vec2_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN153815 = self.joints_pGDPhysicsWorld.get_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    jcN153815.getReactionForce_2(60.0, force)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return float(force.length_0())

func body_1(layer):
    return attach_2(layer, layer.gdObject.name).body

func stationary_1(layer):
    var jcN154053 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return J.jsame(jcN154053.getType_0(), BodyType.jget_STATIC())

func stationaryMode_1(layer):
    var jcN154150 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN154150.setType_1(BodyType.jget_STATIC())
    if jexc_pending[0] and JThrowable.pending != null: return

func fixedRotation_2(layer, fixed):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((body.isFixedRotation_0() != fixed)) and not (jexc_pending[0] and JThrowable.pending != null):
        if fixed:
            body.setAngularVelocity_1(0.0)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        body.setFixedRotation_1(fixed)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.setAwake_1(true)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func resizeCircle_2(layer, diameter):
    var entry = self.bodies_pGDPhysicsWorld.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((entry == null) or (not entry.config.circle)):
        return
    var circle = CircleShape.new().jinit_CircleShape_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN154687 = circle.m_p
    var jcN154705 = point_2(entry.config.offsetX, entry.config.offsetY)
    if jexc_pending[0] and JThrowable.pending != null: return
    jrN154687.set_1(jcN154705)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN154799 = (float(Math.max_2(0.1, (float(diameter) * 0.5))) / float(self.scale_pGDPhysicsWorld))
    if jexc_pending[0] and JThrowable.pending != null: return
    circle.m_radius = J.jtofloat((jcN154799))
    if jexc_pending[0] and JThrowable.pending != null: return
    entry.config.fixture.shape = circle
    var jrN154922 = entry.body
    var jcN154940 = entry.body.getFixtureList_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jrN154922.destroyFixture_1(jcN154940)
    if jexc_pending[0] and JThrowable.pending != null: return
    entry.body.createFixture_1(entry.config.fixture)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN155032 = entry.body
    var jrN155062 = layer.gdObject
    var jcN155050 = center_1(jrN155062)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN155080 = entry.body.getAngle_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jrN155032.setTransform_2(jcN155050, jcN155080)
    if jexc_pending[0] and JThrowable.pending != null: return

func velocity_2(layer, velocityX):
    var jcN155197 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var v = jcN155197.getLinearVelocity_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return float(J.jtofloat(((v.x if velocityX else v.y)) * self.scale_pGDPhysicsWorld))

func velocity_3(layer, x, y):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN155446 = point_2(x, y)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.setLinearVelocity_1(jcN155446)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.setAwake_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return

func damping_1(layer):
    var jcN155601 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return float(jcN155601.getLinearDamping_0())

func damping_2(layer, value):
    var jcN155681 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN155681.setLinearDamping_1(J.jtofloat(Math.max_2(0, value)))
    if jexc_pending[0] and JThrowable.pending != null: return

func torque_2(layer, value):
    var jcN155822 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN155822.applyTorque_1(J.jtofloat(value))
    if jexc_pending[0] and JThrowable.pending != null: return

func dragging_1(layer):
    var jcN155937 = self.bodies_pGDPhysicsWorld.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN155937 and (self.bodies_pGDPhysicsWorld.get_1(layer).dragId > 0))

func release_1(layer):
    if dragging_1(layer):
        var entry = self.bodies_pGDPhysicsWorld.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        remove_1(entry.dragId)
        if jexc_pending[0] and JThrowable.pending != null: return
        entry.dragId = 0
    if jexc_pending[0] and JThrowable.pending != null: return

func dragButton_2(layer, name):
    if self.bodies_pGDPhysicsWorld.containsKey_1(layer):
        var jcN156326 = self.bodies_pGDPhysicsWorld.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN156326.config.button = name
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func dragSetting_3(layer, property, value):
    if ((not self.bodies_pGDPhysicsWorld.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var config = self.bodies_pGDPhysicsWorld.get_1(layer).config
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equals_1("SetMaxForce", property):
        config.force = value
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equals_1("SetFrequency", property):
        config.frequency = value
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equals_1("SetDamping", property):
        config.damping = value
    if jexc_pending[0] and JThrowable.pending != null: return

func mass_1(layer):
    var jcN156862 = self.bodies_pGDPhysicsWorld.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((not jcN156862) and (not self.templates_pGDPhysicsWorld.containsKey_1(layer.gdObject.name)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    body.setAwake_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return float(body.getMass_0())

func massCenter_2(layer, horizontal):
    var jcN157121 = self.bodies_pGDPhysicsWorld.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((not jcN157121) and (not self.templates_pGDPhysicsWorld.containsKey_1(layer.gdObject.name)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return float((layer.gdObject.CenterX_0() if horizontal else layer.gdObject.CenterY_0()))
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN157301 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var center = jcN157301.getWorldCenter_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return float(J.jtofloat(((center.x if horizontal else center.y)) * self.scale_pGDPhysicsWorld))

func impulseToward_6(layer, magnitude, x, y, px, py):
    var jcN157499 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var position = jcN157499.getPosition_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN157577 = (float(y) / float(self.scale_pGDPhysicsWorld))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN157601 = position.y
    var jcN157622 = (float(x) / float(self.scale_pGDPhysicsWorld))
    if jexc_pending[0] and JThrowable.pending != null: return
    var angle = Math.atan2_2((jcN157577 - float(jrN157601)), (jcN157622 - float(position.x)))
    if jexc_pending[0] and JThrowable.pending != null: return
    impulseAt_5(layer, (magnitude * Math.cos_1(angle)), (magnitude * Math.sin_1(angle)), px, py)
    if jexc_pending[0] and JThrowable.pending != null: return

func impulseAt_5(layer, x, y, px, py):
    var jcN157954 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN157978 = Vec2.of_2(J.jtofloat(x), J.jtofloat(y))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN158029 = point_2(px, py)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN157954.applyLinearImpulse_2(jcN157978, jcN158029)
    if jexc_pending[0] and JThrowable.pending != null: return

func forceAt_5(layer, x, y, px, py):
    var jcN158197 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN158221 = Vec2.of_2(J.jtofloat(x), J.jtofloat(y))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN158272 = point_2(px, py)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN158197.applyForce_2(jcN158221, jcN158272)
    if jexc_pending[0] and JThrowable.pending != null: return

func dynamic_1(layer):
    var jcN158447 = attach_2(layer, layer.gdObject.name)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN158447.body.setType_1(BodyType.jget_DYNAMIC())
    if jexc_pending[0] and JThrowable.pending != null: return

func force_6(layer, strength, x, y, px, py):
    var body = attach_2(layer, layer.gdObject.name).body
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN158673 = point_2(x, y)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN158705 = body.getPosition_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var direction = jcN158673.sub_1(jcN158705)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((direction.normalize_0() > 0.0)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN158792 = direction.mulLocal_1(J.jtofloat(strength))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN158827 = point_2(px, py)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.applyForce_2(jcN158792, jcN158827)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func touching_3_GDGameLayer_ArrayList_boolean(layer, others, started):
    for other in J.jiterable(others):
        if touching_3_GDGameLayer_GDGameLayer_boolean(layer, other, started):
            return true
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func touching_3_GDGameLayer_GDGameLayer_boolean(layer, other, started):
    if ((not self.bodies_pGDPhysicsWorld.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var entry = self.bodies_pGDPhysicsWorld.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (not entry.trackingContacts):
        entry.trackingContacts = true
        entry.contacts.sample_1(entry.body)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN159456 = self.bodies_pGDPhysicsWorld.containsKey_1(other)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN159456 and entry.contacts.touching_2(self.bodies_pGDPhysicsWorld.get_1(other).body, started))

func step_2(state, elapsed):
    self.contactQueries_pGDPhysicsWorld.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN159699 = self.bodies_pGDPhysicsWorld.keySet_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var it = jcN159699.iterator_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while (it.hasNext_0()) and not (jexc_pending[0] and JThrowable.pending != null):
        var layer = it.next_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var entry = self.bodies_pGDPhysicsWorld.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((entry.seen == self.frame_pGDPhysicsWorld) and (not layer.isDestroyed_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            var anyType = layer.gdObject
            var jrN160017 = entry.x
            var jcN160033 = anyType.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var moved = ((((jrN160017 != jcN160033) or (entry.y != anyType.Y_0()))) and (state.eventForces.speed_1(layer) > 0.0))
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((moved or (entry.angle != anyType.Angle_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                var position = (center_1(anyType) if moved else entry.body.getPosition_0())
                if jexc_pending[0] and JThrowable.pending != null: return
                var jrN160306 = entry.body
                var jcN160352 = anyType.Angle_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                jrN160306.setTransform_2(position, J.jtofloat(Math.toRadians_1(float(jcN160352))))
                if jexc_pending[0] and JThrowable.pending != null: return
                entry.body.setAwake_1(true)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((entry.seen != self.frame_pGDPhysicsWorld) or layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN160509 = self.joints_pGDPhysicsWorld.values_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var joints = jcN160509.iterator_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            while (joints.hasNext_0()) and not (jexc_pending[0] and JThrowable.pending != null):
                var joint = joints.next_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN160625 = joint.getBodyB_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((J.jsame(jcN160625, entry.body) or J.jsame(joint.getBodyA_0(), entry.body))) and not (jexc_pending[0] and JThrowable.pending != null):
                    self.drives_pGDPhysicsWorld.remove_1(joint)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    joints.remove_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            self.world_pGDPhysicsWorld.destroyBody_1(entry.body)
            if jexc_pending[0] and JThrowable.pending != null: return
            it.remove_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var config = entry.config
        if ((J.s_length_0(config.activationName) > 0)) and not (jexc_pending[0] and JThrowable.pending != null):
            var active = state.enabled_2(layer, config.activationName)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((entry.body.isActive_0() != active)) and not (jexc_pending[0] and JThrowable.pending != null):
                if active:
                    var jrN161080 = entry.body
                    var jrN161110 = layer.gdObject
                    var jcN161098 = center_1(jrN161110)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN161148 = layer.gdObject.Angle_0()
                    if jexc_pending[0] and JThrowable.pending != null: return
                    jrN161080.setTransform_2(jcN161098, J.jtofloat(Math.toRadians_1(float(jcN161148))))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    entry.body.setAwake_1(true)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                entry.body.setActive_1(active)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if (not active):
                if (entry.dragId > 0):
                    remove_1(entry.dragId)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    entry.dragId = 0
                if jexc_pending[0] and JThrowable.pending != null: return
                entry.contacts.begin_1(entry.body)
                if jexc_pending[0] and JThrowable.pending != null: return
                continue
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if entry.trackingContacts:
            self.contactQueries_pGDPhysicsWorld.add_1(entry)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (not config.draggable):
            continue
        if ((((entry.dragId == 0) and state.touchStarted) and state.pointerDown_1(config.button))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN161651 = state.physicsPress_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            entry.dragPointer = jcN161651
            if jexc_pending[0] and JThrowable.pending != null: return
            if (entry.dragPointer != GDInstructionState.jget_NO_PHYSICS_POINTER()):
                var jrN161793 = entry.dragPointer
                var jcN161768 = state.physicsPointer_4(layer, jrN161793, true, true)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161819 = state.physicsPointer_4(layer, entry.dragPointer, true, false)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN161748 = mouse_6(layer, jcN161768, jcN161819, config.force, config.frequency, config.damping)
                if jexc_pending[0] and JThrowable.pending != null: return
                entry.dragId = jcN161748
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (entry.dragId > 0):
            var jcN161968 = state.pointerDown_1(config.button)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((jcN161968 and state.physicsHeld_1(entry.dragPointer))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN162129 = entry.dragId
                var jrN162170 = entry.dragPointer
                var jcN162145 = state.physicsPointer_4(layer, jrN162170, false, true)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN162196 = state.physicsPointer_4(layer, entry.dragPointer, false, false)
                if jexc_pending[0] and JThrowable.pending != null: return
                target_3(jrN162129, jcN162145, jcN162196)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            else:
                remove_1(entry.dragId)
                if jexc_pending[0] and JThrowable.pending != null: return
                entry.dragId = 0
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (elapsed <= 0):
        return
    if (self.rate_pGDPhysicsWorld == 0.0):
        self.world_pGDPhysicsWorld.clearForces_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var seconds = J.jtofloat(((float((float(Math.min_2(100, elapsed)) * self.rate_pGDPhysicsWorld)) / 1000.0)))
    if jexc_pending[0] and JThrowable.pending != null: return
    for entry in J.jiterable(self.contactQueries_pGDPhysicsWorld):
        entry.contacts.begin_1(entry.body)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var steps = Math.min_2(60, Math.max_2(1, J.jd2i(Math.ceil_1(J.jtofloat(seconds * 60.0)))))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var frameIndex = 0
        while ((frameIndex < steps)):
            if ((not self.drives_pGDPhysicsWorld.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                for joint in J.jiterable(self.drives_pGDPhysicsWorld.keySet_0()):
                    var jcN162738 = self.drives_pGDPhysicsWorld.get_1(joint)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jcN162778 = J.jtofloat(seconds / J.jtofloat(steps))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    jcN162738.step_2(joint, jcN162778)
                    if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if (seconds > 0.0):
                var jcN162900 = J.jtofloat(J.jtofloat(steps) / seconds)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.inverseStep_pGDPhysicsWorld = jcN162900
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN162960 = J.jtofloat(seconds / J.jtofloat(steps))
            if jexc_pending[0] and JThrowable.pending != null: return
            self.pool_pGDPhysicsWorld.step_4(self.world_pGDPhysicsWorld, jcN162960, 8, 4)
            if jexc_pending[0] and JThrowable.pending != null: return
            for entry in J.jiterable(self.contactQueries_pGDPhysicsWorld):
                entry.contacts.sample_1(entry.body)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            frameIndex = J.jint(frameIndex + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.world_pGDPhysicsWorld.clearForces_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    for layer in J.jiterable(self.bodies_pGDPhysicsWorld.keySet_0()):
        var entry = self.bodies_pGDPhysicsWorld.get_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN163263 = entry.body.isActive_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((not jcN163263) or J.jsame(entry.body.getType_0(), BodyType.jget_STATIC()))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var anyType = layer.gdObject
        var position = entry.body.getPosition_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        entry.x = Math.round_f(J.jtofloat(J.jtofloat(position.x * self.scale_pGDPhysicsWorld) - J.jtofloat(J.jtofloat(anyType.width) * 0.5)))
        if jexc_pending[0] and JThrowable.pending != null: return
        entry.y = Math.round_f(J.jtofloat(J.jtofloat(position.y * self.scale_pGDPhysicsWorld) - J.jtofloat(J.jtofloat(anyType.height) * 0.5)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN163729 = entry.body.getAngle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        entry.angle = J.jshort(Math.round_1(J.jfrem(Math.toDegrees_1(jcN163729), 360.0)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN163789 = entry.x
        var jrN163805 = entry.y
        var jcN163821 = layer.getZP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.setPosition_3(jrN163789, jrN163805, jcN163821)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((entry.angle != anyType.Angle_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            anyType.setAngle_2(entry.angle, layer)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.updateGDObject_1(elapsed)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN163989 = anyType.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        entry.angle = jcN163989
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    for camera in J.jiterable(self.cameraTargets_pGDPhysicsWorld.keySet_0()):
        var target = self.cameraTargets_pGDPhysicsWorld.get_1(camera)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN164138 = self.bodies_pGDPhysicsWorld.containsKey_1(target)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((jcN164138 and (not target.isDestroyed_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            var focus = target.gdObject
            var util = GDUtil.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN164331 = focus.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN164351 = focus.width
            var jcN164377 = util.SceneWindowWidth_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN164407 = focus.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN164427 = focus.height
            var jcN164453 = util.SceneWindowHeight_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            state.centerWorldView_3(camera, (((int((((int(jcN164331 + J.jdiv(jrN164351, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jdiv(jcN164377, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(jcN164407 + J.jdiv(jrN164427, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - J.jdiv(jcN164453, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cameraTargets_pGDPhysicsWorld.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
class Config extends JObject:
    const jinterfaces_Config = " "
    const jclassname_Config = "org.allbinary.game.canvas.Config"
    var activationName = ""
    var body = null
    var fixture = null
    var anchors = null
    var circle = false
    var width = 0.0
    var height = 0.0
    var offsetX = 0.0
    var offsetY = 0.0
    var draggable = false
    var button = "Left"
    var force = 0.0
    var frequency = 0.0
    var damping = 0.0
    
    func jfields_Config():
        self.body = BodyDef.new().jinit_BodyDef_0()
        self.fixture = FixtureDef.new().jinit_FixtureDef_0()
        self.anchors = HashMap.new().jinit_HashMap_0()
        return self
    
    func jinit_Config_0():
        super.jinit_JObject_0()
        self.jfields_Config()
        return self
class Entry extends JObject:
    const jinterfaces_Entry = " "
    const jclassname_Entry = "org.allbinary.game.canvas.Entry"
    var body = null
    var config = null
    var x = 0
    var y = 0
    var angle = 0
    var seen = 0
    var dragId = 0
    var dragPointer = 0
    var trackingContacts = false
    var contacts = null
    
    func jfields_Entry():
        self.dragPointer = GDInstructionState.jget_NO_PHYSICS_POINTER()
        self.contacts = GDPhysicsContacts.new().jinit_GDPhysicsContacts_0()
        return self
    
    func jinit_Entry_3(body, config, anyType):
        super.jinit_JObject_0()
        self.jfields_Entry()
        self.body = body
        self.config = config
        var jcN137406 = anyType.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.x = jcN137406
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN137442 = anyType.Y_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.y = jcN137442
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN137478 = anyType.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.angle = jcN137478
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
class Drive extends JObject:
    const jinterfaces_Drive = " "
    const jclassname_Drive = "org.allbinary.game.canvas.Drive"
    var offset = null
    var angle = 0.0
    var force = 0.0
    var torque = 0.0
    var correction = 0.0
    
    func jfields_Drive():
        return self
    
    func jinit_Drive_2(data, scale):
        super.jinit_JObject_0()
        self.jfields_Drive()
        var jcN144350 = data.n_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN144343 = J.jtofloat(J.jtofloat(jcN144350) / scale)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN144394 = data.n_1(4)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN144387 = J.jtofloat(J.jtofloat(jcN144394) / scale)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN144326 = Vec2.of_2(jcN144343, jcN144387)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.offset = jcN144326
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN144473 = data.n_1(5)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.angle = J.jtofloat(Math.toRadians_1(jcN144473))
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN144547 = data.n_1(6)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.force = J.jtofloat(Math.max_2(0, jcN144547))
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN144621 = data.n_1(7)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.torque = J.jtofloat(Math.max_2(0, jcN144621))
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN144685 = data.p_1(8)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN144678 = J.s_length_0(jcN144685)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.correction = (0.3 if (jcN144678 == 0) else J.jtofloat(Math.max_2(0, Math.min_2(1, data.n_1(8)))))
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    func step_2(joint, dt):
        var a = joint.getBodyA_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var b = joint.getBodyB_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var target = a.getWorldPoint_1(self.offset)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN145070 = b.getPosition_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var error = target.sub_1(jcN145070)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN145153 = J.jtofloat(self.correction / dt)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN145136 = error.mulLocal_1(jcN145153)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN145181 = a.getLinearVelocityFromWorldPoint_1(target)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN145129 = jcN145136.addLocal_1(jcN145181)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN145212 = b.getLinearVelocity_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var desired = jcN145129.subLocal_1(jcN145212)
        if jexc_pending[0] and JThrowable.pending != null: return
        var speed = desired.normalize_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN145344 = a.getWorldCenter_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN145327 = target.sub_1(jcN145344)
        if jexc_pending[0] and JThrowable.pending != null: return
        var arm = Vec2.cross_2(jcN145327, desired)
        if jexc_pending[0] and JThrowable.pending != null: return
        var inverse = J.jtofloat(J.jtofloat(a.m_invMass + b.m_invMass) + J.jtofloat(J.jtofloat(arm * arm) * a.m_invI))
        if ((inverse > 0.0) and (speed > 0.0)):
            var jcN145621 = J.jtofloat(speed / inverse)
            if jexc_pending[0] and JThrowable.pending != null: return
            var impulse = desired.mulLocal_1(Math.min_2((self.force * dt), jcN145621))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN145690 = b.getWorldCenter_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            b.applyLinearImpulse_2(impulse, jcN145690)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN145729 = impulse.negate_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            a.applyLinearImpulse_2(jcN145729, target)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var angularInverse = J.jtofloat(a.m_invI + b.m_invI)
        if (angularInverse > 0.0):
            var jcN145877 = a.getAngle_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var delta = ((jcN145877 + self.angle) - b.getAngle_0())
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN145967 = J.jtofloat(J.jtofloat(delta * self.correction) / dt)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN146004 = a.getAngularVelocity_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN146021 = b.getAngularVelocity_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var required = J.jtofloat((J.jtofloat(J.jtofloat(jcN145967 + jcN146004) - jcN146021)) / angularInverse)
            if jexc_pending[0] and JThrowable.pending != null: return
            var impulse = Math.max_2(J.jtofloat((-self.torque) * dt), Math.min_2(J.jtofloat(self.torque * dt), required))
            if jexc_pending[0] and JThrowable.pending != null: return
            b.applyAngularImpulse_1(impulse)
            if jexc_pending[0] and JThrowable.pending != null: return
            a.applyAngularImpulse_1((-impulse))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return

