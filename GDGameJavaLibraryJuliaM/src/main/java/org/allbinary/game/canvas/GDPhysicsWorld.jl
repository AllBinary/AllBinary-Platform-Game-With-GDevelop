# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.HashMap
# java-import java.util.IdentityHashMap
# java-import java.util.Iterator
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.layout.GDUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.jbox2d.collision.shapes.CircleShape
# java-import org.jbox2d.collision.shapes.PolygonShape
# java-import org.jbox2d.common.Vec2
# java-import org.jbox2d.dynamics.Body
# java-import org.jbox2d.dynamics.BodyDef
# java-import org.jbox2d.dynamics.BodyType
# java-import org.jbox2d.dynamics.FixtureDef
# java-import org.jbox2d.dynamics.World
# java-import org.jbox2d.dynamics.joints.FrictionJointDef
# java-import org.jbox2d.dynamics.joints.GearJointDef
# java-import org.jbox2d.dynamics.joints.Joint
# java-import org.jbox2d.dynamics.joints.PrismaticJoint
# java-import org.jbox2d.dynamics.joints.RevoluteJoint
# java-import org.jbox2d.dynamics.joints.WheelJoint
# java-import org.jbox2d.dynamics.joints.MouseJoint
# java-import org.jbox2d.dynamics.joints.MouseJointDef
# java-import org.jbox2d.dynamics.joints.RevoluteJointDef

# One Box2D world per active scene. Only layouts with Physics2 request this class. 
mutable struct GDPhysicsWorld <: JObject
    pool_pGDPhysicsWorld::Any
    world_pGDPhysicsWorld::Any
    fixed_pGDPhysicsWorld::Any
    bodies_pGDPhysicsWorld::Any
    contactQueries_pGDPhysicsWorld::Any
    joints_pGDPhysicsWorld::Any
    cameraTargets_pGDPhysicsWorld::Any
    templates_pGDPhysicsWorld::Any
    sequence_pGDPhysicsWorld::Int32
    scale_pGDPhysicsWorld::Float32
    rate_pGDPhysicsWorld::Float64
    frame_pGDPhysicsWorld::Int32
    drives_pGDPhysicsWorld::Any
    inverseStep_pGDPhysicsWorld::Float32
    GDPhysicsWorld() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), 0.0f0, 0.0, Int32(0), nothing, 0.0f0)
end


function initFieldsGDPhysicsWorld(this::GDPhysicsWorld)
    this.pool_pGDPhysicsWorld = AllBinary.newGDPhysicsPool()
    this.world_pGDPhysicsWorld = AllBinary.withPool(World, AllBinary.of(Vec2, (0 % Int32), 9.8f0), this.pool_pGDPhysicsWorld)
    this.fixed_pGDPhysicsWorld = AllBinary.createBody(this.world_pGDPhysicsWorld, AllBinary.newBodyDef())
    this.bodies_pGDPhysicsWorld = AllBinary.newIdentityHashMap()
    this.contactQueries_pGDPhysicsWorld = AllBinary.newArrayList()
    this.joints_pGDPhysicsWorld = AllBinary.newHashMap()
    this.cameraTargets_pGDPhysicsWorld = AllBinary.newHashMap()
    this.templates_pGDPhysicsWorld = AllBinary.newHashMap()
    
    this.scale_pGDPhysicsWorld = 100.0f0
    this.rate_pGDPhysicsWorld = 1.0
    
    this.drives_pGDPhysicsWorld = AllBinary.newIdentityHashMap()
    this.inverseStep_pGDPhysicsWorld = 60.0f0
    nothing
end

function initGDPhysicsWorld(this::GDPhysicsWorld)
    initFieldsGDPhysicsWorld(this)
end

function newGDPhysicsWorld()
    this = GDPhysicsWorld()
    initGDPhysicsWorld(this)
    this
end


function followCamera(this::GDPhysicsWorld, name, layer::jOverloadType(:GDGameLayer))
        AllBinary.put(this.cameraTargets_pGDPhysicsWorld, name, layer)
        nothing
end


function timeScale(this::GDPhysicsWorld)
        return this.rate_pGDPhysicsWorld
end


function timeScale(this::GDPhysicsWorld, rate)
        rate = jAs(Float64, rate)
        if rate >= 0.0
            this.rate_pGDPhysicsWorld = rate
        end
        nothing
end


