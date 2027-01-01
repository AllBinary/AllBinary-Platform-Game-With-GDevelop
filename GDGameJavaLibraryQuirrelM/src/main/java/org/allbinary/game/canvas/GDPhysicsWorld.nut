// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
::GDPhysicsWorld <- class(::JObject) {
    static jclassname = "GDPhysicsWorld";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    pool = null;
    world = null;
    fixed = null;
    bodies = null;
    contactQueries = null;
    joints = null;
    cameraTargets = null;
    templates = null;
    sequence = 0;
    scale = 0.0;
    rate = 0.0;
    frame = 0;
    drives = null;
    inverseStep = 0.0;

    function initFields_GDPhysicsWorld() {
        this.pool = ::GDPhysicsPool().jinit_GDPhysicsPool_0();
        this.world = ::World.withPool_2(::Vec2.of_2(0, ::jtofloat(9.8)), this.pool);
        this.fixed = this.world.createBody_1(::BodyDef().jinit_BodyDef_0());
        this.bodies = ::IdentityHashMap().jinit_IdentityHashMap_0();
        this.contactQueries = ::ArrayList().jinit_ArrayList_0();
        this.joints = ::HashMap().jinit_HashMap_0();
        this.cameraTargets = ::HashMap().jinit_HashMap_0();
        this.templates = ::HashMap().jinit_HashMap_0();
        ;
        this.scale = 100.0;
        this.rate = 1.0;
        ;
        this.drives = ::IdentityHashMap().jinit_IdentityHashMap_0();
        this.inverseStep = 60.0;
    }

    function jinit_GDPhysicsWorld_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPhysicsWorld();
        return this;
    }
    

    function followCamera_2(name, layer) {
        this.cameraTargets.put_2(name, layer);
    }
    

    function timeScale_0() {
        return this.rate;
    }
    

    function timeScale_1(rate) {
        if ((rate >= 0.0)) {
            this.rate = rate;
        }
    }
    

    function gravity_2(x, y) {
        this.world.setGravity_1(::Vec2.of_2(::jtofloat(x), ::jtofloat(y)));
        foreach (entry in ::jforeach(this.bodies.values_0())) {
            entry.body.setAwake_1(true);
        }
    }
    

    function ready_0() {
        return (this.frame > 0);
    }
    

    function restorePlacement_1(layer) {
        if (!this.bodies.containsKey_1(layer)) {
            return;
        }
        local entry = this.bodies.get_1(layer);
        local anyType = layer.gdObject;
        entry.x = anyType.X_0();
        entry.y = anyType.Y_0();
        entry.angle = anyType.Angle_0();
        entry.body.setTransform_2(this.center_1(anyType), ::jtofloat(::Math.toRadians_1(entry.angle)));
        entry.body.setLinearVelocity_1(::Vec2().jinit_Vec2_0());
        entry.body.setAngularVelocity_1(0);
        entry.body.setAwake_1(true);
    }
    

    function begin_3(scale, gravityX, gravityY) {
        this.cameraTargets.clear_0();
        if ((this.frame == 0)) {
            this.scale = ((scale > 0.0) ? ::jtofloat(scale) : 100);
            this.world.setGravity_1(::Vec2.of_2(::jtofloat(gravityX), ::jtofloat(gravityY)));
            this.world.setAutoClearForces_1(false);
        }
        this.frame += (this.frame != 2147483647 ? 1 : -4294967295);
    }
    

    function bind_24(layers, name, bodyType, shape, width, height, offsetX, offsetY, density, friction, restitution, gravityScale, linearDamping, angularDamping, fixedRotation, bullet, canSleep, category, mask, draggable, button, force, frequency, damping) {
        if (!this.templates.containsKey_1(name)) {
            local config = ::GDPhysicsWorld_Config().jinit_GDPhysicsWorld_Config_0();
            { let jso1 = config.body; jso1.type_ = (::jcall("Static", "equals_1", bodyType) ? ::BodyType.staticGet_STATIC() : (::jcall("Kinematic", "equals_1", bodyType) ? ::BodyType.staticGet_KINEMATIC() : ::BodyType.staticGet_DYNAMIC())) };
            config.body.bullet = bullet;
            config.body.fixedRotation = fixedRotation;
            config.body.allowSleep = canSleep;
            config.body.gravityScale = ::jtofloat(gravityScale);
            config.body.linearDamping = ::jtofloat(linearDamping);
            config.body.angularDamping = ::jtofloat(angularDamping);
            config.fixture.filter.categoryBits = category;
            config.fixture.filter.maskBits = mask;
            { let jso1 = config.fixture; jso1.density = ::jtofloat(::Math.max_2(0, density)) };
            { let jso1 = config.fixture; jso1.friction = ::jtofloat(::Math.max_2(0, friction)) };
            { let jso1 = config.fixture; jso1.restitution = ::jtofloat(::Math.max_2(0, restitution)) };
            config.circle = ::jcall("Circle", "equals_1", shape);
            config.width = width;
            config.height = height;
            config.offsetX = offsetX;
            config.offsetY = offsetY;
            config.draggable = draggable;
            config.button = button;
            config.force = force;
            config.frequency = frequency;
            config.damping = damping;
            this.templates.put_2(name, config);
        }
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if (layer.isDestroyed_0()) {
                continue;
            }
            local entry = this.attach_2(layer, name);
            local anyType = layer.gdObject;
            entry.seen = this.frame;
            if ((((entry.x != anyType.X_0()) || (entry.y != anyType.Y_0())) || (entry.angle != anyType.Angle_0()))) {
                entry.body.setTransform_2(this.center_1(anyType), ::jtofloat(::Math.toRadians_1(anyType.Angle_0())));
                entry.body.setAwake_1(true);
            }
        }
    }
    

    function configureActivation_2(anyType, behavior) {
        this.templates.get_1(anyType).activationName = behavior;
    }
    

    function anchor_4(anyType, point, x, y) {
        if ((this.frame == 1)) {
            this.templates.get_1(anyType).anchors.put_2(point, ::Vec2.of_2(::jtofloat(x), ::jtofloat(y)));
        }
    }
    

    function hasAnchor_2(layer, name) {
        return (this.bodies.containsKey_1(layer) && (((this.bodies.get_1(layer).config.anchors.containsKey_1(name) || ::jcall("Centre", "equalsIgnoreCase_1", name)) || ::jcall("Center", "equalsIgnoreCase_1", name))));
    }
    

    function anchorValue_3(layer, name, horizontal) {
        local entry = this.bodies.get_1(layer);
        local anyType = layer.gdObject;
        if (!entry.config.anchors.containsKey_1(name)) {
            return ((horizontal ? anyType.CenterX_0() : anyType.CenterY_0())).tofloat();
        }
        local point = entry.config.anchors.get_1(name);
        local local_ = this.point_2(((point.x * ::Math.abs_1(anyType.scaleX)) - ((anyType.width).tofloat() * 0.5)), ((point.y * ::Math.abs_1(anyType.scaleY)) - ((anyType.height).tofloat() * 0.5)));
        local worldPoint = entry.body.getWorldPoint_1(local_);
        return ::jtofloat(this.scale * ((horizontal ? worldPoint.x : worldPoint.y)));
    }
    

    function point_2(x, y) {
        return ::Vec2.of_2(::jtofloat(((this.scale != 0 ? x / this.scale : ::jfdiv(x, this.scale)))), ::jtofloat(((this.scale != 0 ? y / this.scale : ::jfdiv(y, this.scale)))));
    }
    

    function center_1(anyType) {
        return this.point_2(((anyType.X_0()).tofloat() + ((anyType.width).tofloat() * 0.5)), ((anyType.Y_0()).tofloat() + ((anyType.height).tofloat() * 0.5)));
    }
    

    function attach_2(layer, name) {
        if (this.bodies.containsKey_1(layer)) {
            return this.bodies.get_1(layer);
        }
        local config = this.templates.get_1(name);
        if ((config == null)) {
            throw ::IllegalStateException().jinit_IllegalStateException_1(("Missing Physics2 definition " + name));
        }
        local anyType = layer.gdObject;
        config.body.position.set_1(this.center_1(anyType));
        { let jso1 = config.body; jso1.angle = ::jtofloat(::Math.toRadians_1(anyType.Angle_0())) };
        local body = this.world.createBody_1(config.body);
        if (config.circle) {
            local circle = ::CircleShape().jinit_CircleShape_0();
            circle.m_p.set_1(this.point_2(config.offsetX, config.offsetY));
            local radius = ((config.width > 0) ? config.width : (((::jint(anyType.width + anyType.height))).tofloat() * 0.25));
            circle.m_radius = ::jtofloat(((this.scale != 0 ? ::Math.max_2(0.1, radius) / this.scale : ::jfdiv(::Math.max_2(0.1, radius), this.scale))));
            config.fixture.shape = circle;
        } else {
            local rectangle = ::PolygonShape().jinit_PolygonShape_0();
            local w = ((config.width > 0) ? config.width : anyType.width);
            local h = ((config.height > 0) ? config.height : anyType.height);
            rectangle.setAsOrientedBox_4(::jtofloat(((this.scale != 0 ? (::Math.max_2(0.1, w) * 0.5) / this.scale : ::jfdiv((::Math.max_2(0.1, w) * 0.5), this.scale)))), ::jtofloat(((this.scale != 0 ? (::Math.max_2(0.1, h) * 0.5) / this.scale : ::jfdiv((::Math.max_2(0.1, h) * 0.5), this.scale)))), this.point_2(config.offsetX, config.offsetY), 0);
            config.fixture.shape = rectangle;
        }
        body.createFixture_1(config.fixture);
        local entry = ::GDPhysicsWorld_Entry().jinit_GDPhysicsWorld_Entry_3(body, config, anyType);
        entry.seen = this.frame;
        this.bodies.put_2(layer, entry);
        return entry;
    }
    

    function connect_4(type_, first, second, data) {
        if ((first == second)) {
            return 0;
        }
        local a = this.body_1(first);
        local b = this.body_1(second);
        if (::jcall(type_, "equals_1", "Physics2::AddMotorJoint")) {
            local link = ::FrictionJointDef().jinit_FrictionJointDef_0();
            link.bodyA = a;
            link.bodyB = b;
            link.collideConnected = ::GDPhysicsJoints.enabled_1(data.p_1(9));
            local drive = ::GDPhysicsWorld_Drive().jinit_GDPhysicsWorld_Drive_2(data, this.scale);
            local handle = this.world.createJoint_1(link);
            this.drives.put_2(handle, drive);
            return this.add_1(handle);
        }
        return this.add_1(this.world.createJoint_1(::GDPhysicsJoints.create_5(type_, a, b, data, this.scale)));
    }
    

    function gear_1(data) {
        local first = this.joints.get_1(::jd2i(data.n_1(2)));
        local second = this.joints.get_1(::jd2i(data.n_1(3)));
        if ((((first == second) || !((::jinstanceof(first, "RevoluteJoint") || ::jinstanceof(first, "PrismaticJoint")))) || !((::jinstanceof(second, "RevoluteJoint") || ::jinstanceof(second, "PrismaticJoint"))))) {
            return 0;
        }
        local gear = ::GearJointDef().jinit_GearJointDef_0();
        gear.joint1 = first;
        gear.joint2 = second;
        gear.bodyA = first.getBodyB_0();
        gear.bodyB = second.getBodyB_0();
        gear.ratio = ((::jcall(data.p_1(4), "length_0") == 0) ? 1 : ::jtofloat(data.n_1(4)));
        gear.collideConnected = ::GDPhysicsJoints.enabled_1(data.p_1(5));
        return this.add_1(this.world.createJoint_1(gear));
    }
    

    function sleeping_1(layer) {
        return (this.bodies.containsKey_1(layer) && !this.body_1(layer).isAwake_0());
    }
    

    function firstJointBody_2(layer, id) {
        return ((this.joints.containsKey_1(id) && this.bodies.containsKey_1(layer)) && (this.joints.get_1(id).getBodyA_0() == this.body_1(layer)));
    }
    

    function changeGravityY_1(data) {
        this.gravity_2(this.world.getGravity_0().x, data.speedValue_2(this.world.getGravity_0().y, 2));
    }
    

    function jointValue_2(property, id) {
        local joint = this.joints.get_1(id);
        if (this.drives.containsKey_1(joint)) {
            local drive = this.drives.get_1(joint);
            if (::jcall("MotorJointOffsetX", "equals_1", property)) {
                return ::jtofloat(drive.offset.x * this.scale);
            }
            if (::jcall("MotorJointOffsetY", "equals_1", property)) {
                return ::jtofloat(drive.offset.y * this.scale);
            }
            if (::jcall("MotorJointAngularOffset", "equals_1", property)) {
                return ::Math.toDegrees_1(drive.angle);
            }
            if (::jcall("MotorJointMaxForce", "equals_1", property)) {
                return drive.force;
            }
            if (::jcall("MotorJointMaxTorque", "equals_1", property)) {
                return drive.torque;
            }
            if (::jcall("MotorJointCorrectionFactor", "equals_1", property)) {
                return drive.correction;
            }
            return 0.0;
        }
        return ::GDPhysicsJointSettings.read_5(this.joints, joint, property, this.scale, this.inverseStep);
    }
    

    function adjustJoint_2(type_, data) {
        local id = ::jd2i(data.n_1(2));
        if (!this.joints.containsKey_1(id)) {
            return;
        }
        local joint = this.joints.get_1(id);
        local property = ::jcall(type_, "substring_1", ::jcall("Physics2::", "length_0"));
        joint.getBodyA_0().setAwake_1(true);
        joint.getBodyB_0().setAwake_1(true);
        if (::jcall(property, "startsWith_1", "Enable")) {
            local enabled = ::GDPhysicsJoints.enabled_1(data.p_1(3));
            if (::jinstanceof(joint, "RevoluteJoint")) {
                if (::jcall(property, "equals_1", "EnableRevoluteJointLimits")) {
                    (joint).enableLimit_1(enabled);
                } else if (::jcall(property, "equals_1", "EnableRevoluteJointMotor")) {
                    (joint).enableMotor_1(enabled);
                }
            } else if (::jinstanceof(joint, "PrismaticJoint")) {
                if (::jcall(property, "equals_1", "EnablePrismaticJointLimits")) {
                    (joint).enableLimit_1(enabled);
                } else if (::jcall(property, "equals_1", "EnablePrismaticJointMotor")) {
                    (joint).enableMotor_1(enabled);
                }
            } else if ((::jinstanceof(joint, "WheelJoint") && ::jcall(property, "equals_1", "EnableWheelJointMotor"))) {
                (joint).enableMotor_1(enabled);
            }
        } else if ((::jcall(property, "equals_1", "RevoluteJointLimits") && ::jinstanceof(joint, "RevoluteJoint"))) {
            local lower = ::jtofloat(::Math.toRadians_1(data.n_1(3)));
            local upper = ::jtofloat(::Math.toRadians_1(data.n_1(4)));
            if ((lower <= upper)) {
                (joint).setLimits_2(lower, upper);
            }
        } else if ((::jcall(property, "equals_1", "PrismaticJointLimits") && ::jinstanceof(joint, "PrismaticJoint"))) {
            local lower = ::jtofloat((this.scale != 0 ? ::jtofloat(data.n_1(3)) / this.scale : ::jfdiv(::jtofloat(data.n_1(3)), this.scale)));
            local upper = ::jtofloat((this.scale != 0 ? ::jtofloat(data.n_1(4)) / this.scale : ::jfdiv(::jtofloat(data.n_1(4)), this.scale)));
            if ((lower <= upper)) {
                (joint).setLimits_2(lower, upper);
            }
        } else if (this.drives.containsKey_1(joint)) {
            local drive = this.drives.get_1(joint);
            if (::jcall(property, "equals_1", "MotorJointOffset")) {
                drive.offset.setXY_2(::jtofloat((this.scale != 0 ? ::jtofloat(data.n_1(3)) / this.scale : ::jfdiv(::jtofloat(data.n_1(3)), this.scale))), ::jtofloat((this.scale != 0 ? ::jtofloat(data.n_1(4)) / this.scale : ::jfdiv(::jtofloat(data.n_1(4)), this.scale))));
            } else {
                local value = ::jtofloat(data.speedValue_2(this.jointValue_2(property, id), 3));
                if ((::jcall(property, "equals_1", "MotorJointMaxForce") && (value >= 0.0))) {
                    drive.force = value;
                } else if ((::jcall(property, "equals_1", "MotorJointMaxTorque") && (value >= 0.0))) {
                    drive.torque = value;
                } else if (((::jcall(property, "equals_1", "MotorJointCorrectionFactor") && (value >= 0.0)) && (value <= 1.0))) {
                    drive.correction = value;
                } else if (::jcall(property, "equals_1", "MotorJointAngularOffset")) {
                    drive.angle = ::jtofloat(::Math.toRadians_1(value));
                }
            }
        } else {
            ::GDPhysicsJointSettings.update_4(joint, property, data.speedValue_2(this.jointValue_2(property, id), 3), this.scale);
        }
    }
    

    function add_1(joint) {
        local id = (++this.sequence == 2147483648 ? (this.sequence -= 4294967296) : this.sequence);
        this.joints.put_2(id, joint);
        joint.getBodyB_0().setAwake_1(true);
        return id;
    }
    

    function mouse_6(layer, x, y, force, frequency, damping) {
        local joint = ::MouseJointDef().jinit_MouseJointDef_0();
        joint.bodyA = this.fixed;
        joint.bodyB = this.attach_2(layer, layer.gdObject.name).body;
        joint.target.set_1(this.point_2(x, y));
        joint.maxForce = ::jtofloat(::Math.max_2(0, force));
        joint.frequencyHz = ((frequency > 0.0) ? ::jtofloat(frequency) : 1);
        joint.dampingRatio = ::jtofloat(::Math.max_2(0, damping));
        return this.add_1(this.world.createJoint_1(joint));
    }
    

    function target_3(id, x, y) {
        if (::jinstanceof(this.joints.get_1(id), "MouseJoint")) {
            (this.joints.get_1(id)).setTarget_1(this.point_2(x, y));
        }
    }
    

    function remove_1(id) {
        if (this.joints.containsKey_1(id)) {
            local joint = this.joints.remove_1(id);
            this.drives.remove_1(joint);
            this.world.destroyJoint_1(joint);
        }
    }
    

    function pivot_10(layer, x, y, limit, reference, lower, upper, motor, speed, torque) {
        local joint = ::RevoluteJointDef().jinit_RevoluteJointDef_0();
        joint.initialize_3(this.fixed, this.attach_2(layer, layer.gdObject.name).body, this.point_2(x, y));
        joint.referenceAngle = ::jtofloat(::Math.toRadians_1(reference));
        joint.enableLimit = limit;
        joint.lowerAngle = ::jtofloat(::Math.toRadians_1(lower));
        joint.upperAngle = ::jtofloat(::Math.toRadians_1(upper));
        joint.enableMotor = motor;
        joint.motorSpeed = ::jtofloat(::Math.toRadians_1(speed));
        joint.maxMotorTorque = ::jtofloat(torque);
        return this.add_1(this.world.createJoint_1(joint));
    }
    

    function reactionForce_1(id) {
        if (!this.joints.containsKey_1(id)) {
            return 0.0;
        }
        local force = ::Vec2().jinit_Vec2_0();
        this.joints.get_1(id).getReactionForce_2(60, force);
        return (::jcall(force, "length_0")).tofloat();
    }
    

    function body_1(layer) {
        return this.attach_2(layer, layer.gdObject.name).body;
    }
    

    function stationary_1(layer) {
        return (this.body_1(layer).getType_0() == ::BodyType.staticGet_STATIC());
    }
    

    function stationaryMode_1(layer) {
        this.body_1(layer).setType_1(::BodyType.staticGet_STATIC());
    }
    

    function fixedRotation_2(layer, fixed) {
        local body = this.body_1(layer);
        if ((body.isFixedRotation_0() != fixed)) {
            if (fixed) {
                body.setAngularVelocity_1(0);
            }
            body.setFixedRotation_1(fixed);
            body.setAwake_1(true);
        }
    }
    

    function resizeCircle_2(layer, diameter) {
        local entry = this.bodies.get_1(layer);
        if (((entry == null) || !entry.config.circle)) {
            return;
        }
        local circle = ::CircleShape().jinit_CircleShape_0();
        circle.m_p.set_1(this.point_2(entry.config.offsetX, entry.config.offsetY));
        circle.m_radius = ::jtofloat(((this.scale != 0 ? ::Math.max_2(0.1, ((diameter).tofloat() * 0.5)) / this.scale : ::jfdiv(::Math.max_2(0.1, ((diameter).tofloat() * 0.5)), this.scale))));
        entry.config.fixture.shape = circle;
        entry.body.destroyFixture_1(entry.body.getFixtureList_0());
        entry.body.createFixture_1(entry.config.fixture);
        entry.body.setTransform_2(this.center_1(layer.gdObject), entry.body.getAngle_0());
    }
    

    function velocity_2(layer, velocityX) {
        local v = this.body_1(layer).getLinearVelocity_0();
        return ::jtofloat(((velocityX ? v.x : v.y)) * this.scale);
    }
    

    function velocity_3(layer, x, y) {
        local body = this.body_1(layer);
        body.setLinearVelocity_1(this.point_2(x, y));
        body.setAwake_1(true);
    }
    

    function damping_1(layer) {
        return this.body_1(layer).getLinearDamping_0();
    }
    

    function damping_2(layer, value) {
        this.body_1(layer).setLinearDamping_1(::jtofloat(::Math.max_2(0, value)));
    }
    

    function torque_2(layer, value) {
        this.body_1(layer).applyTorque_1(::jtofloat(value));
    }
    

    function dragging_1(layer) {
        return (this.bodies.containsKey_1(layer) && (this.bodies.get_1(layer).dragId > 0));
    }
    

    function release_1(layer) {
        if (this.dragging_1(layer)) {
            local entry = this.bodies.get_1(layer);
            this.remove_1(entry.dragId);
            entry.dragId = 0;
        }
    }
    

    function dragButton_2(layer, name) {
        if (this.bodies.containsKey_1(layer)) {
            this.bodies.get_1(layer).config.button = name;
        }
    }
    

    function dragSetting_3(layer, property, value) {
        if (!this.bodies.containsKey_1(layer)) {
            return;
        }
        local config = this.bodies.get_1(layer).config;
        if (::jcall("SetMaxForce", "equals_1", property)) {
            config.force = value;
        }
        if (::jcall("SetFrequency", "equals_1", property)) {
            config.frequency = value;
        }
        if (::jcall("SetDamping", "equals_1", property)) {
            config.damping = value;
        }
    }
    

    function mass_1(layer) {
        if ((!this.bodies.containsKey_1(layer) && !this.templates.containsKey_1(layer.gdObject.name))) {
            return 0.0;
        }
        local body = this.body_1(layer);
        body.setAwake_1(true);
        return body.getMass_0();
    }
    

    function massCenter_2(layer, horizontal) {
        if ((!this.bodies.containsKey_1(layer) && !this.templates.containsKey_1(layer.gdObject.name))) {
            return ((horizontal ? layer.gdObject.CenterX_0() : layer.gdObject.CenterY_0())).tofloat();
        }
        local center = this.body_1(layer).getWorldCenter_0();
        return ::jtofloat(((horizontal ? center.x : center.y)) * this.scale);
    }
    

    function impulseToward_6(layer, magnitude, x, y, px, py) {
        local position = this.body_1(layer).getPosition_0();
        local angle = ::Math.atan2_2(((this.scale != 0 ? y / this.scale : ::jfdiv(y, this.scale)) - position.y), ((this.scale != 0 ? x / this.scale : ::jfdiv(x, this.scale)) - position.x));
        this.impulseAt_5(layer, (magnitude * ::Math.cos_1(angle)), (magnitude * ::Math.sin_1(angle)), px, py);
    }
    

    function impulseAt_5(layer, x, y, px, py) {
        this.body_1(layer).applyLinearImpulse_2(::Vec2.of_2(::jtofloat(x), ::jtofloat(y)), this.point_2(px, py));
    }
    

    function forceAt_5(layer, x, y, px, py) {
        this.body_1(layer).applyForce_2(::Vec2.of_2(::jtofloat(x), ::jtofloat(y)), this.point_2(px, py));
    }
    

    function dynamic_1(layer) {
        this.attach_2(layer, layer.gdObject.name).body.setType_1(::BodyType.staticGet_DYNAMIC());
    }
    

    function force_6(layer, strength, x, y, px, py) {
        local body = this.attach_2(layer, layer.gdObject.name).body;
        local direction = this.point_2(x, y).sub_1(body.getPosition_0());
        if ((direction.normalize_0() > 0.0)) {
            body.applyForce_2(direction.mulLocal_1(::jtofloat(strength)), this.point_2(px, py));
        }
    }
    

    // jquirrel overload: GDGameLayer ArrayList boolean
    function touching_3_jo1(layer, others, started) {
        foreach (other in ::jforeach(others)) {
            if (this.touching_3(layer, other, started)) {
                return true;
            }
        }
        return false;
    }
    

    // jquirrel overload: GDGameLayer GDGameLayer boolean
    function touching_3_jo2(layer, other, started) {
        if (!this.bodies.containsKey_1(layer)) {
            return false;
        }
        local entry = this.bodies.get_1(layer);
        if (!entry.trackingContacts) {
            entry.trackingContacts = true;
            entry.contacts.sample_1(entry.body);
        }
        return (this.bodies.containsKey_1(other) && entry.contacts.touching_2(this.bodies.get_1(other).body, started));
    }

    // Quirrel: Java overloads of touching_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function touching_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "GDGameLayer ArrayList boolean")) return this.touching_3_jo1(jarg0, jarg1, jarg2);
        return this.touching_3_jo2(jarg0, jarg1, jarg2);
    }
    

    function step_2(state, elapsed) {
        this.contactQueries.clear_0();
        local it = this.bodies.keySet_0().iterator_0();
        while (it.hasNext_0()) {
            local layer = it.next_0();
            local entry = this.bodies.get_1(layer);
            if (((entry.seen == this.frame) && !layer.isDestroyed_0())) {
                local anyType = layer.gdObject;
                local moved = ((((entry.x != anyType.X_0()) || (entry.y != anyType.Y_0()))) && (state.eventForces.speed_1(layer) > 0.0));
                if ((moved || (entry.angle != anyType.Angle_0()))) {
                    local position = (moved ? this.center_1(anyType) : entry.body.getPosition_0());
                    entry.body.setTransform_2(position, ::jtofloat(::Math.toRadians_1(anyType.Angle_0())));
                    entry.body.setAwake_1(true);
                }
            }
            if (((entry.seen != this.frame) || layer.isDestroyed_0())) {
                local joints = this.joints.values_0().iterator_0();
                while (joints.hasNext_0()) {
                    local joint = joints.next_0();
                    if (((joint.getBodyB_0() == entry.body) || (joint.getBodyA_0() == entry.body))) {
                        this.drives.remove_1(joint);
                        joints.remove_0();
                    }
                }
                this.world.destroyBody_1(entry.body);
                it.remove_0();
                continue;
            }
            local config = entry.config;
            if ((::jcall(config.activationName, "length_0") > 0)) {
                local active = state.enabled_2(layer, config.activationName);
                if ((entry.body.isActive_0() != active)) {
                    if (active) {
                        entry.body.setTransform_2(this.center_1(layer.gdObject), ::jtofloat(::Math.toRadians_1(layer.gdObject.Angle_0())));
                        entry.body.setAwake_1(true);
                    }
                    entry.body.setActive_1(active);
                }
                if (!active) {
                    if ((entry.dragId > 0)) {
                        this.remove_1(entry.dragId);
                        entry.dragId = 0;
                    }
                    entry.contacts.begin_1(entry.body);
                    continue;
                }
            }
            if (entry.trackingContacts) {
                this.contactQueries.add_1(entry);
            }
            if (!config.draggable) {
                continue;
            }
            if ((((entry.dragId == 0) && state.touchStarted) && state.pointerDown_1(config.button))) {
                entry.dragPointer = state.physicsPress_1(layer);
                if ((entry.dragPointer != ::GDInstructionState.staticGet_NO_PHYSICS_POINTER())) {
                    entry.dragId = this.mouse_6(layer, state.physicsPointer_4(layer, entry.dragPointer, true, true), state.physicsPointer_4(layer, entry.dragPointer, true, false), config.force, config.frequency, config.damping);
                }
            }
            if ((entry.dragId > 0)) {
                if ((state.pointerDown_1(config.button) && state.physicsHeld_1(entry.dragPointer))) {
                    this.target_3(entry.dragId, state.physicsPointer_4(layer, entry.dragPointer, false, true), state.physicsPointer_4(layer, entry.dragPointer, false, false));
                } else {
                    this.remove_1(entry.dragId);
                    entry.dragId = 0;
                }
            }
        }
        if ((elapsed <= 0)) {
            return;
        }
        if ((this.rate == 0.0)) {
            this.world.clearForces_0();
            return;
        }
        local seconds = ::jtofloat((((::Math.min_2(100, elapsed) * this.rate) / 1000)));
        foreach (entry in ::jforeach(this.contactQueries)) {
            entry.contacts.begin_1(entry.body);
        }
        local steps = ::Math.min_2(60, ::Math.max_2(1, ::jd2i(::Math.ceil_1(::jtofloat(seconds * 60.0)))));
        for (local frameIndex = 0; (frameIndex < steps); frameIndex++) {
            if (!::jcall(this.drives, "isEmpty_0")) {
                foreach (joint in ::jforeach(this.drives.keySet_0())) {
                    this.drives.get_1(joint).step_2(joint, ::jtofloat(::jfdiv(seconds, (::jtofloat(steps)).tofloat())));
                }
            }
            if ((seconds > 0.0)) {
                this.inverseStep = ::jtofloat((seconds != 0 ? (::jtofloat(steps)).tofloat() / seconds : ::jfdiv((::jtofloat(steps)).tofloat(), seconds)));
            }
            this.pool.step_4(this.world, ::jtofloat(::jfdiv(seconds, (::jtofloat(steps)).tofloat())), 8, 4);
            foreach (entry in ::jforeach(this.contactQueries)) {
                entry.contacts.sample_1(entry.body);
            }
        }
        this.world.clearForces_0();
        foreach (layer in ::jforeach(this.bodies.keySet_0())) {
            local entry = this.bodies.get_1(layer);
            if ((!entry.body.isActive_0() || (entry.body.getType_0() == ::BodyType.staticGet_STATIC()))) {
                continue;
            }
            local anyType = layer.gdObject;
            local position = entry.body.getPosition_0();
            entry.x = ::Math.round_1(::jtofloat(::jtofloat(position.x * this.scale) - ::jtofloat(::jtofloat(anyType.width) * ::jtofloat(0.5))));
            entry.y = ::Math.round_1(::jtofloat(::jtofloat(position.y * this.scale) - ::jtofloat(::jtofloat(anyType.height) * ::jtofloat(0.5))));
            entry.angle = ::jshort(::Math.round_1((::Math.toDegrees_1(entry.body.getAngle_0()) % (360.0).tofloat())));
            layer.setPosition_3(entry.x, entry.y, layer.getZP_0());
            if ((entry.angle != anyType.Angle_0())) {
                anyType.setAngle_2(entry.angle, layer);
            }
            layer.updateGDObject_1(elapsed);
            entry.angle = anyType.Angle_0();
        }
        foreach (camera in ::jforeach(this.cameraTargets.keySet_0())) {
            local target = this.cameraTargets.get_1(camera);
            if ((this.bodies.containsKey_1(target) && !target.isDestroyed_0())) {
                local focus = target.gdObject;
                local util = ::GDUtil.getInstance_0();
                state.centerWorldView_3(camera, ::jint(::jint(focus.X_0() + (focus.width / 2)) - (util.SceneWindowWidth_0() / 2)), ::jint(::jint(focus.Y_0() + (focus.height / 2)) - (util.SceneWindowHeight_0() / 2)));
            }
        }
        this.cameraTargets.clear_0();
    }
}

