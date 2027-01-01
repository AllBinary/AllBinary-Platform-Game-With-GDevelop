// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalStateException

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
class GDPhysicsWorld is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPhysicsWorld" }

  pool { _pool }
  pool=(value) { _pool = value }
  world { _world }
  world=(value) { _world = value }
  fixed { _fixed }
  fixed=(value) { _fixed = value }
  bodies { _bodies }
  bodies=(value) { _bodies = value }
  contactQueries { _contactQueries }
  contactQueries=(value) { _contactQueries = value }
  joints { _joints }
  joints=(value) { _joints = value }
  cameraTargets { _cameraTargets }
  cameraTargets=(value) { _cameraTargets = value }
  templates { _templates }
  templates=(value) { _templates = value }
  sequence { _sequence }
  sequence=(value) { _sequence = value }
  scale { _scale }
  scale=(value) { _scale = value }
  rate { _rate }
  rate=(value) { _rate = value }
  frame { _frame }
  frame=(value) { _frame = value }
  drives { _drives }
  drives=(value) { _drives = value }
  inverseStep { _inverseStep }
  inverseStep=(value) { _inverseStep = value }

  initZeroes_GDPhysicsWorld() {
    _pool = null
    _world = null
    _fixed = null
    _bodies = null
    _contactQueries = null
    _joints = null
    _cameraTargets = null
    _templates = null
    _sequence = 0
    _scale = 0.0
    _rate = 0.0
    _frame = 0
    _drives = null
    _inverseStep = 0.0
  }
  initFields_GDPhysicsWorld() {
        _pool = GDPhysicsPool.new()
        _world = World.withPool(Vec2.of(0, 9.8), _pool)
        _fixed = _world.createBody(BodyDef.new())
        _bodies = IdentityHashMap.new()
        _contactQueries = ArrayList.new()
        _joints = HashMap.new()
        _cameraTargets = HashMap.new()
        _templates = HashMap.new()
        
        _scale = 100
        _rate = 1
        
        _drives = IdentityHashMap.new()
        _inverseStep = 60
  }

  construct new() {
    initZeroes_GDPhysicsWorld()
    super()
    initFields_GDPhysicsWorld()
  }
    

    followCamera(name, layer) {
        _cameraTargets.put(name, layer)
    }
    

    timeScale() {
        return _rate
    }
    

    timeScale(rate) {
        if ((rate >= 0)) {
            _rate = rate
        }
    }
    

    gravity(x, y) {
        _world.setGravity(Vec2.of(x, y))
        for (entry in JR.iterable(_bodies.values())) {
            entry.body.setAwake(true)
        }
    }
    

    ready() {
        return (_frame > 0)
    }
    

    restorePlacement(layer) {
        if (!_bodies.containsKey(layer)) {
            return
        }
        var entry = _bodies.get(layer)
        var anyType = layer.gdObject
        entry.x = anyType.X()
        entry.y = anyType.Y()
        entry.angle = anyType.Angle()
        entry.body.setTransform(this.center(anyType), ((entry.angle) * Num.pi / 180))
        entry.body.setLinearVelocity(Vec2.new())
        entry.body.setAngularVelocity(0)
        entry.body.setAwake(true)
    }
    

    begin(scale, gravityX, gravityY) {
        _cameraTargets.clear()
        if ((_frame == 0)) {
            _scale = ((scale > 0) ? scale : 100)
            _world.setGravity(Vec2.of(gravityX, gravityY))
            _world.setAutoClearForces(false)
        }
        _frame = JR.i32(_frame + 1)
    }
    

    bind_ja24(jargs) {
        var layers = jargs[0]
        var name = jargs[1]
        var bodyType = jargs[2]
        var shape = jargs[3]
        var width = jargs[4]
        var height = jargs[5]
        var offsetX = jargs[6]
        var offsetY = jargs[7]
        var density = jargs[8]
        var friction = jargs[9]
        var restitution = jargs[10]
        var gravityScale = jargs[11]
        var linearDamping = jargs[12]
        var angularDamping = jargs[13]
        var fixedRotation = jargs[14]
        var bullet = jargs[15]
        var canSleep = jargs[16]
        var category = jargs[17]
        var mask = jargs[18]
        var draggable = jargs[19]
        var button = jargs[20]
        var force = jargs[21]
        var frequency = jargs[22]
        var damping = jargs[23]
        if (!_templates.containsKey(name)) {
            var config = GDPhysicsWorld_Config.new()
            config.body.type = (JR.objectEquals("Static", bodyType) ? BodyType.STATIC : (JR.objectEquals("Kinematic", bodyType) ? BodyType.KINEMATIC : BodyType.DYNAMIC))
            config.body.bullet = bullet
            config.body.fixedRotation = fixedRotation
            config.body.allowSleep = canSleep
            config.body.gravityScale = gravityScale
            config.body.linearDamping = linearDamping
            config.body.angularDamping = angularDamping
            config.fixture.filter.categoryBits = category
            config.fixture.filter.maskBits = mask
            config.fixture.density = JR.dmax(0, density)
            config.fixture.friction = JR.dmax(0, friction)
            config.fixture.restitution = JR.dmax(0, restitution)
            config.circle = JR.objectEquals("Circle", shape)
            config.width = width
            config.height = height
            config.offsetX = offsetX
            config.offsetY = offsetY
            config.draggable = draggable
            config.button = button
            config.force = force
            config.frequency = frequency
            config.damping = damping
            _templates.put(name, config)
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < layers.size()))) break
            var layer = layers.get(i)
            if (layer.isDestroyed()) {
                continue
            }
            var entry = this.attach(layer, name)
            var anyType = layer.gdObject
            entry.seen = _frame
            if ((((entry.x != anyType.X()) || (entry.y != anyType.Y())) || (entry.angle != anyType.Angle()))) {
                entry.body.setTransform(this.center(anyType), ((anyType.Angle()) * Num.pi / 180))
                entry.body.setAwake(true)
            }
            }
        }
    }
    

    configureActivation(anyType, behavior) {
        _templates.get(anyType).activationName = behavior
    }
    

    anchor(anyType, point, x, y) {
        if ((_frame == 1)) {
            _templates.get(anyType).anchors.put(point, Vec2.of(x, y))
        }
    }
    

    hasAnchor(layer, name) {
        return (_bodies.containsKey(layer) && (((_bodies.get(layer).config.anchors.containsKey(name) || JR.equalsIgnoreCase("Centre", name)) || JR.equalsIgnoreCase("Center", name))))
    }
    

    anchorValue(layer, name, horizontal) {
        var entry = _bodies.get(layer)
        var anyType = layer.gdObject
        if (!entry.config.anchors.containsKey(name)) {
            return (horizontal ? anyType.CenterX() : anyType.CenterY())
        }
        var point = entry.config.anchors.get(name)
        var local = this.point(((point.x * (anyType.scaleX).abs) - (anyType.width * 0.5)), ((point.y * (anyType.scaleY).abs) - (anyType.height * 0.5)))
        var worldPoint = entry.body.getWorldPoint(local)
        return (_scale * ((horizontal ? worldPoint.x : worldPoint.y)))
    }
    

    point(x, y) {
        return Vec2.of(((x / _scale)), ((y / _scale)))
    }
    

    center(anyType) {
        return this.point((anyType.X() + (anyType.width * 0.5)), (anyType.Y() + (anyType.height * 0.5)))
    }
    

    attach(layer, name) {
        if (_bodies.containsKey(layer)) {
            return _bodies.get(layer)
        }
        var config = _templates.get(name)
        if ((config == null)) {
            Fiber.abort(JR.exception("IllegalStateException", "Missing Physics2 definition " + JR.str(name)))
        }
        var anyType = layer.gdObject
        config.body.position.set(this.center(anyType))
        config.body.angle = ((anyType.Angle()) * Num.pi / 180)
        var body = _world.createBody(config.body)
        if (config.circle) {
            var circle = CircleShape.new()
            circle.m_p.set(this.point(config.offsetX, config.offsetY))
            var radius = ((config.width > 0) ? config.width : ((JR.i32(anyType.width + anyType.height)) * 0.25))
            circle.m_radius = ((JR.dmax(0.1, radius) / _scale))
            config.fixture.shape = circle
        } else {
            var rectangle = PolygonShape.new()
            var w = ((config.width > 0) ? config.width : anyType.width)
            var h = ((config.height > 0) ? config.height : anyType.height)
            rectangle.setAsOrientedBox((((JR.dmax(0.1, w) * 0.5) / _scale)), (((JR.dmax(0.1, h) * 0.5) / _scale)), this.point(config.offsetX, config.offsetY), 0)
            config.fixture.shape = rectangle
        }
        body.createFixture(config.fixture)
        var entry = GDPhysicsWorld_Entry.new(body, config, anyType)
        entry.seen = _frame
        _bodies.put(layer, entry)
        return entry
    }
    

    connect(type, first, second, data) {
        if ((first == second)) {
            return 0
        }
        var a = this.body(first)
        var b = this.body(second)
        if (JR.objectEquals(type, "Physics2::AddMotorJoint")) {
            var link = FrictionJointDef.new()
            link.bodyA = a
            link.bodyB = b
            link.collideConnected = GDPhysicsJoints.enabled(data.p(9))
            var drive = GDPhysicsWorld_Drive.new(data, _scale)
            var handle = _world.createJoint(link)
            _drives.put(handle, drive)
            return this.add(handle)
        }
        return this.add(_world.createJoint(GDPhysicsJoints.create(type, a, b, data, _scale)))
    }
    

    gear(data) {
        var first = _joints.get(JR.d2i(data.n(2)))
        var second = _joints.get(JR.d2i(data.n(3)))
        if ((((first == second) || !(((first is RevoluteJoint) || (first is PrismaticJoint)))) || !(((second is RevoluteJoint) || (second is PrismaticJoint))))) {
            return 0
        }
        var gear = GearJointDef.new()
        gear.joint1 = first
        gear.joint2 = second
        gear.bodyA = first.getBodyB()
        gear.bodyB = second.getBodyB()
        gear.ratio = ((JR.length(data.p(4)) == 0) ? 1 : data.n(4))
        gear.collideConnected = GDPhysicsJoints.enabled(data.p(5))
        return this.add(_world.createJoint(gear))
    }
    

    sleeping(layer) {
        return (_bodies.containsKey(layer) && !this.body(layer).isAwake())
    }
    

    firstJointBody(layer, id) {
        return ((_joints.containsKey(id) && _bodies.containsKey(layer)) && (_joints.get(id).getBodyA() == this.body(layer)))
    }
    

    changeGravityY(data) {
        this.gravity(_world.getGravity().x, data.speedValue(_world.getGravity().y, 2))
    }
    

    jointValue(property, id) {
        var joint = _joints.get(id)
        if (_drives.containsKey(joint)) {
            var drive = _drives.get(joint)
            if (JR.objectEquals("MotorJointOffsetX", property)) {
                return (drive.offset.x * _scale)
            }
            if (JR.objectEquals("MotorJointOffsetY", property)) {
                return (drive.offset.y * _scale)
            }
            if (JR.objectEquals("MotorJointAngularOffset", property)) {
                return ((drive.angle) * 180 / Num.pi)
            }
            if (JR.objectEquals("MotorJointMaxForce", property)) {
                return drive.force
            }
            if (JR.objectEquals("MotorJointMaxTorque", property)) {
                return drive.torque
            }
            if (JR.objectEquals("MotorJointCorrectionFactor", property)) {
                return drive.correction
            }
            return 0
        }
        return GDPhysicsJointSettings.read(_joints, joint, property, _scale, _inverseStep)
    }
    

    adjustJoint(type, data) {
        var id = JR.d2i(data.n(2))
        if (!_joints.containsKey(id)) {
            return
        }
        var joint = _joints.get(id)
        var property = JR.substring(type, JR.length("Physics2::"))
        joint.getBodyA().setAwake(true)
        joint.getBodyB().setAwake(true)
        if (property.startsWith("Enable")) {
            var enabled = GDPhysicsJoints.enabled(data.p(3))
            if ((joint is RevoluteJoint)) {
                if (JR.objectEquals(property, "EnableRevoluteJointLimits")) {
                    (joint).enableLimit(enabled)
                } else if (JR.objectEquals(property, "EnableRevoluteJointMotor")) {
                    (joint).enableMotor(enabled)
                }
            } else if ((joint is PrismaticJoint)) {
                if (JR.objectEquals(property, "EnablePrismaticJointLimits")) {
                    (joint).enableLimit(enabled)
                } else if (JR.objectEquals(property, "EnablePrismaticJointMotor")) {
                    (joint).enableMotor(enabled)
                }
            } else if (((joint is WheelJoint) && JR.objectEquals(property, "EnableWheelJointMotor"))) {
                (joint).enableMotor(enabled)
            }
        } else if ((JR.objectEquals(property, "RevoluteJointLimits") && (joint is RevoluteJoint))) {
            var lower = ((data.n(3)) * Num.pi / 180)
            var upper = ((data.n(4)) * Num.pi / 180)
            if ((lower <= upper)) {
                (joint).setLimits(lower, upper)
            }
        } else if ((JR.objectEquals(property, "PrismaticJointLimits") && (joint is PrismaticJoint))) {
            var lower = (data.n(3) / _scale)
            var upper = (data.n(4) / _scale)
            if ((lower <= upper)) {
                (joint).setLimits(lower, upper)
            }
        } else if (_drives.containsKey(joint)) {
            var drive = _drives.get(joint)
            if (JR.objectEquals(property, "MotorJointOffset")) {
                drive.offset.setXY((data.n(3) / _scale), (data.n(4) / _scale))
            } else {
                var value = data.speedValue(this.jointValue(property, id), 3)
                if ((JR.objectEquals(property, "MotorJointMaxForce") && (value >= 0))) {
                    drive.force = value
                } else if ((JR.objectEquals(property, "MotorJointMaxTorque") && (value >= 0))) {
                    drive.torque = value
                } else if (((JR.objectEquals(property, "MotorJointCorrectionFactor") && (value >= 0)) && (value <= 1))) {
                    drive.correction = value
                } else if (JR.objectEquals(property, "MotorJointAngularOffset")) {
                    drive.angle = ((value) * Num.pi / 180)
                }
            }
        } else {
            GDPhysicsJointSettings.update(joint, property, data.speedValue(this.jointValue(property, id), 3), _scale)
        }
    }
    

    add(joint) {
        var id = Fn.new {
_sequence = JR.i32(_sequence + 1)
return _sequence
}.call()
        _joints.put(id, joint)
        joint.getBodyB().setAwake(true)
        return id
    }
    

    mouse(layer, x, y, force, frequency, damping) {
        var joint = MouseJointDef.new()
        joint.bodyA = _fixed
        joint.bodyB = this.attach(layer, layer.gdObject.name).body
        joint.target.set(this.point(x, y))
        joint.maxForce = JR.dmax(0, force)
        joint.frequencyHz = ((frequency > 0) ? frequency : 1)
        joint.dampingRatio = JR.dmax(0, damping)
        return this.add(_world.createJoint(joint))
    }
    

    target(id, x, y) {
        if ((_joints.get(id) is MouseJoint)) {
            (_joints.get(id)).setTarget(this.point(x, y))
        }
    }
    

    remove(id) {
        if (_joints.containsKey(id)) {
            var joint = _joints.remove(id)
            _drives.remove(joint)
            _world.destroyJoint(joint)
        }
    }
    

    pivot(layer, x, y, limit, reference, lower, upper, motor, speed, torque) {
        var joint = RevoluteJointDef.new()
        joint.initialize(_fixed, this.attach(layer, layer.gdObject.name).body, this.point(x, y))
        joint.referenceAngle = ((reference) * Num.pi / 180)
        joint.enableLimit = limit
        joint.lowerAngle = ((lower) * Num.pi / 180)
        joint.upperAngle = ((upper) * Num.pi / 180)
        joint.enableMotor = motor
        joint.motorSpeed = ((speed) * Num.pi / 180)
        joint.maxMotorTorque = torque
        return this.add(_world.createJoint(joint))
    }
    

    reactionForce(id) {
        if (!_joints.containsKey(id)) {
            return 0
        }
        var force = Vec2.new()
        _joints.get(id).getReactionForce(60, force)
        return JR.length(force)
    }
    

    body(layer) {
        return this.attach(layer, layer.gdObject.name).body
    }
    

    stationary(layer) {
        return (this.body(layer).getType() == BodyType.STATIC)
    }
    

    stationaryMode(layer) {
        this.body(layer).setType(BodyType.STATIC)
    }
    

    fixedRotation(layer, fixed) {
        var body = this.body(layer)
        if ((body.isFixedRotation() != fixed)) {
            if (fixed) {
                body.setAngularVelocity(0)
            }
            body.setFixedRotation(fixed)
            body.setAwake(true)
        }
    }
    

    resizeCircle(layer, diameter) {
        var entry = _bodies.get(layer)
        if (((entry == null) || !entry.config.circle)) {
            return
        }
        var circle = CircleShape.new()
        circle.m_p.set(this.point(entry.config.offsetX, entry.config.offsetY))
        circle.m_radius = ((JR.dmax(0.1, (diameter * 0.5)) / _scale))
        entry.config.fixture.shape = circle
        entry.body.destroyFixture(entry.body.getFixtureList())
        entry.body.createFixture(entry.config.fixture)
        entry.body.setTransform(this.center(layer.gdObject), entry.body.getAngle())
    }
    

    velocity(layer, velocityX) {
        var v = this.body(layer).getLinearVelocity()
        return (((velocityX ? v.x : v.y)) * _scale)
    }
    

    velocity(layer, x, y) {
        var body = this.body(layer)
        body.setLinearVelocity(this.point(x, y))
        body.setAwake(true)
    }
    

    damping(layer) {
        return this.body(layer).getLinearDamping()
    }
    

    damping(layer, value) {
        this.body(layer).setLinearDamping(JR.dmax(0, value))
    }
    

    torque(layer, value) {
        this.body(layer).applyTorque(value)
    }
    

    dragging(layer) {
        return (_bodies.containsKey(layer) && (_bodies.get(layer).dragId > 0))
    }
    

    release(layer) {
        if (this.dragging(layer)) {
            var entry = _bodies.get(layer)
            this.remove(entry.dragId)
            entry.dragId = 0
        }
    }
    

    dragButton(layer, name) {
        if (_bodies.containsKey(layer)) {
            _bodies.get(layer).config.button = name
        }
    }
    

    dragSetting(layer, property, value) {
        if (!_bodies.containsKey(layer)) {
            return
        }
        var config = _bodies.get(layer).config
        if (JR.objectEquals("SetMaxForce", property)) {
            config.force = value
        }
        if (JR.objectEquals("SetFrequency", property)) {
            config.frequency = value
        }
        if (JR.objectEquals("SetDamping", property)) {
            config.damping = value
        }
    }
    

    mass(layer) {
        if ((!_bodies.containsKey(layer) && !_templates.containsKey(layer.gdObject.name))) {
            return 0
        }
        var body = this.body(layer)
        body.setAwake(true)
        return body.getMass()
    }
    

    massCenter(layer, horizontal) {
        if ((!_bodies.containsKey(layer) && !_templates.containsKey(layer.gdObject.name))) {
            return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY())
        }
        var center = this.body(layer).getWorldCenter()
        return (((horizontal ? center.x : center.y)) * _scale)
    }
    

    impulseToward(layer, magnitude, x, y, px, py) {
        var position = this.body(layer).getPosition()
        var angle = (((y / _scale) - position.y)).atan(((x / _scale) - position.x))
        this.impulseAt(layer, (magnitude * (angle).cos), (magnitude * (angle).sin), px, py)
    }
    

    impulseAt(layer, x, y, px, py) {
        this.body(layer).applyLinearImpulse(Vec2.of(x, y), this.point(px, py))
    }
    

    forceAt(layer, x, y, px, py) {
        this.body(layer).applyForce(Vec2.of(x, y), this.point(px, py))
    }
    

    dynamic(layer) {
        this.attach(layer, layer.gdObject.name).body.setType(BodyType.DYNAMIC)
    }
    

    force(layer, strength, x, y, px, py) {
        var body = this.attach(layer, layer.gdObject.name).body
        var direction = this.point(x, y).sub(body.getPosition())
        if ((direction.normalize() > 0)) {
            body.applyForce(direction.mulLocal(strength), this.point(px, py))
        }
    }
    

    touching(jp1, jp2, jp3) {
        if ((JR.matchesType(jp1, "GDGameLayer")) && (true) && (jp3 is Bool)) return this.touching_jo1(jp1, jp2, jp3)
        return this.touching_jo2(jp1, jp2, jp3)
    }

    touching_jo1(layer, others, started) {
        for (other in JR.iterable(others)) {
            if (this.touching(layer, other, started)) {
                return true
            }
        }
        return false
    }
    

    touching_jo2(layer, other, started) {
        if (!_bodies.containsKey(layer)) {
            return false
        }
        var entry = _bodies.get(layer)
        if (!entry.trackingContacts) {
            entry.trackingContacts = true
            entry.contacts.sample(entry.body)
        }
        return (_bodies.containsKey(other) && entry.contacts.touching(_bodies.get(other).body, started))
    }
    

    step(state, elapsed) {
        _contactQueries.clear()
        var it = _bodies.keySet().iterator()
        while (it.hasNext()) {
            var layer = it.next()
            var entry = _bodies.get(layer)
            if (((entry.seen == _frame) && !layer.isDestroyed())) {
                var anyType = layer.gdObject
                var moved = ((((entry.x != anyType.X()) || (entry.y != anyType.Y()))) && (state.eventForces.speed(layer) > 0))
                if ((moved || (entry.angle != anyType.Angle()))) {
                    var position = (moved ? this.center(anyType) : entry.body.getPosition())
                    entry.body.setTransform(position, ((anyType.Angle()) * Num.pi / 180))
                    entry.body.setAwake(true)
                }
            }
            if (((entry.seen != _frame) || layer.isDestroyed())) {
                var joints = _joints.values().iterator()
                while (joints.hasNext()) {
                    var joint = joints.next()
                    if (((joint.getBodyB() == entry.body) || (joint.getBodyA() == entry.body))) {
                        _drives.remove(joint)
                        joints.remove()
                    }
                }
                _world.destroyBody(entry.body)
                it.remove()
                continue
            }
            var config = entry.config
            if ((JR.length(config.activationName) > 0)) {
                var active = state.enabled(layer, config.activationName)
                if ((entry.body.isActive() != active)) {
                    if (active) {
                        entry.body.setTransform(this.center(layer.gdObject), ((layer.gdObject.Angle()) * Num.pi / 180))
                        entry.body.setAwake(true)
                    }
                    entry.body.setActive(active)
                }
                if (!active) {
                    if ((entry.dragId > 0)) {
                        this.remove(entry.dragId)
                        entry.dragId = 0
                    }
                    entry.contacts.begin(entry.body)
                    continue
                }
            }
            if (entry.trackingContacts) {
                _contactQueries.add(entry)
            }
            if (!config.draggable) {
                continue
            }
            if ((((entry.dragId == 0) && state.touchStarted) && state.pointerDown(config.button))) {
                entry.dragPointer = state.physicsPress(layer)
                if ((entry.dragPointer != GDInstructionState.NO_PHYSICS_POINTER)) {
                    entry.dragId = this.mouse(layer, state.physicsPointer(layer, entry.dragPointer, true, true), state.physicsPointer(layer, entry.dragPointer, true, false), config.force, config.frequency, config.damping)
                }
            }
            if ((entry.dragId > 0)) {
                if ((state.pointerDown(config.button) && state.physicsHeld(entry.dragPointer))) {
                    this.target(entry.dragId, state.physicsPointer(layer, entry.dragPointer, false, true), state.physicsPointer(layer, entry.dragPointer, false, false))
                } else {
                    this.remove(entry.dragId)
                    entry.dragId = 0
                }
            }
        }
        if ((elapsed <= 0)) {
            return
        }
        if ((_rate == 0)) {
            _world.clearForces()
            return
        }
        var seconds = ((((100).min(elapsed) * _rate) / 1000))
        for (entry in JR.iterable(_contactQueries)) {
            entry.contacts.begin(entry.body)
        }
        var steps = (60).min((1).max(JR.d2i(((seconds * 60)).ceil)))
        if (true) {
            var frameIndex = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    frameIndex = JR.i32(frameIndex + 1)
                }
                jfirst = false
                if (!((frameIndex < steps))) break
            if (!_drives.isEmpty()) {
                for (joint in JR.iterable(_drives.keySet())) {
                    _drives.get(joint).step(joint, (seconds / steps))
                }
            }
            if ((seconds > 0)) {
                _inverseStep = (steps / seconds)
            }
            _pool.step(_world, (seconds / steps), 8, 4)
            for (entry in JR.iterable(_contactQueries)) {
                entry.contacts.sample(entry.body)
            }
            }
        }
        _world.clearForces()
        for (layer in JR.iterable(_bodies.keySet())) {
            var entry = _bodies.get(layer)
            if ((!entry.body.isActive() || (entry.body.getType() == BodyType.STATIC))) {
                continue
            }
            var anyType = layer.gdObject
            var position = entry.body.getPosition()
            entry.x = JR.roundf(((position.x * _scale) - (anyType.width * 0.5)))
            entry.y = JR.roundf(((position.y * _scale) - (anyType.height * 0.5)))
            entry.angle = JR.i16(JR.round((((entry.body.getAngle()) * 180 / Num.pi) % 360)))
            layer.setPosition(entry.x, entry.y, layer.getZP())
            if ((entry.angle != anyType.Angle())) {
                anyType.setAngle(entry.angle, layer)
            }
            layer.updateGDObject(elapsed)
            entry.angle = anyType.Angle()
        }
        for (camera in JR.iterable(_cameraTargets.keySet())) {
            var target = _cameraTargets.get(camera)
            if ((_bodies.containsKey(target) && !target.isDestroyed())) {
                var focus = target.gdObject
                var util = GDUtil.getInstance()
                state.centerWorldView(camera, JR.i32(JR.i32(focus.X() + JR.idiv(focus.width, 2)) - JR.idiv(util.SceneWindowWidth(), 2)), JR.i32(JR.i32(focus.Y() + JR.idiv(focus.height, 2)) - JR.idiv(util.SceneWindowHeight(), 2)))
            }
        }
        _cameraTargets.clear()
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/HashMap" for HashMap
import "../../../../java/util/IdentityHashMap" for IdentityHashMap
import "../../../../org/allbinary/game/layer/GDGameLayer" for GDGameLayer
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/jbox2d/collision/shapes/CircleShape" for CircleShape
import "../../../../org/jbox2d/collision/shapes/PolygonShape" for PolygonShape
import "../../../../org/jbox2d/common/Vec2" for Vec2
import "../../../../org/jbox2d/dynamics/BodyDef" for BodyDef
import "../../../../org/jbox2d/dynamics/BodyType" for BodyType
import "../../../../org/jbox2d/dynamics/FixtureDef" for FixtureDef
import "../../../../org/jbox2d/dynamics/World" for World
import "../../../../org/jbox2d/dynamics/joints/FrictionJointDef" for FrictionJointDef
import "../../../../org/jbox2d/dynamics/joints/GearJointDef" for GearJointDef
import "../../../../org/jbox2d/dynamics/joints/PrismaticJoint" for PrismaticJoint
import "../../../../org/jbox2d/dynamics/joints/RevoluteJoint" for RevoluteJoint
import "../../../../org/jbox2d/dynamics/joints/WheelJoint" for WheelJoint
import "../../../../org/jbox2d/dynamics/joints/MouseJoint" for MouseJoint
import "../../../../org/jbox2d/dynamics/joints/MouseJointDef" for MouseJointDef
import "../../../../org/jbox2d/dynamics/joints/RevoluteJointDef" for RevoluteJointDef
import "./GDPhysicsPool" for GDPhysicsPool
import "./GDInstructionState" for GDInstructionState
import "./GDPhysicsContacts" for GDPhysicsContacts
import "./GDPhysicsJoints" for GDPhysicsJoints
import "./GDPhysicsJointSettings" for GDPhysicsJointSettings