function gravity(this::GDPhysicsWorld, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        AllBinary.setGravity(this.world_pGDPhysicsWorld, AllBinary.of(Vec2, Float32(x), Float32(y)))
        for entry in jIterable(AllBinary.values(this.bodies_pGDPhysicsWorld))
            AllBinary.setAwake(entry.body, true)
        end
        nothing
end


function ready(this::GDPhysicsWorld)
        return this.frame_pGDPhysicsWorld > (0 % Int32)
end


function restorePlacement(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer)
            return
        end
        local entry = AllBinary.get(this.bodies_pGDPhysicsWorld, layer)
        local anyType = layer.gdObject
        entry.x = AllBinary.X(anyType)
        entry.y = AllBinary.Y(anyType)
        entry.angle = AllBinary.Angle(anyType)
        AllBinary.setTransform(entry.body, AllBinary.center(this, anyType), Float32(jMath_toRadians(entry.angle)))
        AllBinary.setLinearVelocity(entry.body, AllBinary.newVec2())
        AllBinary.setAngularVelocity(entry.body, (0 % Int32))
        AllBinary.setAwake(entry.body, true)
        nothing
end


function begin_(this::GDPhysicsWorld, scale, gravityX, gravityY)
        scale = jAs(Float64, scale)
        gravityX = jAs(Float64, gravityX)
        gravityY = jAs(Float64, gravityY)
        AllBinary.clear(this.cameraTargets_pGDPhysicsWorld)
        if this.frame_pGDPhysicsWorld == (0 % Int32)
            this.scale_pGDPhysicsWorld = (scale > 0.0 ? Float32(scale) : 100.0f0)
            AllBinary.setGravity(this.world_pGDPhysicsWorld, AllBinary.of(Vec2, Float32(gravityX), Float32(gravityY)))
            AllBinary.setAutoClearForces(this.world_pGDPhysicsWorld, false)
        end
        this.frame_pGDPhysicsWorld += Int32(1)
        nothing
end


function bind(this::GDPhysicsWorld, layers::jOverloadType(:BasicArrayList), name, bodyType, shape, width, height, offsetX, offsetY, density, friction, restitution, gravityScale, linearDamping, angularDamping, fixedRotation, bullet, canSleep, category, mask, draggable, button, force, frequency, damping)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        offsetX = jAs(Float64, offsetX)
        offsetY = jAs(Float64, offsetY)
        density = jAs(Float64, density)
        friction = jAs(Float64, friction)
        restitution = jAs(Float64, restitution)
        gravityScale = jAs(Float64, gravityScale)
        linearDamping = jAs(Float64, linearDamping)
        angularDamping = jAs(Float64, angularDamping)
        force = jAs(Float64, force)
        frequency = jAs(Float64, frequency)
        damping = jAs(Float64, damping)
        if !AllBinary.containsKey(this.templates_pGDPhysicsWorld, name)
            local config = AllBinary.newConfig()
            let jO = config.body; jO.type_ = (("Static" == bodyType) ? staticGet_STATIC(BodyType) : (("Kinematic" == bodyType) ? staticGet_KINEMATIC(BodyType) : staticGet_DYNAMIC(BodyType))); end
            config.body.bullet = bullet
            config.body.fixedRotation = fixedRotation
            config.body.allowSleep = canSleep
            config.body.gravityScale = Float32(gravityScale)
            config.body.linearDamping = Float32(linearDamping)
            config.body.angularDamping = Float32(angularDamping)
            config.fixture.filter.categoryBits = category
            config.fixture.filter.maskBits = mask
            config.fixture.density = Float32(Base.max((0 % Int32), density))
            config.fixture.friction = Float32(Base.max((0 % Int32), friction))
            config.fixture.restitution = Float32(Base.max((0 % Int32), restitution))
            config.circle = ("Circle" == shape)
            config.width = width
            config.height = height
            config.offsetX = offsetX
            config.offsetY = offsetY
            config.draggable = draggable
            config.button = button
            config.force = force
            config.frequency = frequency
            config.damping = damping
            AllBinary.put(this.templates_pGDPhysicsWorld, name, config)
        end
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, i))
            if AllBinary.isDestroyed(layer)
                @goto jNext2
            end
            local entry = AllBinary.attach(this, layer, name)
            local anyType = layer.gdObject
            entry.seen = this.frame_pGDPhysicsWorld
            if entry.x != AllBinary.X(anyType) || entry.y != AllBinary.Y(anyType) || entry.angle != AllBinary.Angle(anyType)
                AllBinary.setTransform(entry.body, AllBinary.center(this, anyType), Float32(jMath_toRadians(AllBinary.Angle(anyType))))
                AllBinary.setAwake(entry.body, true)
            end
                @label jNext2
                i += Int32(1)
            end
        end
        nothing
end


function configureActivation(this::GDPhysicsWorld, anyType, behavior)
        let jO = AllBinary.get(this.templates_pGDPhysicsWorld, anyType); jO.activationName = behavior; end
        nothing
end


function anchor(this::GDPhysicsWorld, anyType, point, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        if this.frame_pGDPhysicsWorld == (1 % Int32)
            AllBinary.put(AllBinary.get(this.templates_pGDPhysicsWorld, anyType).anchors, point, AllBinary.of(Vec2, Float32(x), Float32(y)))
        end
        nothing
end


function hasAnchor(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), name)
        return AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer) && (AllBinary.containsKey(AllBinary.get(this.bodies_pGDPhysicsWorld, layer).config.anchors, name) || jEqualsIgnoreCase("Centre", name) || jEqualsIgnoreCase("Center", name))
end


function anchorValue(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), name, horizontal)
        local entry = AllBinary.get(this.bodies_pGDPhysicsWorld, layer)
        local anyType = layer.gdObject
        if !AllBinary.containsKey(entry.config.anchors, name)
            return jAs(Float64, (horizontal ? AllBinary.CenterX(anyType) : AllBinary.CenterY(anyType)))
        end
        local point = AllBinary.get(entry.config.anchors, name)
        local local_ = AllBinary.point(this, jSub(jMul(point.x, Base.abs(anyType.scaleX)), jMul(anyType.width, 0.5)), jSub(jMul(point.y, Base.abs(anyType.scaleY)), jMul(anyType.height, 0.5)))
        local worldPoint = AllBinary.getWorldPoint(entry.body, local_)
        return jAs(Float64, jMul(this.scale_pGDPhysicsWorld, ((horizontal ? jConditionalAs(worldPoint.x, jConditionalType(jFieldType(worldPoint, :x), jFieldType(worldPoint, :y))) : jConditionalAs(worldPoint.y, jConditionalType(jFieldType(worldPoint, :x), jFieldType(worldPoint, :y)))))))
end