::GDPhysicsWorld_Config <- class(::JObject) {
    static jclassname = "GDPhysicsWorld_Config";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    activationName = null;
    body = null;
    fixture = null;
    anchors = null;
    circle = false;
    width = 0.0;
    height = 0.0;
    offsetX = 0.0;
    offsetY = 0.0;
    draggable = false;
    button = null;
    force = 0.0;
    frequency = 0.0;
    damping = 0.0;

    function initFields_GDPhysicsWorld_Config() {
            this.activationName = "";
            this.body = ::BodyDef().jinit_BodyDef_0();
            this.fixture = ::FixtureDef().jinit_FixtureDef_0();
            this.anchors = ::HashMap().jinit_HashMap_0();
            ;
            ;
            ;
            ;
            ;
            ;
            this.button = "Left";
            ;
            ;
            ;
    }

    function jinit_GDPhysicsWorld_Config_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPhysicsWorld_Config();
        return this;
    }
}

::GDPhysicsWorld_Entry <- class(::JObject) {
    static jclassname = "GDPhysicsWorld_Entry";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    body = null;
    config = null;
    x = 0;
    y = 0;
    angle = 0;
    seen = 0;
    dragId = 0;
    dragPointer = 0;
    trackingContacts = false;
    contacts = null;

    function initFields_GDPhysicsWorld_Entry() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            this.dragPointer = ::GDInstructionState.staticGet_NO_PHYSICS_POINTER();
            ;
            this.contacts = ::GDPhysicsContacts().jinit_GDPhysicsContacts_0();
    }
        

        function jinit_GDPhysicsWorld_Entry_3(body, config, anyType) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDPhysicsWorld_Entry();
            this.body = body;
            this.config = config;
            this.x = anyType.X_0();
            this.y = anyType.Y_0();
            this.angle = anyType.Angle_0();
            return this;
        }
}

