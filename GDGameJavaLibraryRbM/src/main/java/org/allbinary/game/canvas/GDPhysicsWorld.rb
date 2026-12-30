# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# One Box2D world per active scene. Only layouts with Physics2 request this class. 
class GDPhysicsWorld
    attr_accessor :pool, :world, :fixed, :bodies, :contactQueries, :joints, :cameraTargets, :templates, :sequence, :scale, :rate, :frame, :drives, :inverseStep
    class Config
        attr_accessor :activationName, :body, :fixture, :anchors, :circle, :width, :height, :offsetX, :offsetY, :draggable, :button, :force, :frequency, :damping

        def jfields_org_allbinary_game_canvas_GDPhysicsWorld_Config
            @activationName = ""
            @body = ::Org::Jbox2d::Dynamics::BodyDef.new()
            @fixture = ::Org::Jbox2d::Dynamics::FixtureDef.new()
            @anchors = ::Java::Util::HashMap.new()
            @circle = false unless instance_variable_defined?(:@circle)
            @width = 0.0 unless instance_variable_defined?(:@width)
            @height = 0.0 unless instance_variable_defined?(:@height)
            @offsetX = 0.0 unless instance_variable_defined?(:@offsetX)
            @offsetY = 0.0 unless instance_variable_defined?(:@offsetY)
            @draggable = false unless instance_variable_defined?(:@draggable)
            @button = "Left"
            @force = 0.0 unless instance_variable_defined?(:@force)
            @frequency = 0.0 unless instance_variable_defined?(:@frequency)
            @damping = 0.0 unless instance_variable_defined?(:@damping)
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDPhysicsWorld_Config
        end
    end
    class Entry
        attr_accessor :body, :config, :x, :y, :angle, :seen, :dragId, :dragPointer, :trackingContacts, :contacts

        def jfields_org_allbinary_game_canvas_GDPhysicsWorld_Entry
            @body = nil unless instance_variable_defined?(:@body)
            @config = nil unless instance_variable_defined?(:@config)
            @x = 0 unless instance_variable_defined?(:@x)
            @y = 0 unless instance_variable_defined?(:@y)
            @angle = 0 unless instance_variable_defined?(:@angle)
            @seen = 0 unless instance_variable_defined?(:@seen)
            @dragId = 0 unless instance_variable_defined?(:@dragId)
            @dragPointer = GDInstructionState::NO_PHYSICS_POINTER
            @trackingContacts = false unless instance_variable_defined?(:@trackingContacts)
            @contacts = GDPhysicsContacts.new()
        end
        

        def initialize(body, config, anyType)
            jfields_org_allbinary_game_canvas_GDPhysicsWorld_Entry
            @body = body
            @config = config
            @x = anyType.X()
            @y = anyType.Y()
            @angle = anyType.Angle()
        end
    end
    # collision filtering, while a bounded impulse follows the requested relative pose.
    class Drive
        attr_accessor :offset, :angle, :force, :torque, :correction

        def jfields_org_allbinary_game_canvas_GDPhysicsWorld_Drive
            @offset = nil unless instance_variable_defined?(:@offset)
            @angle = 0.0 unless instance_variable_defined?(:@angle)
            @force = 0.0 unless instance_variable_defined?(:@force)
            @torque = 0.0 unless instance_variable_defined?(:@torque)
            @correction = 0.0 unless instance_variable_defined?(:@correction)
        end
        

        def initialize(data, scale)
            scale = scale.to_f
            jfields_org_allbinary_game_canvas_GDPhysicsWorld_Drive
            @offset = ::Org::Jbox2d::Common::Vec2.of((data.n(3)).to_f / scale, (data.n(4)).to_f / scale)
            @angle = ((data.n(5)) * Math::PI / 180)
            @force = ((0).java_max(data.n(6))).to_f
            @torque = ((0).java_max(data.n(7))).to_f
            @correction = (data.p(8).length() == 0 ? 0.3 : ((0).java_max((1).java_min(data.n(8)))).to_f)
        end
        

        def step(joint, dt)
            dt = dt.to_f
            a = joint.getBodyA()
            b = joint.getBodyB()
            target = a.getWorldPoint(@offset)
            error = target.sub(b.getPosition())
            desired = error.mulLocal(@correction / dt).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity())
            speed = desired.normalize()
            arm = ::Org::Jbox2d::Common::Vec2.cross(target.sub(a.getWorldCenter()), desired)
            inverse = a.m_invMass + b.m_invMass + arm * arm * a.m_invI
            if inverse > 0.0 && speed > 0.0
                impulse = desired.mulLocal((@force * dt).java_min(speed / inverse))
                b.applyLinearImpulse(impulse, b.getWorldCenter())
                a.applyLinearImpulse(impulse.negate(), target)
            end
            angularInverse = a.m_invI + b.m_invI
            if angularInverse > 0.0
                delta = a.getAngle() + @angle - b.getAngle()
                required = (delta * @correction / dt + a.getAngularVelocity() - b.getAngularVelocity()) / angularInverse
                impulse = (-@torque * dt).java_max((@torque * dt).java_min(required))
                b.applyAngularImpulse(impulse)
                a.applyAngularImpulse(-impulse)
            end
        end
    end

    def jfields_org_allbinary_game_canvas_GDPhysicsWorld
        @pool = GDPhysicsPool.new()
        @world = ::Org::Jbox2d::Dynamics::World.withPool(::Org::Jbox2d::Common::Vec2.of(0, 9.8), @pool)
        @fixed = @world.createBody(::Org::Jbox2d::Dynamics::BodyDef.new())
        @bodies = ::Java::Util::IdentityHashMap.new()
        @contactQueries = ::Java::Util::ArrayList.new()
        @joints = ::Java::Util::HashMap.new()
        @cameraTargets = ::Java::Util::HashMap.new()
        @templates = ::Java::Util::HashMap.new()
        @sequence = 0 unless instance_variable_defined?(:@sequence)
        @scale = 100.0
        @rate = 1.0
        @frame = 0 unless instance_variable_defined?(:@frame)
        @drives = ::Java::Util::IdentityHashMap.new()
        @inverseStep = 60.0
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDPhysicsWorld
    end
    

    def followCamera(name, layer)
        @cameraTargets.put(name, layer)
    end
    

    def timeScale_j0()
        return @rate
    end
    

    def timeScale_j1(rate)
        rate = rate.to_f
        if rate >= 0.0
            @rate = rate
        end
    end

    def timeScale(*java_overload_args)
        return timeScale_j0(*java_overload_args) if java_overload_args.length == 0
        return timeScale_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method timeScale takes #{java_overload_args.length} arguments"
    end
    

    def gravity(x, y)
        x = x.to_f
        y = y.to_f
        @world.setGravity(::Org::Jbox2d::Common::Vec2.of(x, y))
        (@bodies.values()).java_for_each do |entry|
            entry.body.setAwake(true)
        end
    end
    

    def ready()
        return @frame > 0
    end
    

    def restorePlacement(layer)
        if !(@bodies.containsKey(layer))
            return
        end
        entry = @bodies.get(layer)
        anyType = layer.gdObject
        entry.x = anyType.X()
        entry.y = anyType.Y()
        entry.angle = anyType.Angle()
        entry.body.setTransform(self.center(anyType), ((entry.angle) * Math::PI / 180))
        entry.body.setLinearVelocity(::Org::Jbox2d::Common::Vec2.new())
        entry.body.setAngularVelocity(0)
        entry.body.setAwake(true)
    end
    

    def begin_(scale, gravityX, gravityY)
        scale = scale.to_f
        gravityX = gravityX.to_f
        gravityY = gravityY.to_f
        @cameraTargets.clear()
        if @frame == 0
            @scale = (scale > 0.0 ? scale : 100)
            @world.setGravity(::Org::Jbox2d::Common::Vec2.of(gravityX, gravityY))
            @world.setAutoClearForces(false)
        end
        @frame = ((((@frame + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    # throws Exception
    def bind(layers, name, bodyType, shape, width, height, offsetX, offsetY, density, friction, restitution, gravityScale, linearDamping, angularDamping, fixedRotation, bullet, canSleep, category, mask, draggable, button, force, frequency, damping)
        width = width.to_f
        height = height.to_f
        offsetX = offsetX.to_f
        offsetY = offsetY.to_f
        density = density.to_f
        friction = friction.to_f
        restitution = restitution.to_f
        gravityScale = gravityScale.to_f
        linearDamping = linearDamping.to_f
        angularDamping = angularDamping.to_f
        force = force.to_f
        frequency = frequency.to_f
        damping = damping.to_f
        if !(@templates.containsKey(name))
            config = Config.new()
            config.body.type = (("Static" == bodyType) ? ::Org::Jbox2d::Dynamics::BodyType::STATIC : (("Kinematic" == bodyType) ? ::Org::Jbox2d::Dynamics::BodyType::KINEMATIC : ::Org::Jbox2d::Dynamics::BodyType::DYNAMIC))
            config.body.bullet = bullet
            config.body.fixedRotation = fixedRotation
            config.body.allowSleep = canSleep
            config.body.gravityScale = gravityScale
            config.body.linearDamping = linearDamping
            config.body.angularDamping = angularDamping
            config.fixture.filter.categoryBits = category
            config.fixture.filter.maskBits = mask
            config.fixture.density = (0).java_max(density)
            config.fixture.friction = (0).java_max(friction)
            config.fixture.restitution = (0).java_max(restitution)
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
            @templates.put(name, config)
        end
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if layer.isDestroyed()
                i += 1; next
            end
            entry = self.attach(layer, name)
            anyType = layer.gdObject
            entry.seen = @frame
            if entry.x != anyType.X() || entry.y != anyType.Y() || entry.angle != anyType.Angle()
                entry.body.setTransform(self.center(anyType), ((anyType.Angle()) * Math::PI / 180))
                entry.body.setAwake(true)
            end
            i += 1
        end
    end
    

    def configureActivation(anyType, behavior)
        @templates.get(anyType).activationName = behavior
    end
    

    def anchor(anyType, point, x, y)
        x = x.to_f
        y = y.to_f
        if @frame == 1
            @templates.get(anyType).anchors.put(point, ::Org::Jbox2d::Common::Vec2.of(x, y))
        end
    end
    

    def hasAnchor(layer, name)
        return @bodies.containsKey(layer) && (@bodies.get(layer).config.anchors.containsKey(name) || "Centre".casecmp?(name) || "Center".casecmp?(name))
    end
    

    def anchorValue(layer, name, horizontal)
        entry = @bodies.get(layer)
        anyType = layer.gdObject
        if !(entry.config.anchors.containsKey(name))
            return (horizontal ? anyType.CenterX() : anyType.CenterY())
        end
        point = entry.config.anchors.get(name)
        local = self.point(point.x * (anyType.scaleX).abs - anyType.width * 0.5, point.y * (anyType.scaleY).abs - anyType.height * 0.5)
        worldPoint = entry.body.getWorldPoint(local)
        return @scale * ((horizontal ? worldPoint.x : worldPoint.y))
    end
    

    def point(x, y)
        x = x.to_f
        y = y.to_f
        return ::Org::Jbox2d::Common::Vec2.of((x / @scale), (y / @scale))
    end
    

    def center(anyType)
        return self.point(anyType.X() + anyType.width * 0.5, anyType.Y() + anyType.height * 0.5)
    end
    

    def attach(layer, name)
        if @bodies.containsKey(layer)
            return @bodies.get(layer)
        end
        config = @templates.get(name)
        if config == nil
            raise ::Java::Lang::IllegalStateException.new("Missing Physics2 definition " + (name).java_text)
        end
        anyType = layer.gdObject
        config.body.position.set(self.center(anyType))
        config.body.angle = ((anyType.Angle()) * Math::PI / 180)
        body = @world.createBody(config.body)
        if config.circle
            circle = ::Org::Jbox2d::Collision::Shapes::CircleShape.new()
            circle.m_p.set(self.point(config.offsetX, config.offsetY))
            radius = (config.width > 0.0 ? config.width : (anyType.width + anyType.height) * 0.25)
            circle.m_radius = ((0.1).java_max(radius) / @scale)
            config.fixture.shape = circle
        else
            rectangle = ::Org::Jbox2d::Collision::Shapes::PolygonShape.new()
            w = (config.width > 0.0 ? config.width : anyType.width)
            h = (config.height > 0.0 ? config.height : anyType.height)
            rectangle.setAsOrientedBox(((0.1).java_max(w) * 0.5 / @scale), ((0.1).java_max(h) * 0.5 / @scale), self.point(config.offsetX, config.offsetY), 0)
            config.fixture.shape = rectangle
        end
        body.createFixture(config.fixture)
        entry = Entry.new(body, config, anyType)
        entry.seen = @frame
        @bodies.put(layer, entry)
        return entry
    end
    

    # throws Exception
    def connect(type, first, second, data)
        if first == second
            return 0
        end
        a = self.body(first)
        b = self.body(second)
        if (type == "Physics2::AddMotorJoint")
            link = ::Org::Jbox2d::Dynamics::Joints::FrictionJointDef.new()
            link.bodyA = a
            link.bodyB = b
            link.collideConnected = GDPhysicsJoints.enabled(data.p(9))
            drive = Drive.new(data, @scale)
            handle = @world.createJoint(link)
            @drives.put(handle, drive)
            return self.add(handle)
        end
        return self.add(@world.createJoint(GDPhysicsJoints.create(type, a, b, data, @scale)))
    end
    

    # throws Exception
    def gear(data)
        first = @joints.get(((data.n(2)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        second = @joints.get(((data.n(3)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        if first == second || !(first.is_a?(::Org::Jbox2d::Dynamics::Joints::RevoluteJoint) || first.is_a?(::Org::Jbox2d::Dynamics::Joints::PrismaticJoint)) || !(second.is_a?(::Org::Jbox2d::Dynamics::Joints::RevoluteJoint) || second.is_a?(::Org::Jbox2d::Dynamics::Joints::PrismaticJoint))
            return 0
        end
        gear = ::Org::Jbox2d::Dynamics::Joints::GearJointDef.new()
        gear.joint1 = first
        gear.joint2 = second
        gear.bodyA = first.getBodyB()
        gear.bodyB = second.getBodyB()
        gear.ratio = (data.p(4).length() == 0 ? 1 : (data.n(4)).to_f)
        gear.collideConnected = GDPhysicsJoints.enabled(data.p(5))
        return self.add(@world.createJoint(gear))
    end
    

    def sleeping(layer)
        return @bodies.containsKey(layer) && !(self.body(layer).isAwake())
    end
    

    def firstJointBody(layer, id)
        return @joints.containsKey(id) && @bodies.containsKey(layer) && @joints.get(id).getBodyA() == self.body(layer)
    end
    

    # throws Exception
    def changeGravityY(data)
        self.gravity(@world.getGravity().x, data.speedValue(@world.getGravity().y, 2))
    end
    

    def jointValue(property, id)
        joint = @joints.get(id)
        if @drives.containsKey(joint)
            drive = @drives.get(joint)
            if ("MotorJointOffsetX" == property)
                return drive.offset.x * @scale
            end
            if ("MotorJointOffsetY" == property)
                return drive.offset.y * @scale
            end
            if ("MotorJointAngularOffset" == property)
                return ((drive.angle) * 180 / Math::PI)
            end
            if ("MotorJointMaxForce" == property)
                return drive.force
            end
            if ("MotorJointMaxTorque" == property)
                return drive.torque
            end
            if ("MotorJointCorrectionFactor" == property)
                return drive.correction
            end
            return 0.0
        end
        return GDPhysicsJointSettings.read(@joints, joint, property, @scale, @inverseStep)
    end
    

    # throws Exception
    def adjustJoint(type, data)
        id = ((data.n(2)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        if !(@joints.containsKey(id))
            return
        end
        joint = @joints.get(id)
        property = type["Physics2::".length..]
        joint.getBodyA().setAwake(true)
        joint.getBodyB().setAwake(true)
        if property.start_with?("Enable")
            enabled = GDPhysicsJoints.enabled(data.p(3))
            if joint.is_a?(::Org::Jbox2d::Dynamics::Joints::RevoluteJoint)
                if (property == "EnableRevoluteJointLimits")
                    (joint).enableLimit(enabled)
                elsif (property == "EnableRevoluteJointMotor")
                    (joint).enableMotor(enabled)
                end
            elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::PrismaticJoint)
                if (property == "EnablePrismaticJointLimits")
                    (joint).enableLimit(enabled)
                elsif (property == "EnablePrismaticJointMotor")
                    (joint).enableMotor(enabled)
                end
            elsif joint.is_a?(::Org::Jbox2d::Dynamics::Joints::WheelJoint) && (property == "EnableWheelJointMotor")
                (joint).enableMotor(enabled)
            end
        elsif (property == "RevoluteJointLimits") && joint.is_a?(::Org::Jbox2d::Dynamics::Joints::RevoluteJoint)
            lower = ((data.n(3)) * Math::PI / 180)
            upper = ((data.n(4)) * Math::PI / 180)
            if lower <= upper
                (joint).setLimits(lower, upper)
            end
        elsif (property == "PrismaticJointLimits") && joint.is_a?(::Org::Jbox2d::Dynamics::Joints::PrismaticJoint)
            lower = (data.n(3)).to_f / @scale
            upper = (data.n(4)).to_f / @scale
            if lower <= upper
                (joint).setLimits(lower, upper)
            end
        elsif @drives.containsKey(joint)
            drive = @drives.get(joint)
            if (property == "MotorJointOffset")
                drive.offset.setXY((data.n(3)).to_f / @scale, (data.n(4)).to_f / @scale)
            else
                value = (data.speedValue(self.jointValue(property, id), 3)).to_f
                if (property == "MotorJointMaxForce") && value >= 0.0
                    drive.force = value
                elsif (property == "MotorJointMaxTorque") && value >= 0.0
                    drive.torque = value
                elsif (property == "MotorJointCorrectionFactor") && value >= 0.0 && value <= 1.0
                    drive.correction = value
                elsif (property == "MotorJointAngularOffset")
                    drive.angle = ((value) * Math::PI / 180)
                end
            end
        else
            GDPhysicsJointSettings.update(joint, property, data.speedValue(self.jointValue(property, id), 3), @scale)
        end
    end
    

    def add(joint)
        id = (@sequence = ((((@sequence + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @joints.put(id, joint)
        joint.getBodyB().setAwake(true)
        return id
    end
    

    def mouse(layer, x, y, force, frequency, damping)
        x = x.to_f
        y = y.to_f
        force = force.to_f
        frequency = frequency.to_f
        damping = damping.to_f
        joint = ::Org::Jbox2d::Dynamics::Joints::MouseJointDef.new()
        joint.bodyA = @fixed
        joint.bodyB = self.attach(layer, layer.gdObject.name).body
        joint.target.set(self.point(x, y))
        joint.maxForce = (0).java_max(force)
        joint.frequencyHz = (frequency > 0.0 ? frequency : 1)
        joint.dampingRatio = (0).java_max(damping)
        return self.add(@world.createJoint(joint))
    end
    

    def target(id, x, y)
        x = x.to_f
        y = y.to_f
        if @joints.get(id).is_a?(::Org::Jbox2d::Dynamics::Joints::MouseJoint)
            (@joints.get(id)).setTarget(self.point(x, y))
        end
    end
    

    def remove(id)
        if @joints.containsKey(id)
            joint = @joints.remove(id)
            @drives.remove(joint)
            @world.destroyJoint(joint)
        end
    end
    

    def pivot(layer, x, y, limit, reference, lower, upper, motor, speed, torque)
        x = x.to_f
        y = y.to_f
        reference = reference.to_f
        lower = lower.to_f
        upper = upper.to_f
        speed = speed.to_f
        torque = torque.to_f
        joint = ::Org::Jbox2d::Dynamics::Joints::RevoluteJointDef.new()
        joint.initialize(@fixed, self.attach(layer, layer.gdObject.name).body, self.point(x, y))
        joint.referenceAngle = ((reference) * Math::PI / 180)
        joint.enableLimit = limit
        joint.lowerAngle = ((lower) * Math::PI / 180)
        joint.upperAngle = ((upper) * Math::PI / 180)
        joint.enableMotor = motor
        joint.motorSpeed = ((speed) * Math::PI / 180)
        joint.maxMotorTorque = torque
        return self.add(@world.createJoint(joint))
    end
    

    def reactionForce(id)
        if !(@joints.containsKey(id))
            return 0.0
        end
        force = ::Org::Jbox2d::Common::Vec2.new()
        @joints.get(id).getReactionForce(60, force)
        return (force.length()).to_f
    end
    

    def body(layer)
        return self.attach(layer, layer.gdObject.name).body
    end
    

    def stationary(layer)
        return self.body(layer).getType() == ::Org::Jbox2d::Dynamics::BodyType::STATIC
    end
    

    def stationaryMode(layer)
        self.body(layer).setType(::Org::Jbox2d::Dynamics::BodyType::STATIC)
    end
    

    def fixedRotation(layer, fixed)
        body = self.body(layer)
        if body.isFixedRotation() != fixed
            if fixed
                body.setAngularVelocity(0)
            end
            body.setFixedRotation(fixed)
            body.setAwake(true)
        end
    end
    

    def resizeCircle(layer, diameter)
        entry = @bodies.get(layer)
        if entry == nil || !(entry.config.circle)
            return
        end
        circle = ::Org::Jbox2d::Collision::Shapes::CircleShape.new()
        circle.m_p.set(self.point(entry.config.offsetX, entry.config.offsetY))
        circle.m_radius = ((0.1).java_max((diameter).to_f * 0.5) / @scale)
        entry.config.fixture.shape = circle
        entry.body.destroyFixture(entry.body.getFixtureList())
        entry.body.createFixture(entry.config.fixture)
        entry.body.setTransform(self.center(layer.gdObject), entry.body.getAngle())
    end
    

    def velocity_j2(layer, velocityX)
        v = self.body(layer).getLinearVelocity()
        return ((velocityX ? v.x : v.y)) * @scale
    end
    java_overload_classes(:velocity_j2) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil] }
    

    def velocity_j3(layer, x, y)
        x = x.to_f
        y = y.to_f
        body = self.body(layer)
        body.setLinearVelocity(self.point(x, y))
        body.setAwake(true)
    end
    java_overload_classes(:velocity_j3) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil, nil] }

    def velocity(*java_overload_args)
        return velocity_j2(*java_overload_args) if java_overload_args.length == 2
        return velocity_j3(*java_overload_args) if java_overload_args.length == 3
        raise ArgumentError, "No method velocity takes #{java_overload_args.length} arguments"
    end
    

    def damping_j1(layer)
        return self.body(layer).getLinearDamping()
    end
    java_overload_classes(:damping_j1) { [::Org::Allbinary::Game::Layer::GDGameLayer] }
    

    def damping_j2(layer, value)
        value = value.to_f
        self.body(layer).setLinearDamping((0).java_max(value))
    end
    java_overload_classes(:damping_j2) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil] }

    def damping(*java_overload_args)
        return damping_j1(*java_overload_args) if java_overload_args.length == 1
        return damping_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method damping takes #{java_overload_args.length} arguments"
    end
    

    def torque(layer, value)
        value = value.to_f
        self.body(layer).applyTorque(value)
    end
    

    def dragging(layer)
        return @bodies.containsKey(layer) && @bodies.get(layer).dragId > 0
    end
    

    def release(layer)
        if self.dragging(layer)
            entry = @bodies.get(layer)
            self.remove(entry.dragId)
            entry.dragId = 0
        end
    end
    

    def dragButton(layer, name)
        if @bodies.containsKey(layer)
            @bodies.get(layer).config.button = name
        end
    end
    

    def dragSetting(layer, property, value)
        value = value.to_f
        if !(@bodies.containsKey(layer))
            return
        end
        config = @bodies.get(layer).config
        if ("SetMaxForce" == property)
            config.force = value
        end
        if ("SetFrequency" == property)
            config.frequency = value
        end
        if ("SetDamping" == property)
            config.damping = value
        end
    end
    

    def mass(layer)
        if !(@bodies.containsKey(layer)) && !(@templates.containsKey(layer.gdObject.name))
            return 0.0
        end
        body = self.body(layer)
        body.setAwake(true)
        return body.getMass()
    end
    

    def massCenter(layer, horizontal)
        if !(@bodies.containsKey(layer)) && !(@templates.containsKey(layer.gdObject.name))
            return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY())
        end
        center = self.body(layer).getWorldCenter()
        return ((horizontal ? center.x : center.y)) * @scale
    end
    

    def impulseToward(layer, magnitude, x, y, px, py)
        magnitude = magnitude.to_f
        x = x.to_f
        y = y.to_f
        px = px.to_f
        py = py.to_f
        position = self.body(layer).getPosition()
        angle = Math.atan2(y / @scale - position.y, x / @scale - position.x)
        self.impulseAt(layer, magnitude * Math.cos(angle), magnitude * Math.sin(angle), px, py)
    end
    

    def impulseAt(layer, x, y, px, py)
        x = x.to_f
        y = y.to_f
        px = px.to_f
        py = py.to_f
        self.body(layer).applyLinearImpulse(::Org::Jbox2d::Common::Vec2.of(x, y), self.point(px, py))
    end
    

    def forceAt(layer, x, y, px, py)
        x = x.to_f
        y = y.to_f
        px = px.to_f
        py = py.to_f
        self.body(layer).applyForce(::Org::Jbox2d::Common::Vec2.of(x, y), self.point(px, py))
    end
    

    def dynamic(layer)
        self.attach(layer, layer.gdObject.name).body.setType(::Org::Jbox2d::Dynamics::BodyType::DYNAMIC)
    end
    

    def force(layer, strength, x, y, px, py)
        strength = strength.to_f
        x = x.to_f
        y = y.to_f
        px = px.to_f
        py = py.to_f
        body = self.attach(layer, layer.gdObject.name).body
        direction = self.point(x, y).sub(body.getPosition())
        if direction.normalize() > 0
            body.applyForce(direction.mulLocal(strength), self.point(px, py))
        end
    end
    

    def touching_j3_1(layer, others, started)
        (others).java_for_each do |other|
            if self.touching(layer, other, started)
                return true
            end
        end
        return false
    end
    java_overload_classes(:touching_j3_1) { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Java::Util::ArrayList, nil] }
    

    def touching_j3_2(layer, other, started)
        if !(@bodies.containsKey(layer))
            return false
        end
        entry = @bodies.get(layer)
        if !(entry.trackingContacts)
            entry.trackingContacts = true
            entry.contacts.sample(entry.body)
        end
        return @bodies.containsKey(other) && entry.contacts.touching(@bodies.get(other).body, started)
    end
    java_overload_classes(:touching_j3_2) { [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Game::Layer::GDGameLayer, nil] }

    def touching(*java_overload_args)
        return touching_j3(*java_overload_args) if java_overload_args.length == 3
        raise ArgumentError, "No method touching takes #{java_overload_args.length} arguments"
    end

    def touching_j3(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Java::Util::ArrayList)) && (java_overload_args[2] == true || java_overload_args[2] == false)
        (java_n += 1; java_m = 2) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[2] == true || java_overload_args[2] == false)
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :touching_j3, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [::Org::Allbinary::Game::Layer::GDGameLayer, ::Java::Util::ArrayList, nil]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Java::Util::ArrayList)) && (java_overload_args[2] == true || java_overload_args[2] == false)
                java_p = JavaOverloadPick.better(java_p, 2, [::Org::Allbinary::Game::Layer::GDGameLayer, ::Org::Allbinary::Game::Layer::GDGameLayer, nil]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::GDGameLayer)) && (java_overload_args[2] == true || java_overload_args[2] == false)
                java_p[0]
            end
        end
        return touching_j3_1(*java_overload_args) if java_m == 1
        return touching_j3_2(*java_overload_args) if java_m == 2
        return touching_j3_2(*java_overload_args)
    end
    

    # throws Exception
    def step(state, elapsed)
        @contactQueries.clear()
        it_ = @bodies.keySet().iterator()
        while it_.hasNext()
            layer = it_.next_()
            entry = @bodies.get(layer)
            if entry.seen == @frame && !(layer.isDestroyed())
                anyType = layer.gdObject
                moved = (entry.x != anyType.X() || entry.y != anyType.Y()) && state.eventForces.speed(layer) > 0
                if moved || entry.angle != anyType.Angle()
                    position = (moved ? self.center(anyType) : entry.body.getPosition())
                    entry.body.setTransform(position, ((anyType.Angle()) * Math::PI / 180))
                    entry.body.setAwake(true)
                end
            end
            if entry.seen != @frame || layer.isDestroyed()
                joints = @joints.values().iterator()
                while joints.hasNext()
                    joint = joints.next_()
                    if joint.getBodyB() == entry.body || joint.getBodyA() == entry.body
                        @drives.remove(joint)
                        joints.remove()
                    end
                end
                @world.destroyBody(entry.body)
                it_.remove()
                next
            end
            config = entry.config
            if config.activationName.length() > 0
                active = state.enabled(layer, config.activationName)
                if entry.body.isActive() != active
                    if active
                        entry.body.setTransform(self.center(layer.gdObject), ((layer.gdObject.Angle()) * Math::PI / 180))
                        entry.body.setAwake(true)
                    end
                    entry.body.setActive(active)
                end
                if !(active)
                    if entry.dragId > 0
                        self.remove(entry.dragId)
                        entry.dragId = 0
                    end
                    entry.contacts.begin_(entry.body)
                    next
                end
            end
            if entry.trackingContacts
                @contactQueries.add(entry)
            end
            if !(config.draggable)
                next
            end
            if entry.dragId == 0 && state.touchStarted && state.pointerDown(config.button)
                entry.dragPointer = state.physicsPress(layer)
                if entry.dragPointer != GDInstructionState::NO_PHYSICS_POINTER
                    entry.dragId = self.mouse(layer, state.physicsPointer(layer, entry.dragPointer, true, true), state.physicsPointer(layer, entry.dragPointer, true, false), config.force, config.frequency, config.damping)
                end
            end
            if entry.dragId > 0
                if state.pointerDown(config.button) && state.physicsHeld(entry.dragPointer)
                    self.target(entry.dragId, state.physicsPointer(layer, entry.dragPointer, false, true), state.physicsPointer(layer, entry.dragPointer, false, false))
                else
                    self.remove(entry.dragId)
                    entry.dragId = 0
                end
            end
        end
        if elapsed <= 0
            return
        end
        if @rate == 0.0
            @world.clearForces()
            return
        end
        seconds = (([100, elapsed].min).to_f * @rate / 1000.0)
        (@contactQueries).java_for_each do |entry|
            entry.contacts.begin_(entry.body)
        end
        steps = [60, [1, ((seconds * 60.0).ceil).java_d2i].max].min
        frameIndex = 0
        while frameIndex < steps
            if !(@drives.isEmpty())
                (@drives.keySet()).java_for_each do |joint|
                    @drives.get(joint).step(joint, seconds / (steps).to_f)
                end
            end
            if seconds > 0.0
                @inverseStep = (steps).to_f / seconds
            end
            @pool.step(@world, seconds / (steps).to_f, 8, 4)
            (@contactQueries).java_for_each do |entry|
                entry.contacts.sample(entry.body)
            end
            frameIndex += 1
        end
        @world.clearForces()
        (@bodies.keySet()).java_for_each do |layer|
            entry = @bodies.get(layer)
            if !(entry.body.isActive()) || entry.body.getType() == ::Org::Jbox2d::Dynamics::BodyType::STATIC
                next
            end
            anyType = layer.gdObject
            position = entry.body.getPosition()
            entry.x = (position.x * @scale - anyType.width * 0.5).java_round
            entry.y = (position.y * @scale - anyType.height * 0.5).java_round
            entry.angle = (((((((entry.body.getAngle()) * 180 / Math::PI)).java_rem(360.0)).java_round).to_i + 32768) % 65536 - 32768)
            layer.setPosition(entry.x, entry.y, layer.getZP())
            if entry.angle != anyType.Angle()
                anyType.setAngle(entry.angle, layer)
            end
            layer.updateGDObject(elapsed)
            entry.angle = anyType.Angle()
        end
        (@cameraTargets.keySet()).java_for_each do |camera|
            target = @cameraTargets.get(camera)
            if @bodies.containsKey(target) && !(target.isDestroyed())
                focus = target.gdObject
                util = ::Org::Allbinary::Game::Layout::GDUtil.getInstance()
                state.centerWorldView(camera, focus.X() + (focus.width).java_div(2) - (util.SceneWindowWidth()).java_div(2), focus.Y() + (focus.height).java_div(2) - (util.SceneWindowHeight()).java_div(2))
            end
        end
        @cameraTargets.clear()
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Java; module Util; autoload :IdentityHashMap, "java/util/IdentityHashMap" unless const_defined?(:IdentityHashMap, false); end; end
module ::Java; module Util; autoload :Iterator, "java/util/Iterator" unless const_defined?(:Iterator, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDUtil, "org/allbinary/game/layout/GDUtil" unless const_defined?(:GDUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Jbox2d; module Collision; module Shapes; autoload :CircleShape, "org/jbox2d/collision/shapes/CircleShape" unless const_defined?(:CircleShape, false); end; end; end; end
module ::Org; module Jbox2d; module Collision; module Shapes; autoload :PolygonShape, "org/jbox2d/collision/shapes/PolygonShape" unless const_defined?(:PolygonShape, false); end; end; end; end
module ::Org; module Jbox2d; module Common; autoload :Vec2, "org/jbox2d/common/Vec2" unless const_defined?(:Vec2, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; autoload :Body, "org/jbox2d/dynamics/Body" unless const_defined?(:Body, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; autoload :BodyDef, "org/jbox2d/dynamics/BodyDef" unless const_defined?(:BodyDef, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; autoload :BodyType, "org/jbox2d/dynamics/BodyType" unless const_defined?(:BodyType, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; autoload :FixtureDef, "org/jbox2d/dynamics/FixtureDef" unless const_defined?(:FixtureDef, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; autoload :World, "org/jbox2d/dynamics/World" unless const_defined?(:World, false); end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :FrictionJointDef, "org/jbox2d/dynamics/joints/FrictionJointDef" unless const_defined?(:FrictionJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :GearJointDef, "org/jbox2d/dynamics/joints/GearJointDef" unless const_defined?(:GearJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :Joint, "org/jbox2d/dynamics/joints/Joint" unless const_defined?(:Joint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :PrismaticJoint, "org/jbox2d/dynamics/joints/PrismaticJoint" unless const_defined?(:PrismaticJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :RevoluteJoint, "org/jbox2d/dynamics/joints/RevoluteJoint" unless const_defined?(:RevoluteJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :WheelJoint, "org/jbox2d/dynamics/joints/WheelJoint" unless const_defined?(:WheelJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :MouseJoint, "org/jbox2d/dynamics/joints/MouseJoint" unless const_defined?(:MouseJoint, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :MouseJointDef, "org/jbox2d/dynamics/joints/MouseJointDef" unless const_defined?(:MouseJointDef, false); end; end; end; end
module ::Org; module Jbox2d; module Dynamics; module Joints; autoload :RevoluteJointDef, "org/jbox2d/dynamics/joints/RevoluteJointDef" unless const_defined?(:RevoluteJointDef, false); end; end; end; end
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDPhysicsContacts, "org/allbinary/game/canvas/GDPhysicsContacts" unless const_defined?(:GDPhysicsContacts, false)
autoload :GDPhysicsJointSettings, "org/allbinary/game/canvas/GDPhysicsJointSettings" unless const_defined?(:GDPhysicsJointSettings, false)
autoload :GDPhysicsJoints, "org/allbinary/game/canvas/GDPhysicsJoints" unless const_defined?(:GDPhysicsJoints, false)
autoload :GDPhysicsPool, "org/allbinary/game/canvas/GDPhysicsPool" unless const_defined?(:GDPhysicsPool, false)

end; end; end; end