function point(this::GDPhysicsWorld, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        return AllBinary.of(Vec2, Float32((jDivide(x, Float64(this.scale_pGDPhysicsWorld)))), Float32((jDivide(y, Float64(this.scale_pGDPhysicsWorld)))))
end


function center(this::GDPhysicsWorld, anyType::jOverloadType(:GDObject))
        return AllBinary.point(this, jAdd(AllBinary.X(anyType), jMul(anyType.width, 0.5)), jAdd(AllBinary.Y(anyType), jMul(anyType.height, 0.5)))
end


function attach(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), name)
        if AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer)
            return AllBinary.get(this.bodies_pGDPhysicsWorld, layer)
        end
        local config = AllBinary.get(this.templates_pGDPhysicsWorld, name)
        if config === nothing
            throw(jNewException("IllegalStateException", jstr("Missing Physics2 definition ") * jstr(name)))
        end
        local anyType = layer.gdObject
        AllBinary.set(config.body.position, AllBinary.center(this, anyType))
        let jO = config.body; jO.angle = Float32(jMath_toRadians(AllBinary.Angle(anyType))); end
        local body = AllBinary.createBody(this.world_pGDPhysicsWorld, config.body)
        if config.circle
            local circle = AllBinary.newCircleShape()
            AllBinary.set(circle.m_p, AllBinary.point(this, config.offsetX, config.offsetY))
            local radius::Float64 = (config.width > (0 % Int32) ? config.width : jMul((jAdd(anyType.width, anyType.height)), 0.25))
            circle.m_radius = Float32((jDivide(Base.max(0.1, radius), this.scale_pGDPhysicsWorld)))
            config.fixture.shape = circle
        else
            local rectangle = AllBinary.newPolygonShape()
            local w::Float64 = (config.width > (0 % Int32) ? jConditionalAs(config.width, jConditionalType(jFieldType(config, :width), jFieldType(anyType, :width))) : jConditionalAs(anyType.width, jConditionalType(jFieldType(config, :width), jFieldType(anyType, :width))))
            local h::Float64 = (config.height > (0 % Int32) ? jConditionalAs(config.height, jConditionalType(jFieldType(config, :height), jFieldType(anyType, :height))) : jConditionalAs(anyType.height, jConditionalType(jFieldType(config, :height), jFieldType(anyType, :height))))
            AllBinary.setAsOrientedBox(rectangle, Float32((jDivide(jMul(Base.max(0.1, w), 0.5), this.scale_pGDPhysicsWorld))), Float32((jDivide(jMul(Base.max(0.1, h), 0.5), this.scale_pGDPhysicsWorld))), AllBinary.point(this, config.offsetX, config.offsetY), (0 % Int32))
            config.fixture.shape = rectangle
        end
        AllBinary.createFixture(body, config.fixture)
        local entry = AllBinary.newEntry(body, config, anyType)
        entry.seen = this.frame_pGDPhysicsWorld
        AllBinary.put(this.bodies_pGDPhysicsWorld, layer, entry)
        return entry
end


function connect(this::GDPhysicsWorld, type_, first::jOverloadType(:GDGameLayer), second::jOverloadType(:GDGameLayer), data::jOverloadType(:GDInstruction))
        if first === second
            return (0 % Int32)
        end
        local a = AllBinary.body(this, first)
        local b = AllBinary.body(this, second)
        if (type_ == "Physics2::AddMotorJoint")
            local link = AllBinary.newFrictionJointDef()
            link.bodyA = a
            link.bodyB = b
            link.collideConnected = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (9 % Int32)))
            local drive = AllBinary.newDrive(data, this.scale_pGDPhysicsWorld)
            local handle = AllBinary.createJoint(this.world_pGDPhysicsWorld, link)
            AllBinary.put(this.drives_pGDPhysicsWorld, handle, drive)
            return AllBinary.add(this, handle)
        end
        return AllBinary.add(this, AllBinary.createJoint(this.world_pGDPhysicsWorld, AllBinary.create(GDPhysicsJoints, type_, a, b, data, this.scale_pGDPhysicsWorld)))
end


function gear(this::GDPhysicsWorld, data::jOverloadType(:GDInstruction))
        local first = AllBinary.get(this.joints_pGDPhysicsWorld, jNarrow(Int32, AllBinary.n(data, (2 % Int32))))
        local second = AllBinary.get(this.joints_pGDPhysicsWorld, jNarrow(Int32, AllBinary.n(data, (3 % Int32))))
        if first === second || !(Base.isa(first, RevoluteJoint) || Base.isa(first, PrismaticJoint)) || !(Base.isa(second, RevoluteJoint) || Base.isa(second, PrismaticJoint))
            return (0 % Int32)
        end
        local gear = AllBinary.newGearJointDef()
        gear.joint1 = first
        gear.joint2 = second
        gear.bodyA = AllBinary.getBodyB(first)
        gear.bodyB = AllBinary.getBodyB(second)
        gear.ratio = (AllBinary.length(AllBinary.p(data, (4 % Int32))) == (0 % Int32) ? 1.0f0 : Float32(AllBinary.n(data, (4 % Int32))))
        gear.collideConnected = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (5 % Int32)))
        return AllBinary.add(this, AllBinary.createJoint(this.world_pGDPhysicsWorld, gear))
end


function sleeping(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        return AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer) && !AllBinary.isAwake(AllBinary.body(this, layer))
end


function firstJointBody(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), id)
        id = jAs(Int32, id)
        return AllBinary.containsKey(this.joints_pGDPhysicsWorld, id) && AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer) && AllBinary.getBodyA(AllBinary.get(this.joints_pGDPhysicsWorld, id)) == AllBinary.body(this, layer)
end


function changeGravityY(this::GDPhysicsWorld, data::jOverloadType(:GDInstruction))
        AllBinary.gravity(this, AllBinary.getGravity(this.world_pGDPhysicsWorld).x, AllBinary.speedValue(data, AllBinary.getGravity(this.world_pGDPhysicsWorld).y, (2 % Int32)))
        nothing
end