// collision filtering, while a bounded impulse follows the requested relative pose.
::GDPhysicsWorld_Drive <- class(::JObject) {
    static jclassname = "GDPhysicsWorld_Drive";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    offset = null;
    angle = 0.0;
    force = 0.0;
    torque = 0.0;
    correction = 0.0;

    function initFields_GDPhysicsWorld_Drive() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDPhysicsWorld_Drive_2(data, scale) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDPhysicsWorld_Drive();
            this.offset = ::Vec2.of_2(::jtofloat((scale != 0 ? ::jtofloat(data.n_1(3)) / scale : ::jfdiv(::jtofloat(data.n_1(3)), scale))), ::jtofloat((scale != 0 ? ::jtofloat(data.n_1(4)) / scale : ::jfdiv(::jtofloat(data.n_1(4)), scale))));
            this.angle = ::jtofloat(::Math.toRadians_1(data.n_1(5)));
            this.force = ::jtofloat(::Math.max_2(0, data.n_1(6)));
            this.torque = ::jtofloat(::Math.max_2(0, data.n_1(7)));
            this.correction = ((::jcall(data.p_1(8), "length_0") == 0) ? ::jtofloat(0.3) : ::jtofloat(::Math.max_2(0, ::Math.min_2(1, data.n_1(8)))));
            return this;
        }
        

        function step_2(joint, dt) {
            local a = joint.getBodyA_0();
            local b = joint.getBodyB_0();
            local target = a.getWorldPoint_1(this.offset);
            local error_ = target.sub_1(b.getPosition_0());
            local desired = error_.mulLocal_1(::jtofloat((dt != 0 ? this.correction / dt : ::jfdiv(this.correction, dt)))).addLocal_1(a.getLinearVelocityFromWorldPoint_1(target)).subLocal_1(b.getLinearVelocity_0());
            local speed = desired.normalize_0();
            local arm = ::Vec2.cross_2(target.sub_1(a.getWorldCenter_0()), desired);
            local inverse = ::jtofloat(::jtofloat(a.m_invMass + b.m_invMass) + ::jtofloat(::jtofloat(arm * arm) * a.m_invI));
            if (((inverse > 0.0) && (speed > 0.0))) {
                local impulse = desired.mulLocal_1(::Math.min_2((this.force * dt), ::jtofloat((inverse != 0 ? speed / inverse : ::jfdiv(speed, inverse)))));
                b.applyLinearImpulse_2(impulse, b.getWorldCenter_0());
                a.applyLinearImpulse_2(impulse.negate_0(), target);
            }
            local angularInverse = ::jtofloat(a.m_invI + b.m_invI);
            if ((angularInverse > 0.0)) {
                local delta = ((a.getAngle_0() + this.angle) - b.getAngle_0());
                local required = ::jtofloat((angularInverse != 0 ? (::jtofloat(::jtofloat(::jtofloat((dt != 0 ? ::jtofloat(delta * this.correction) / dt : ::jfdiv(::jtofloat(delta * this.correction), dt))) + a.getAngularVelocity_0()) - b.getAngularVelocity_0())) / angularInverse : ::jfdiv((::jtofloat(::jtofloat(::jtofloat((dt != 0 ? ::jtofloat(delta * this.correction) / dt : ::jfdiv(::jtofloat(delta * this.correction), dt))) + a.getAngularVelocity_0()) - b.getAngularVelocity_0())), angularInverse)));
                local impulse = ::Math.max_2(::jtofloat(-this.torque * dt), ::Math.min_2(::jtofloat(this.torque * dt), required));
                b.applyAngularImpulse_1(impulse);
                a.applyAngularImpulse_1(-impulse);
            }
        }
}