class GDPhysicsWorld_Config is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPhysicsWorld_Config" }

  activationName { _activationName }
  activationName=(value) { _activationName = value }
  body { _body }
  body=(value) { _body = value }
  fixture { _fixture }
  fixture=(value) { _fixture = value }
  anchors { _anchors }
  anchors=(value) { _anchors = value }
  circle { _circle }
  circle=(value) { _circle = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  offsetX { _offsetX }
  offsetX=(value) { _offsetX = value }
  offsetY { _offsetY }
  offsetY=(value) { _offsetY = value }
  draggable { _draggable }
  draggable=(value) { _draggable = value }
  button { _button }
  button=(value) { _button = value }
  force { _force }
  force=(value) { _force = value }
  frequency { _frequency }
  frequency=(value) { _frequency = value }
  damping { _damping }
  damping=(value) { _damping = value }

  initZeroes_GDPhysicsWorld_Config() {
    _activationName = null
    _body = null
    _fixture = null
    _anchors = null
    _circle = false
    _width = 0.0
    _height = 0.0
    _offsetX = 0.0
    _offsetY = 0.0
    _draggable = false
    _button = null
    _force = 0.0
    _frequency = 0.0
    _damping = 0.0
  }
  initFields_GDPhysicsWorld_Config() {
            _activationName = ""
            _body = BodyDef.new()
            _fixture = FixtureDef.new()
            _anchors = HashMap.new()
            
            
            
            
            
            
            _button = "Left"
            
            
            
  }

  construct new() {
    initZeroes_GDPhysicsWorld_Config()
    super()
    initFields_GDPhysicsWorld_Config()
  }
}