function jointValue(this::GDPhysicsWorld, property, id)
        id = jAs(Int32, id)
        local joint = AllBinary.get(this.joints_pGDPhysicsWorld, id)
        if AllBinary.containsKey(this.drives_pGDPhysicsWorld, joint)
            local drive = AllBinary.get(this.drives_pGDPhysicsWorld, joint)
            if ("MotorJointOffsetX" == property)
                return jAs(Float64, jMul(drive.offset.x, this.scale_pGDPhysicsWorld))
            end
            if ("MotorJointOffsetY" == property)
                return jAs(Float64, jMul(drive.offset.y, this.scale_pGDPhysicsWorld))
            end
            if ("MotorJointAngularOffset" == property)
                return jMath_toDegrees(drive.angle)
            end
            if ("MotorJointMaxForce" == property)
                return jAs(Float64, drive.force)
            end
            if ("MotorJointMaxTorque" == property)
                return jAs(Float64, drive.torque)
            end
            if ("MotorJointCorrectionFactor" == property)
                return jAs(Float64, drive.correction)
            end
            return 0.0
        end
        return jAs(Float64, AllBinary.read(GDPhysicsJointSettings, this.joints_pGDPhysicsWorld, joint, property, this.scale_pGDPhysicsWorld, this.inverseStep_pGDPhysicsWorld))
end


function adjustJoint(this::GDPhysicsWorld, type_, data::jOverloadType(:GDInstruction))
        local id::Int32 = jNarrow(Int32, AllBinary.n(data, (2 % Int32)))
        if !AllBinary.containsKey(this.joints_pGDPhysicsWorld, id)
            return
        end
        local joint = AllBinary.get(this.joints_pGDPhysicsWorld, id)
        local property = jSubstring(type_, jLength("Physics2::"))
        AllBinary.setAwake(AllBinary.getBodyA(joint), true)
        AllBinary.setAwake(AllBinary.getBodyB(joint), true)
        if jStartsWith(property, "Enable")
            local enabled::Bool = AllBinary.enabled(GDPhysicsJoints, AllBinary.p(data, (3 % Int32)))
            if Base.isa(joint, RevoluteJoint)
                if (property == "EnableRevoluteJointLimits")
                    AllBinary.enableLimit(((joint)), enabled)
                elseif (property == "EnableRevoluteJointMotor")
                    AllBinary.enableMotor(((joint)), enabled)
                end
            elseif Base.isa(joint, PrismaticJoint)
                if (property == "EnablePrismaticJointLimits")
                    AllBinary.enableLimit(((joint)), enabled)
                elseif (property == "EnablePrismaticJointMotor")
                    AllBinary.enableMotor(((joint)), enabled)
                end
            elseif Base.isa(joint, WheelJoint) && (property == "EnableWheelJointMotor")
                AllBinary.enableMotor(((joint)), enabled)
            end
        elseif (property == "RevoluteJointLimits") && Base.isa(joint, RevoluteJoint)
            lower = Float32(jMath_toRadians(AllBinary.n(data, (3 % Int32))))
            upper = Float32(jMath_toRadians(AllBinary.n(data, (4 % Int32))))
            if lower <= upper
                AllBinary.setLimits(((joint)), lower, upper)
            end
        elseif (property == "PrismaticJointLimits") && Base.isa(joint, PrismaticJoint)
            local lower::Float32 = jDivide(Float32(AllBinary.n(data, (3 % Int32))), this.scale_pGDPhysicsWorld)
            local upper::Float32 = jDivide(Float32(AllBinary.n(data, (4 % Int32))), this.scale_pGDPhysicsWorld)
            if lower <= upper
                AllBinary.setLimits(((joint)), lower, upper)
            end
        elseif AllBinary.containsKey(this.drives_pGDPhysicsWorld, joint)
            local drive = AllBinary.get(this.drives_pGDPhysicsWorld, joint)
            if (property == "MotorJointOffset")
                AllBinary.setXY(drive.offset, jDivide(Float32(AllBinary.n(data, (3 % Int32))), this.scale_pGDPhysicsWorld), jDivide(Float32(AllBinary.n(data, (4 % Int32))), this.scale_pGDPhysicsWorld))
            else
                local value::Float32 = Float32(AllBinary.speedValue(data, AllBinary.jointValue(this, property, id), (3 % Int32)))
                if (property == "MotorJointMaxForce") && value >= 0.0f0
                    drive.force = value
                elseif (property == "MotorJointMaxTorque") && value >= 0.0f0
                    drive.torque = value
                elseif (property == "MotorJointCorrectionFactor") && value >= 0.0f0 && value <= 1.0f0
                    drive.correction = value
                elseif (property == "MotorJointAngularOffset")
                    drive.angle = Float32(jMath_toRadians(value))
                end
            end
        else
            AllBinary.update(GDPhysicsJointSettings, joint, property, AllBinary.speedValue(data, AllBinary.jointValue(this, property, id), (3 % Int32)), this.scale_pGDPhysicsWorld)
        end
        nothing
end


function add(this::GDPhysicsWorld, joint::jOverloadType(:Joint))
        local id::Int32 = (this.sequence_pGDPhysicsWorld += Int32(1))
        AllBinary.put(this.joints_pGDPhysicsWorld, id, joint)
        AllBinary.setAwake(AllBinary.getBodyB(joint), true)
        return id
end


function mouse(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), x, y, force, frequency, damping)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        force = jAs(Float64, force)
        frequency = jAs(Float64, frequency)
        damping = jAs(Float64, damping)
        local joint = AllBinary.newMouseJointDef()
        joint.bodyA = this.fixed_pGDPhysicsWorld
        joint.bodyB = AllBinary.attach(this, layer, layer.gdObject.name).body
        AllBinary.set(joint.target, AllBinary.point(this, x, y))
        joint.maxForce = Float32(Base.max((0 % Int32), force))
        joint.frequencyHz = (frequency > 0.0 ? Float32(frequency) : 1.0f0)
        joint.dampingRatio = Float32(Base.max((0 % Int32), damping))
        return AllBinary.add(this, AllBinary.createJoint(this.world_pGDPhysicsWorld, joint))
end


function target(this::GDPhysicsWorld, id, x, y)
        id = jAs(Int32, id)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        if Base.isa(AllBinary.get(this.joints_pGDPhysicsWorld, id), MouseJoint)
            AllBinary.setTarget(((AllBinary.get(this.joints_pGDPhysicsWorld, id))), AllBinary.point(this, x, y))
        end
        nothing
end


function remove(this::GDPhysicsWorld, id)
        id = jAs(Int32, id)
        if AllBinary.containsKey(this.joints_pGDPhysicsWorld, id)
            local joint = AllBinary.remove(this.joints_pGDPhysicsWorld, id)
            AllBinary.remove(this.drives_pGDPhysicsWorld, joint)
            AllBinary.destroyJoint(this.world_pGDPhysicsWorld, joint)
        end
        nothing
end


function pivot(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), x, y, limit, reference, lower, upper, motor, speed, torque)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        reference = jAs(Float64, reference)
        lower = jAs(Float64, lower)
        upper = jAs(Float64, upper)
        speed = jAs(Float64, speed)
        torque = jAs(Float64, torque)
        local joint = AllBinary.newRevoluteJointDef()
        AllBinary.initialize(joint, this.fixed_pGDPhysicsWorld, AllBinary.attach(this, layer, layer.gdObject.name).body, AllBinary.point(this, x, y))
        joint.referenceAngle = Float32(jMath_toRadians(reference))
        joint.enableLimit = limit
        joint.lowerAngle = Float32(jMath_toRadians(lower))
        joint.upperAngle = Float32(jMath_toRadians(upper))
        joint.enableMotor = motor
        joint.motorSpeed = Float32(jMath_toRadians(speed))
        joint.maxMotorTorque = Float32(torque)
        return AllBinary.add(this, AllBinary.createJoint(this.world_pGDPhysicsWorld, joint))
end


function reactionForce(this::GDPhysicsWorld, id)
        id = jAs(Int32, id)
        if !AllBinary.containsKey(this.joints_pGDPhysicsWorld, id)
            return 0.0
        end
        local force = AllBinary.newVec2()
        AllBinary.getReactionForce(AllBinary.get(this.joints_pGDPhysicsWorld, id), (60 % Int32), force)
        return Float64(AllBinary.length(force))
end


function body(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        return AllBinary.attach(this, layer, layer.gdObject.name).body
end


function stationary(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        return AllBinary.getType(AllBinary.body(this, layer)) == staticGet_STATIC(BodyType)
end


function stationaryMode(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        AllBinary.setType(AllBinary.body(this, layer), staticGet_STATIC(BodyType))
        nothing
end


function fixedRotation(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), fixed)
        local body = AllBinary.body(this, layer)
        if AllBinary.isFixedRotation(body) != fixed
            if fixed
                AllBinary.setAngularVelocity(body, (0 % Int32))
            end
            AllBinary.setFixedRotation(body, fixed)
            AllBinary.setAwake(body, true)
        end
        nothing
end


function resizeCircle(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), diameter)
        diameter = jAs(Int32, diameter)
        local entry = AllBinary.get(this.bodies_pGDPhysicsWorld, layer)
        if entry === nothing || !entry.config.circle
            return
        end
        local circle = AllBinary.newCircleShape()
        AllBinary.set(circle.m_p, AllBinary.point(this, entry.config.offsetX, entry.config.offsetY))
        circle.m_radius = Float32((jDivide(Base.max(0.1, Float64(diameter) * 0.5), this.scale_pGDPhysicsWorld)))
        entry.config.fixture.shape = circle
        AllBinary.destroyFixture(entry.body, AllBinary.getFixtureList(entry.body))
        AllBinary.createFixture(entry.body, entry.config.fixture)
        AllBinary.setTransform(entry.body, AllBinary.center(this, layer.gdObject), AllBinary.getAngle(entry.body))
        nothing
end


function velocity(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), velocityX)
        local v = AllBinary.getLinearVelocity(AllBinary.body(this, layer))
        return jAs(Float64, jMul(((velocityX ? jConditionalAs(v.x, jConditionalType(jFieldType(v, :x), jFieldType(v, :y))) : jConditionalAs(v.y, jConditionalType(jFieldType(v, :x), jFieldType(v, :y))))), this.scale_pGDPhysicsWorld))
end


function velocity(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        local body = AllBinary.body(this, layer)
        AllBinary.setLinearVelocity(body, AllBinary.point(this, x, y))
        AllBinary.setAwake(body, true)
        nothing
end


function damping(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        return jAs(Float64, AllBinary.getLinearDamping(AllBinary.body(this, layer)))
end


function damping(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), value)
        value = jAs(Float64, value)
        AllBinary.setLinearDamping(AllBinary.body(this, layer), Float32(Base.max((0 % Int32), value)))
        nothing
end


function torque(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), value)
        value = jAs(Float64, value)
        AllBinary.applyTorque(AllBinary.body(this, layer), Float32(value))
        nothing
end


function dragging(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        return AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer) && AllBinary.get(this.bodies_pGDPhysicsWorld, layer).dragId > (0 % Int32)
end


function release(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        if AllBinary.dragging(this, layer)
            local entry = AllBinary.get(this.bodies_pGDPhysicsWorld, layer)
            AllBinary.remove(this, entry.dragId)
            entry.dragId = (0 % Int32)
        end
        nothing
end


function dragButton(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), name)
        if AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer)
            let jO = AllBinary.get(this.bodies_pGDPhysicsWorld, layer).config; jO.button = name; end
        end
        nothing
end


function dragSetting(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), property, value)
        value = jAs(Float64, value)
        if !AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer)
            return
        end
        local config = AllBinary.get(this.bodies_pGDPhysicsWorld, layer).config
        if ("SetMaxForce" == property)
            config.force = value
        end
        if ("SetFrequency" == property)
            config.frequency = value
        end
        if ("SetDamping" == property)
            config.damping = value
        end
        nothing