class GDPhysicsWorld_Entry is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPhysicsWorld_Entry" }

  body { _body }
  body=(value) { _body = value }
  config { _config }
  config=(value) { _config = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  angle { _angle }
  angle=(value) { _angle = value }
  seen { _seen }
  seen=(value) { _seen = value }
  dragId { _dragId }
  dragId=(value) { _dragId = value }
  dragPointer { _dragPointer }
  dragPointer=(value) { _dragPointer = value }
  trackingContacts { _trackingContacts }
  trackingContacts=(value) { _trackingContacts = value }
  contacts { _contacts }
  contacts=(value) { _contacts = value }

  initZeroes_GDPhysicsWorld_Entry() {
    _body = null
    _config = null
    _x = 0
    _y = 0
    _angle = 0
    _seen = 0
    _dragId = 0
    _dragPointer = 0
    _trackingContacts = false
    _contacts = null
  }
  initFields_GDPhysicsWorld_Entry() {
            
            
            
            
            
            
            
            _dragPointer = GDInstructionState.NO_PHYSICS_POINTER
            
            _contacts = GDPhysicsContacts.new()
  }
        
        construct new(body, config, anyType) {
    initZeroes_GDPhysicsWorld_Entry()
        super()
        initFields_GDPhysicsWorld_Entry()
            _body = body
            _config = config
            _x = anyType.X()
            _y = anyType.Y()
            _angle = anyType.Angle()
        }
}