end


function mass(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer) && !AllBinary.containsKey(this.templates_pGDPhysicsWorld, layer.gdObject.name)
            return 0.0
        end
        local body = AllBinary.body(this, layer)
        AllBinary.setAwake(body, true)
        return jAs(Float64, AllBinary.getMass(body))
end


function massCenter(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), horizontal)
        if !AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer) && !AllBinary.containsKey(this.templates_pGDPhysicsWorld, layer.gdObject.name)
            return jAs(Float64, (horizontal ? AllBinary.CenterX(layer.gdObject) : AllBinary.CenterY(layer.gdObject)))
        end
        local center = AllBinary.getWorldCenter(AllBinary.body(this, layer))
        return jAs(Float64, jMul(((horizontal ? jConditionalAs(center.x, jConditionalType(jFieldType(center, :x), jFieldType(center, :y))) : jConditionalAs(center.y, jConditionalType(jFieldType(center, :x), jFieldType(center, :y))))), this.scale_pGDPhysicsWorld))
end


function impulseToward(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), magnitude, x, y, px, py)
        magnitude = jAs(Float64, magnitude)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        px = jAs(Float64, px)
        py = jAs(Float64, py)
        local position = AllBinary.getPosition(AllBinary.body(this, layer))
        local angle::Float64 = jMath_atan2(jSub(jDivide(y, Float64(this.scale_pGDPhysicsWorld)), position.y), jSub(jDivide(x, Float64(this.scale_pGDPhysicsWorld)), position.x))
        AllBinary.impulseAt(this, layer, magnitude * jMath_cos(angle), magnitude * jMath_sin(angle), px, py)
        nothing
end


function impulseAt(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), x, y, px, py)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        px = jAs(Float64, px)
        py = jAs(Float64, py)
        AllBinary.applyLinearImpulse(AllBinary.body(this, layer), AllBinary.of(Vec2, Float32(x), Float32(y)), AllBinary.point(this, px, py))
        nothing
end


function forceAt(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), x, y, px, py)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        px = jAs(Float64, px)
        py = jAs(Float64, py)
        AllBinary.applyForce(AllBinary.body(this, layer), AllBinary.of(Vec2, Float32(x), Float32(y)), AllBinary.point(this, px, py))
        nothing
end


function dynamic(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer))
        AllBinary.setType(AllBinary.attach(this, layer, layer.gdObject.name).body, staticGet_DYNAMIC(BodyType))
        nothing
end


function force(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), strength, x, y, px, py)
        strength = jAs(Float64, strength)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        px = jAs(Float64, px)
        py = jAs(Float64, py)
        local body = AllBinary.attach(this, layer, layer.gdObject.name).body
        local direction = AllBinary.sub(AllBinary.point(this, x, y), AllBinary.getPosition(body))
        if AllBinary.normalize(direction) > (0 % Int32)
            AllBinary.applyForce(body, AllBinary.mulLocal(direction, Float32(strength)), AllBinary.point(this, px, py))
        end
        nothing
end


function touching(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), others::jOverloadType(:ArrayList), started::Bool)
        for other in jIterable(others)
            if AllBinary.touching(this, layer, other, started)
                return true
            end
        end
        return false
end


function touching(this::GDPhysicsWorld, layer::jOverloadType(:GDGameLayer), other::jOverloadType(:GDGameLayer), started::Bool)
        if !AllBinary.containsKey(this.bodies_pGDPhysicsWorld, layer)
            return false
        end
        local entry = AllBinary.get(this.bodies_pGDPhysicsWorld, layer)
        if !entry.trackingContacts
            entry.trackingContacts = true
            AllBinary.sample(entry.contacts, entry.body)
        end
        return AllBinary.containsKey(this.bodies_pGDPhysicsWorld, other) && AllBinary.touching(entry.contacts, AllBinary.get(this.bodies_pGDPhysicsWorld, other).body, started)
end