// collision filtering, while a bounded impulse follows the requested relative pose.
class GDPhysicsWorld_Drive is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPhysicsWorld_Drive" }

  offset { _offset }
  offset=(value) { _offset = value }
  angle { _angle }
  angle=(value) { _angle = value }
  force { _force }
  force=(value) { _force = value }
  torque { _torque }
  torque=(value) { _torque = value }
  correction { _correction }
  correction=(value) { _correction = value }

  initZeroes_GDPhysicsWorld_Drive() {
    _offset = null
    _angle = 0.0
    _force = 0.0
    _torque = 0.0
    _correction = 0.0
  }
  initFields_GDPhysicsWorld_Drive() {
            
            
            
            
            
  }
        
        construct new(data, scale) {
    initZeroes_GDPhysicsWorld_Drive()
        super()
        initFields_GDPhysicsWorld_Drive()
            _offset = Vec2.of((data.n(3) / scale), (data.n(4) / scale))
            _angle = ((data.n(5)) * Num.pi / 180)
            _force = JR.dmax(0, data.n(6))
            _torque = JR.dmax(0, data.n(7))
            _correction = ((JR.length(data.p(8)) == 0) ? 0.3 : JR.dmax(0, JR.dmin(1, data.n(8))))
        }
        

        step(joint, dt) {
            var a = joint.getBodyA()
            var b = joint.getBodyB()
            var target = a.getWorldPoint(_offset)
            var error = target.sub(b.getPosition())
            var desired = error.mulLocal((_correction / dt)).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity())
            var speed = desired.normalize()
            var arm = Vec2.cross(target.sub(a.getWorldCenter()), desired)
            var inverse = ((a.m_invMass + b.m_invMass) + ((arm * arm) * a.m_invI))
            if (((inverse > 0) && (speed > 0))) {
                var impulse = desired.mulLocal(JR.dmin((_force * dt), (speed / inverse)))
                b.applyLinearImpulse(impulse, b.getWorldCenter())
                a.applyLinearImpulse(impulse.negate(), target)
            }
            var angularInverse = (a.m_invI + b.m_invI)
            if ((angularInverse > 0)) {
                var delta = ((a.getAngle() + _angle) - b.getAngle())
                var required = ((((((delta * _correction) / dt) + a.getAngularVelocity()) - b.getAngularVelocity())) / angularInverse)
                var impulse = JR.dmax((-_torque * dt), JR.dmin((_torque * dt), required))
                b.applyAngularImpulse(impulse)
                a.applyAngularImpulse(-impulse)
            }
        }
}