function step(this::GDPhysicsWorld, state::jOverloadType(:GDInstructionState), elapsed)
        elapsed = jAs(Int64, elapsed)
        AllBinary.clear(this.contactQueries_pGDPhysicsWorld)
        local it = AllBinary.iterator(AllBinary.keySet(this.bodies_pGDPhysicsWorld))
        while AllBinary.hasNext(it)
            local layer = AllBinary.next(it)
            local entry = AllBinary.get(this.bodies_pGDPhysicsWorld, layer)
            if entry.seen == this.frame_pGDPhysicsWorld && !AllBinary.isDestroyed(layer)
                local anyType = layer.gdObject
                local moved::Bool = (entry.x != AllBinary.X(anyType) || entry.y != AllBinary.Y(anyType)) && AllBinary.speed(state.eventForces, layer) > (0 % Int32)
                if moved || entry.angle != AllBinary.Angle(anyType)
                    local position = (moved ? AllBinary.center(this, anyType) : AllBinary.getPosition(entry.body))
                    AllBinary.setTransform(entry.body, position, Float32(jMath_toRadians(AllBinary.Angle(anyType))))
                    AllBinary.setAwake(entry.body, true)
                end
            end
            if entry.seen != this.frame_pGDPhysicsWorld || AllBinary.isDestroyed(layer)
                local joints = AllBinary.iterator(AllBinary.values(this.joints_pGDPhysicsWorld))
                while AllBinary.hasNext(joints)
                    local joint = AllBinary.next(joints)
                    if AllBinary.getBodyB(joint) == entry.body || AllBinary.getBodyA(joint) == entry.body
                        AllBinary.remove(this.drives_pGDPhysicsWorld, joint)
                        AllBinary.remove(joints)
                    end
                end
                AllBinary.destroyBody(this.world_pGDPhysicsWorld, entry.body)
                AllBinary.remove(it)
                continue
            end
            local config = entry.config
            if AllBinary.length(config.activationName) > (0 % Int32)
                local active::Bool = AllBinary.enabled(state, layer, config.activationName)
                if AllBinary.isActive(entry.body) != active
                    if active
                        AllBinary.setTransform(entry.body, AllBinary.center(this, layer.gdObject), Float32(jMath_toRadians(AllBinary.Angle(layer.gdObject))))
                        AllBinary.setAwake(entry.body, true)
                    end
                    AllBinary.setActive(entry.body, active)
                end
                if !active
                    if entry.dragId > (0 % Int32)
                        AllBinary.remove(this, entry.dragId)
                        entry.dragId = (0 % Int32)
                    end
                    AllBinary.begin_(entry.contacts, entry.body)
                    continue
                end
            end
            if entry.trackingContacts
                AllBinary.add(this.contactQueries_pGDPhysicsWorld, entry)
            end
            if !config.draggable
                continue
            end
            if entry.dragId == (0 % Int32) && state.touchStarted && AllBinary.pointerDown(state, config.button)
                entry.dragPointer = AllBinary.physicsPress(state, layer)
                if entry.dragPointer != staticGet_NO_PHYSICS_POINTER(GDInstructionState)
                    entry.dragId = AllBinary.mouse(this, layer, AllBinary.physicsPointer(state, layer, entry.dragPointer, true, true), AllBinary.physicsPointer(state, layer, entry.dragPointer, true, false), config.force, config.frequency, config.damping)
                end
            end
            if entry.dragId > (0 % Int32)
                if AllBinary.pointerDown(state, config.button) && AllBinary.physicsHeld(state, entry.dragPointer)
                    AllBinary.target(this, entry.dragId, AllBinary.physicsPointer(state, layer, entry.dragPointer, false, true), AllBinary.physicsPointer(state, layer, entry.dragPointer, false, false))
                else
                    AllBinary.remove(this, entry.dragId)
                    entry.dragId = (0 % Int32)
                end
            end
        end
        if elapsed <= Int64(0)
            return
        end
        if this.rate_pGDPhysicsWorld == 0.0
            AllBinary.clearForces(this.world_pGDPhysicsWorld)
            return
        end
        local seconds::Float32 = Float32((jDivide(jMul(Base.min((100 % Int32), elapsed), this.rate_pGDPhysicsWorld), (1000 % Int32))))
        for entry in jIterable(this.contactQueries_pGDPhysicsWorld)
            AllBinary.begin_(entry.contacts, entry.body)
        end
        local steps::Int32 = Base.min((60 % Int32), Base.max((1 % Int32), (jToInt32(jMath_ceil(seconds * 60.0f0)) % Int32)))
        let
            local frameIndex::Int32 = (0 % Int32)
            while frameIndex < steps
            if !AllBinary.isEmpty(this.drives_pGDPhysicsWorld)
                for joint in jIterable(AllBinary.keySet(this.drives_pGDPhysicsWorld))
                    AllBinary.step(AllBinary.get(this.drives_pGDPhysicsWorld, joint), joint, jDivide(seconds, Float32(steps)))
                end
            end
            if seconds > 0.0f0
                this.inverseStep_pGDPhysicsWorld = jDivide(Float32(steps), seconds)
            end
            AllBinary.step(this.pool_pGDPhysicsWorld, this.world_pGDPhysicsWorld, jDivide(seconds, Float32(steps)), (8 % Int32), (4 % Int32))
            for entry in jIterable(this.contactQueries_pGDPhysicsWorld)
                AllBinary.sample(entry.contacts, entry.body)
            end
                frameIndex += Int32(1)
            end
        end
        AllBinary.clearForces(this.world_pGDPhysicsWorld)
        for layer in jIterable(AllBinary.keySet(this.bodies_pGDPhysicsWorld))
            entry = AllBinary.get(this.bodies_pGDPhysicsWorld, layer)
            if !AllBinary.isActive(entry.body) || AllBinary.getType(entry.body) == staticGet_STATIC(BodyType)
                continue
            end
            anyType = layer.gdObject
            position = AllBinary.getPosition(entry.body)
            entry.x = jMath_round(jSub(jMul(position.x, this.scale_pGDPhysicsWorld), jMul(anyType.width, 0.5f0)))
            entry.y = jMath_round(jSub(jMul(position.y, this.scale_pGDPhysicsWorld), jMul(anyType.height, 0.5f0)))
            entry.angle = jNarrow(Int16, jMath_round(jMath_toDegrees(AllBinary.getAngle(entry.body)) % 360.0))
            AllBinary.setPosition(layer, entry.x, entry.y, AllBinary.getZP(layer))
            if entry.angle != AllBinary.Angle(anyType)
                AllBinary.setAngle(anyType, entry.angle, layer)
            end
            AllBinary.updateGDObject(layer, elapsed)
            entry.angle = AllBinary.Angle(anyType)
        end
        for camera in jIterable(AllBinary.keySet(this.cameraTargets_pGDPhysicsWorld))
            local target = AllBinary.get(this.cameraTargets_pGDPhysicsWorld, camera)
            if AllBinary.containsKey(this.bodies_pGDPhysicsWorld, target) && !AllBinary.isDestroyed(target)
                local focus = target.gdObject
                local util = AllBinary.getInstance(GDUtil)
                AllBinary.centerWorldView(state, camera, jSub(jAdd(AllBinary.X(focus), jDivide(focus.width, (2 % Int32))), jDivide(AllBinary.SceneWindowWidth(util), (2 % Int32))), jSub(jAdd(AllBinary.Y(focus), jDivide(focus.height, (2 % Int32))), jDivide(AllBinary.SceneWindowHeight(util), (2 % Int32))))
            end
        end
        AllBinary.clear(this.cameraTargets_pGDPhysicsWorld)
        nothing
end

mutable struct Config <: JObject
    activationName::Any
    body::Any
    fixture::Any
    anchors::Any
    circle::Bool
    width::Float64
    height::Float64
    offsetX::Float64
    offsetY::Float64
    draggable::Bool
    button::Any
    force::Float64
    frequency::Float64
    damping::Float64
    Config() = new(nothing, nothing, nothing, nothing, false, 0.0, 0.0, 0.0, 0.0, false, nothing, 0.0, 0.0, 0.0)
end


function initFieldsConfig(this::Config)
        this.activationName = ""
        this.body = AllBinary.newBodyDef()
        this.fixture = AllBinary.newFixtureDef()
        this.anchors = AllBinary.newHashMap()
        
        
        
        
        
        
        this.button = "Left"
        
        
        
    nothing
end

function initConfig(this::Config)
    initFieldsConfig(this)
end

function newConfig()
    this = Config()
    initConfig(this)
    this
end

mutable struct Entry <: JObject
    body::Any
    config::Any
    x::Int32
    y::Int32
    angle::Int16
    seen::Int32
    dragId::Int32
    dragPointer::Int32
    trackingContacts::Bool
    contacts::Any
    Entry() = new(nothing, nothing, Int32(0), Int32(0), Int16(0), Int32(0), Int32(0), Int32(0), false, nothing)
end


function initFieldsEntry(this::Entry)
        
        
        
        
        
        
        
        this.dragPointer = staticGet_NO_PHYSICS_POINTER(GDInstructionState)
        
        this.contacts = AllBinary.newGDPhysicsContacts()
    nothing
end
    

function initEntry(this::Entry, body::jOverloadType(:Body), config::jOverloadType(:Config), anyType::jOverloadType(:GDObject))
        initFieldsEntry(this)
            this.body = body
            this.config = config
            this.x = AllBinary.X(anyType)
            this.y = AllBinary.Y(anyType)
            this.angle = AllBinary.Angle(anyType)
        nothing
end

function newEntry(body::jOverloadType(:Body), config::jOverloadType(:Config), anyType::jOverloadType(:GDObject))
    initializeJavaClass(Entry)
    this = Entry()
    initEntry(this, body, config, anyType)
    this
end

# collision filtering, while a bounded impulse follows the requested relative pose.
mutable struct Drive <: JObject
    offset::Any
    angle::Float32
    force::Float32
    torque::Float32
    correction::Float32
    Drive() = new(nothing, 0.0f0, 0.0f0, 0.0f0, 0.0f0)
end


function initFieldsDrive(this::Drive)
        
        
        
        
        
    nothing
end
    

function initDrive(this::Drive, data::jOverloadType(:GDInstruction), scale)
        scale = jAs(Float32, scale)
        initFieldsDrive(this)
            this.offset = AllBinary.of(Vec2, jDivide(Float32(AllBinary.n(data, (3 % Int32))), scale), jDivide(Float32(AllBinary.n(data, (4 % Int32))), scale))
            this.angle = Float32(jMath_toRadians(AllBinary.n(data, (5 % Int32))))
            this.force = Float32(Base.max((0 % Int32), AllBinary.n(data, (6 % Int32))))
            this.torque = Float32(Base.max((0 % Int32), AllBinary.n(data, (7 % Int32))))
            this.correction = (AllBinary.length(AllBinary.p(data, (8 % Int32))) == (0 % Int32) ? 0.3f0 : Float32(Base.max((0 % Int32), Base.min((1 % Int32), AllBinary.n(data, (8 % Int32))))))
        nothing
end

function newDrive(data::jOverloadType(:GDInstruction), scale)
    initializeJavaClass(Drive)
    this = Drive()
    initDrive(this, data, scale)
    this
end
    

function step(this::Drive, joint::jOverloadType(:Joint), dt)
        dt = jAs(Float32, dt)
            local a = AllBinary.getBodyA(joint)
            local b = AllBinary.getBodyB(joint)
            local target = AllBinary.getWorldPoint(a, this.offset)
            local error = AllBinary.sub(target, AllBinary.getPosition(b))
            local desired = AllBinary.subLocal(AllBinary.addLocal(AllBinary.mulLocal(error, jDivide(this.correction, dt)), AllBinary.getLinearVelocityFromWorldPoint(a, target)), AllBinary.getLinearVelocity(b))
            local speed::Float32 = AllBinary.normalize(desired)
            local arm::Float32 = AllBinary.cross(Vec2, AllBinary.sub(target, AllBinary.getWorldCenter(a)), desired)
            local inverse::Float32 = jAdd(jAdd(a.m_invMass, b.m_invMass), jMul(arm * arm, a.m_invI))
            if inverse > 0.0f0 && speed > 0.0f0
                local impulse = AllBinary.mulLocal(desired, Base.min(this.force * dt, jDivide(speed, inverse)))
                AllBinary.applyLinearImpulse(b, impulse, AllBinary.getWorldCenter(b))
                AllBinary.applyLinearImpulse(a, AllBinary.negate(impulse), target)
            end
            local angularInverse::Float32 = jAdd(a.m_invI, b.m_invI)
            if angularInverse > 0.0f0
                local delta::Float32 = jSub(jAdd(AllBinary.getAngle(a), this.angle), AllBinary.getAngle(b))
                local required::Float32 = jDivide((jSub(jAdd(jDivide(delta * this.correction, dt), AllBinary.getAngularVelocity(a)), AllBinary.getAngularVelocity(b))), angularInverse)
                impulse = jAs(Float32, Base.max(-this.torque * dt, Base.min(this.torque * dt, required)))
                AllBinary.applyAngularImpulse(b, impulse)
                AllBinary.applyAngularImpulse(a, -impulse)
            end
        nothing
end

