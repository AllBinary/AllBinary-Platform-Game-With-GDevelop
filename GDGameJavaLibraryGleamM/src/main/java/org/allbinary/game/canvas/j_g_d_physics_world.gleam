// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class()]
}

// class GDPhysicsWorld

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pool", jr.new("GDPhysicsPool", []))
    jr.set_field(this, "world", jr.new("World", [jr.new("Vec2", [jr.JInt(0), jr.JFloat(9.8)]), jr.get_field(this, "pool")]))
    jr.set_field(this, "fixed", jr.call(jr.get_field(this, "world"), "createBody_1", [jr.new("BodyDef", [])]))
    jr.set_field(this, "bodies", jr.new("IdentityHashMap", []))
    jr.set_field(this, "contactQueries", jr.new("ArrayList", []))
    jr.set_field(this, "joints", jr.new("HashMap", []))
    jr.set_field(this, "cameraTargets", jr.new("HashMap", []))
    jr.set_field(this, "templates", jr.new("HashMap", []))
    jr.set_field(this, "scale", jr.as_f(jr.JFloat(100.0)))
    jr.set_field(this, "rate", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "drives", jr.new("IdentityHashMap", []))
    jr.set_field(this, "inverseStep", jr.as_f(jr.JFloat(60.0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__followcamera(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_layer] = jargs
        jr.call(jr.get_field(this, "cameraTargets"), "put_2", [l_name, l_layer])
    jr.JNull
}

fn c1_m13__timescale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "rate"))
}

fn c1_m14__timescale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rate] = jargs
    let l_rate = jr.as_d(l_rate)
        case jr.truth(jr.ge(l_rate, jr.JDouble(0.0))) {
            True -> {
            jr.set_field(this, "rate", jr.as_d(l_rate))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m15__gravity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        jr.call(jr.get_field(this, "world"), "setGravity_1", [jr.new("Vec2", [jr.to_f(l_x), jr.to_f(l_y)])])
        jr.for_each_simple(jr.call(jr.get_field(this, "bodies"), "values_0", []), fn(l_entry) { {
            jr.call(jr.get_field(l_entry, "body"), "setAwake_1", [jr.JBool(True)])
            Nil
        } })
    jr.JNull
}

fn c1_m19__ready(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.gt(jr.get_field(this, "frame"), jr.JInt(0))
}

fn c1_m20__restoreplacement(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_entry = jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer])
            let l_any_type = jr.get_field(l_layer, "gdObject")
            jr.set_field(l_entry, "x", jr.call(l_any_type, "X_0", []))
            jr.set_field(l_entry, "y", jr.call(l_any_type, "Y_0", []))
            jr.set_field(l_entry, "angle", jr.call(l_any_type, "Angle_0", []))
            jr.call(jr.get_field(l_entry, "body"), "setTransform_2", [jr.call(this, "center_1", [l_any_type]), jr.to_f(jr.call_static("Math", "toRadians_1", [jr.get_field(l_entry, "angle")]))])
            jr.call(jr.get_field(l_entry, "body"), "setLinearVelocity_1", [jr.new("Vec2", [])])
            jr.call(jr.get_field(l_entry, "body"), "setAngularVelocity_1", [jr.JInt(0)])
            jr.call(jr.get_field(l_entry, "body"), "setAwake_1", [jr.JBool(True)])
        jr.JNull
    })
}

fn c1_m21__begin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scale, l_gravity_x, l_gravity_y] = jargs
    let l_scale = jr.as_d(l_scale)
    let l_gravity_x = jr.as_d(l_gravity_x)
    let l_gravity_y = jr.as_d(l_gravity_y)
        jr.call(jr.get_field(this, "cameraTargets"), "clear_0", [])
        case jr.truth(jr.eq(jr.get_field(this, "frame"), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "scale", jr.as_f(case jr.truth(jr.gt(l_scale, jr.JDouble(0.0))) { True -> jr.to_f(l_scale) False -> jr.JInt(100) }))
            jr.call(jr.get_field(this, "world"), "setGravity_1", [jr.new("Vec2", [jr.to_f(l_gravity_x), jr.to_f(l_gravity_y)])])
            jr.call(jr.get_field(this, "world"), "setAutoClearForces_1", [jr.JBool(False)])
            Nil
        }
            False -> Nil
        }
        jr.incr(fn() { jr.get_field(this, "frame") }, fn(jv) { jr.set_field(this, "frame", jv) }, 1, True)
    jr.JNull
}

fn c1_m22__bind(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_name, l_body_type, l_shape, l_width, l_height, l_offset_x, l_offset_y, l_density, l_friction, l_restitution, l_gravity_scale, l_linear_damping, l_angular_damping, l_fixed_rotation, l_bullet, l_can_sleep, l_category, l_mask, l_draggable, l_button, l_force, l_frequency, l_damping] = jargs
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
    let l_offset_x = jr.as_d(l_offset_x)
    let l_offset_y = jr.as_d(l_offset_y)
    let l_density = jr.as_d(l_density)
    let l_friction = jr.as_d(l_friction)
    let l_restitution = jr.as_d(l_restitution)
    let l_gravity_scale = jr.as_d(l_gravity_scale)
    let l_linear_damping = jr.as_d(l_linear_damping)
    let l_angular_damping = jr.as_d(l_angular_damping)
    let l_category = jr.as_i(l_category)
    let l_mask = jr.as_i(l_mask)
    let l_force = jr.as_d(l_force)
    let l_frequency = jr.as_d(l_frequency)
    let l_damping = jr.as_d(l_damping)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "templates"), "containsKey_1", [l_name]))) {
            True -> {
            let l_config = jr.new("GDPhysicsWorld$Config", [])
            jr.set_field(jr.get_field(l_config, "body"), "type", case jr.truth(jr.call(jr.JStr("Static"), "equals_1", [l_body_type])) { True -> jr.get_static("BodyType", "STATIC") False -> case jr.truth(jr.call(jr.JStr("Kinematic"), "equals_1", [l_body_type])) { True -> jr.get_static("BodyType", "KINEMATIC") False -> jr.get_static("BodyType", "DYNAMIC") } })
            jr.set_field(jr.get_field(l_config, "body"), "bullet", l_bullet)
            jr.set_field(jr.get_field(l_config, "body"), "fixedRotation", l_fixed_rotation)
            jr.set_field(jr.get_field(l_config, "body"), "allowSleep", l_can_sleep)
            jr.set_field(jr.get_field(l_config, "body"), "gravityScale", jr.to_f(l_gravity_scale))
            jr.set_field(jr.get_field(l_config, "body"), "linearDamping", jr.to_f(l_linear_damping))
            jr.set_field(jr.get_field(l_config, "body"), "angularDamping", jr.to_f(l_angular_damping))
            jr.set_field(jr.get_field(jr.get_field(l_config, "fixture"), "filter"), "categoryBits", l_category)
            jr.set_field(jr.get_field(jr.get_field(l_config, "fixture"), "filter"), "maskBits", l_mask)
            jr.set_field(jr.get_field(l_config, "fixture"), "density", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), l_density])))
            jr.set_field(jr.get_field(l_config, "fixture"), "friction", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), l_friction])))
            jr.set_field(jr.get_field(l_config, "fixture"), "restitution", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), l_restitution])))
            jr.set_field(l_config, "circle", jr.call(jr.JStr("Circle"), "equals_1", [l_shape]))
            jr.set_field(l_config, "width", l_width)
            jr.set_field(l_config, "height", l_height)
            jr.set_field(l_config, "offsetX", l_offset_x)
            jr.set_field(l_config, "offsetY", l_offset_y)
            jr.set_field(l_config, "draggable", l_draggable)
            jr.set_field(l_config, "button", l_button)
            jr.set_field(l_config, "force", l_force)
            jr.set_field(l_config, "frequency", l_frequency)
            jr.set_field(l_config, "damping", l_damping)
            jr.call(jr.get_field(this, "templates"), "put_2", [l_name, l_config])
            Nil
        }
            False -> Nil
        }
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_entry = jr.call(this, "attach_2", [l_layer, l_name])
            let l_any_type = jr.get_field(l_layer, "gdObject")
            jr.set_field(l_entry, "seen", jr.get_field(this, "frame"))
            case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.get_field(l_entry, "x"), jr.call(l_any_type, "X_0", []))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_entry, "y"), jr.call(l_any_type, "Y_0", [])) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_entry, "angle"), jr.call(l_any_type, "Angle_0", [])) }) {
                True -> {
                jr.call(jr.get_field(l_entry, "body"), "setTransform_2", [jr.call(this, "center_1", [l_any_type]), jr.to_f(jr.call_static("Math", "toRadians_1", [jr.call(l_any_type, "Angle_0", [])]))])
                jr.call(jr.get_field(l_entry, "body"), "setAwake_1", [jr.JBool(True)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m23__configureactivation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_behavior] = jargs
        jr.set_field(jr.call(jr.get_field(this, "templates"), "get_1", [l_any_type]), "activationName", l_behavior)
    jr.JNull
}

fn c1_m24__anchor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_point, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        case jr.truth(jr.eq(jr.get_field(this, "frame"), jr.JInt(1))) {
            True -> {
            jr.call(jr.get_field(jr.call(jr.get_field(this, "templates"), "get_1", [l_any_type]), "anchors"), "put_2", [l_point, jr.new("Vec2", [jr.to_f(l_x), jr.to_f(l_y)])])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m25__hasanchor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
    case jr.truth(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer])) { True -> case jr.truth(case jr.truth(jr.call(jr.get_field(jr.get_field(jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer]), "config"), "anchors"), "containsKey_1", [l_name])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("Centre"), "equalsIgnoreCase_1", [l_name]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("Center"), "equalsIgnoreCase_1", [l_name]) } False -> jr.JBool(False) }
}

fn c1_m26__anchorvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name, l_horizontal] = jargs
    jr.method(fn() {
            let l_entry = jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer])
            let l_any_type = jr.get_field(l_layer, "gdObject")
            case jr.truth(jr.not(jr.call(jr.get_field(jr.get_field(l_entry, "config"), "anchors"), "containsKey_1", [l_name]))) {
            True -> {
            jr.ret(jr.as_d(jr.to_d(case jr.truth(l_horizontal) { True -> jr.call(l_any_type, "CenterX_0", []) False -> jr.call(l_any_type, "CenterY_0", []) })))
            Nil
        }
            False -> Nil
        }
            let l_point = jr.call(jr.get_field(jr.get_field(l_entry, "config"), "anchors"), "get_1", [l_name])
            let l_local = jr.call(this, "point_2", [jr.sub(jr.mul(jr.get_field(l_point, "x"), jr.call_static("Math", "abs_1", [jr.get_field(l_any_type, "scaleX")])), jr.mul(jr.to_d(jr.get_field(l_any_type, "width")), jr.JDouble(0.5))), jr.sub(jr.mul(jr.get_field(l_point, "y"), jr.call_static("Math", "abs_1", [jr.get_field(l_any_type, "scaleY")])), jr.mul(jr.to_d(jr.get_field(l_any_type, "height")), jr.JDouble(0.5)))])
            let l_world_point = jr.call(jr.get_field(l_entry, "body"), "getWorldPoint_1", [l_local])
            jr.ret(jr.as_d(jr.mul(jr.get_field(this, "scale"), case jr.truth(l_horizontal) { True -> jr.get_field(l_world_point, "x") False -> jr.get_field(l_world_point, "y") })))
        jr.JNull
    })
}

fn c1_m27__point(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    jr.new("Vec2", [jr.to_f(jr.div(l_x, jr.to_d(jr.get_field(this, "scale")))), jr.to_f(jr.div(l_y, jr.to_d(jr.get_field(this, "scale"))))])
}

fn c1_m28__center(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type] = jargs
    jr.call(this, "point_2", [jr.add(jr.to_d(jr.call(l_any_type, "X_0", [])), jr.mul(jr.to_d(jr.get_field(l_any_type, "width")), jr.JDouble(0.5))), jr.add(jr.to_d(jr.call(l_any_type, "Y_0", [])), jr.mul(jr.to_d(jr.get_field(l_any_type, "height")), jr.JDouble(0.5)))])
}

fn c1_m29__attach(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer])) {
            True -> {
            jr.ret(jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer]))
            Nil
        }
            False -> Nil
        }
            let l_config = jr.call(jr.get_field(this, "templates"), "get_1", [l_name])
            case jr.truth(jr.eq(l_config, jr.JNull)) {
            True -> {
            jr.throw(jr.new("IllegalStateException", [jr.concat(jr.JStr("Missing Physics2 definition "), l_name)]))
            Nil
        }
            False -> Nil
        }
            let l_any_type = jr.get_field(l_layer, "gdObject")
            jr.call(jr.get_field(jr.get_field(l_config, "body"), "position"), "set_1", [jr.call(this, "center_1", [l_any_type])])
            jr.set_field(jr.get_field(l_config, "body"), "angle", jr.to_f(jr.call_static("Math", "toRadians_1", [jr.call(l_any_type, "Angle_0", [])])))
            let l_body = jr.call(jr.get_field(this, "world"), "createBody_1", [jr.get_field(l_config, "body")])
            case jr.truth(jr.get_field(l_config, "circle")) {
            True -> {
            let l_circle = jr.new("CircleShape", [])
            jr.call(jr.get_field(l_circle, "m_p"), "set_1", [jr.call(this, "point_2", [jr.get_field(l_config, "offsetX"), jr.get_field(l_config, "offsetY")])])
            let l_radius = jr.as_d(case jr.truth(jr.gt(jr.get_field(l_config, "width"), jr.JInt(0))) { True -> jr.get_field(l_config, "width") False -> jr.mul(jr.to_d(jr.add(jr.get_field(l_any_type, "width"), jr.get_field(l_any_type, "height"))), jr.JDouble(0.25)) })
            jr.set_field(l_circle, "m_radius", jr.to_f(jr.div(jr.call_static("Math", "max_2", [jr.JDouble(0.1), l_radius]), jr.get_field(this, "scale"))))
            jr.set_field(jr.get_field(l_config, "fixture"), "shape", l_circle)
            Nil
        }
            False -> {
            let l_rectangle = jr.new("PolygonShape", [])
            let l_w = jr.as_d(case jr.truth(jr.gt(jr.get_field(l_config, "width"), jr.JInt(0))) { True -> jr.get_field(l_config, "width") False -> jr.get_field(l_any_type, "width") })
            let l_h = jr.as_d(case jr.truth(jr.gt(jr.get_field(l_config, "height"), jr.JInt(0))) { True -> jr.get_field(l_config, "height") False -> jr.get_field(l_any_type, "height") })
            jr.call(l_rectangle, "setAsBox_4", [jr.to_f(jr.div(jr.mul(jr.call_static("Math", "max_2", [jr.JDouble(0.1), l_w]), jr.JDouble(0.5)), jr.get_field(this, "scale"))), jr.to_f(jr.div(jr.mul(jr.call_static("Math", "max_2", [jr.JDouble(0.1), l_h]), jr.JDouble(0.5)), jr.get_field(this, "scale"))), jr.call(this, "point_2", [jr.get_field(l_config, "offsetX"), jr.get_field(l_config, "offsetY")]), jr.JInt(0)])
            jr.set_field(jr.get_field(l_config, "fixture"), "shape", l_rectangle)
            Nil
        }
        }
            jr.call(l_body, "createFixture_1", [jr.get_field(l_config, "fixture")])
            let l_entry = jr.new("GDPhysicsWorld$Entry", [l_body, l_config, l_any_type])
            jr.set_field(l_entry, "seen", jr.get_field(this, "frame"))
            jr.call(jr.get_field(this, "bodies"), "put_2", [l_layer, l_entry])
            jr.ret(l_entry)
        jr.JNull
    })
}

fn c1_m32__connect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_first, l_second, l_data] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_first, l_second)) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            let l_a = jr.call(this, "body_1", [l_first])
            let l_b = jr.call(this, "body_1", [l_second])
            case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("Physics2::AddMotorJoint")])) {
            True -> {
            let l_link = jr.new("FrictionJointDef", [])
            jr.set_field(l_link, "bodyA", l_a)
            jr.set_field(l_link, "bodyB", l_b)
            jr.set_field(l_link, "collideConnected", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(9)])]))
            let l_drive = jr.new("GDPhysicsWorld$Drive", [l_data, jr.get_field(this, "scale")])
            let l_handle = jr.call(jr.get_field(this, "world"), "createJoint_1", [l_link])
            jr.call(jr.get_field(this, "drives"), "put_2", [l_handle, l_drive])
            jr.ret(jr.as_i(jr.call(this, "add_1", [l_handle])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.call(this, "add_1", [jr.call(jr.get_field(this, "world"), "createJoint_1", [jr.call_static("GDPhysicsJoints", "create_5", [l_type, l_a, l_b, l_data, jr.get_field(this, "scale")])])])))
        jr.JNull
    })
}

fn c1_m33__gear(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data] = jargs
    jr.method(fn() {
            let l_first = jr.call(jr.get_field(this, "joints"), "get_1", [jr.to_i(jr.call(l_data, "n_1", [jr.JInt(2)]))])
            let l_second = jr.call(jr.get_field(this, "joints"), "get_1", [jr.to_i(jr.call(l_data, "n_1", [jr.JInt(3)]))])
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_first, l_second)) { True -> jr.JBool(True) False -> jr.not(case jr.truth(jr.instance_of(l_first, "RevoluteJoint")) { True -> jr.JBool(True) False -> jr.instance_of(l_first, "PrismaticJoint") }) }) { True -> jr.JBool(True) False -> jr.not(case jr.truth(jr.instance_of(l_second, "RevoluteJoint")) { True -> jr.JBool(True) False -> jr.instance_of(l_second, "PrismaticJoint") }) }) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            let l_gear = jr.new("GearJointDef", [])
            jr.set_field(l_gear, "joint1", l_first)
            jr.set_field(l_gear, "joint2", l_second)
            jr.set_field(l_gear, "bodyA", jr.call(l_first, "getBodyB_0", []))
            jr.set_field(l_gear, "bodyB", jr.call(l_second, "getBodyB_0", []))
            jr.set_field(l_gear, "ratio", case jr.truth(jr.call(jr.call(l_data, "p_1", [jr.JInt(4)]), "isEmpty_0", [])) { True -> jr.JInt(1) False -> jr.to_f(jr.call(l_data, "n_1", [jr.JInt(4)])) })
            jr.set_field(l_gear, "collideConnected", jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(5)])]))
            jr.ret(jr.as_i(jr.call(this, "add_1", [jr.call(jr.get_field(this, "world"), "createJoint_1", [l_gear])])))
        jr.JNull
    })
}

fn c1_m35__sleeping(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    case jr.truth(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer])) { True -> jr.not(jr.call(jr.call(this, "body_1", [l_layer]), "isAwake_0", [])) False -> jr.JBool(False) }
}

fn c1_m36__firstjointbody(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_id] = jargs
    let l_id = jr.as_i(l_id)
    case jr.truth(case jr.truth(jr.call(jr.get_field(this, "joints"), "containsKey_1", [l_id])) { True -> jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer]) False -> jr.JBool(False) }) { True -> jr.eq(jr.call(jr.call(jr.get_field(this, "joints"), "get_1", [l_id]), "getBodyA_0", []), jr.call(this, "body_1", [l_layer])) False -> jr.JBool(False) }
}

fn c1_m37__changegravityy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data] = jargs
        jr.call(this, "gravity_2", [jr.get_field(jr.call(jr.get_field(this, "world"), "getGravity_0", []), "x"), jr.call(l_data, "speedValue_2", [jr.get_field(jr.call(jr.get_field(this, "world"), "getGravity_0", []), "y"), jr.JInt(2)])])
    jr.JNull
}

fn c1_m38__jointvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_property, l_id] = jargs
    let l_id = jr.as_i(l_id)
    jr.method(fn() {
            let l_joint = jr.call(jr.get_field(this, "joints"), "get_1", [l_id])
            case jr.truth(jr.call(jr.get_field(this, "drives"), "containsKey_1", [l_joint])) {
            True -> {
            let l_drive = jr.call(jr.get_field(this, "drives"), "get_1", [l_joint])
            {
            jr.switch(l_property, [
            #(False, [jr.JStr("MotorJointOffsetX")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.get_field(l_drive, "offset"), "x"), jr.get_field(this, "scale"))))
                Nil
            }),
            #(False, [jr.JStr("MotorJointOffsetY")], fn() {
                    jr.ret(jr.as_d(jr.mul(jr.get_field(jr.get_field(l_drive, "offset"), "y"), jr.get_field(this, "scale"))))
                Nil
            }),
            #(False, [jr.JStr("MotorJointAngularOffset")], fn() {
                    jr.ret(jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.get_field(l_drive, "angle")])))
                Nil
            }),
            #(False, [jr.JStr("MotorJointMaxForce")], fn() {
                    jr.ret(jr.as_d(jr.get_field(l_drive, "force")))
                Nil
            }),
            #(False, [jr.JStr("MotorJointMaxTorque")], fn() {
                    jr.ret(jr.as_d(jr.get_field(l_drive, "torque")))
                Nil
            }),
            #(False, [jr.JStr("MotorJointCorrectionFactor")], fn() {
                    jr.ret(jr.as_d(jr.get_field(l_drive, "correction")))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_d(jr.JDouble(0.0)))
                Nil
            })])
            Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.call_static("GDPhysicsJointSettings", "read_5", [jr.get_field(this, "joints"), l_joint, l_property, jr.get_field(this, "scale"), jr.get_field(this, "inverseStep")])))
        jr.JNull
    })
}

fn c1_m39__adjustjoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_data] = jargs
    jr.method(fn() {
            let l_id = jr.as_i(jr.to_i(jr.call(l_data, "n_1", [jr.JInt(2)])))
            case jr.truth(jr.not(jr.call(jr.get_field(this, "joints"), "containsKey_1", [l_id]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_joint = jr.call(jr.get_field(this, "joints"), "get_1", [l_id])
            let l_property = jr.call(l_type, "substring_1", [jr.call(jr.JStr("Physics2::"), "length_0", [])])
            jr.call(jr.call(l_joint, "getBodyA_0", []), "setAwake_1", [jr.JBool(True)])
            jr.call(jr.call(l_joint, "getBodyB_0", []), "setAwake_1", [jr.JBool(True)])
            case jr.truth(jr.call(l_property, "startsWith_1", [jr.JStr("Enable")])) {
            True -> {
            let l_enabled = jr.call_static("GDPhysicsJoints", "enabled_1", [jr.call(l_data, "p_1", [jr.JInt(3)])])
            case jr.truth(jr.instance_of(l_joint, "RevoluteJoint")) {
                True -> {
                case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("EnableRevoluteJointLimits")])) {
                    True -> {
                    jr.call(l_joint, "enableLimit_1", [l_enabled])
                    Nil
                }
                    False -> case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("EnableRevoluteJointMotor")])) {
                    True -> {
                    jr.call(l_joint, "enableMotor_1", [l_enabled])
                    Nil
                }
                    False -> Nil
                }
                }
                Nil
            }
                False -> case jr.truth(jr.instance_of(l_joint, "PrismaticJoint")) {
                True -> {
                case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("EnablePrismaticJointLimits")])) {
                    True -> {
                    jr.call(l_joint, "enableLimit_1", [l_enabled])
                    Nil
                }
                    False -> case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("EnablePrismaticJointMotor")])) {
                    True -> {
                    jr.call(l_joint, "enableMotor_1", [l_enabled])
                    Nil
                }
                    False -> Nil
                }
                }
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.instance_of(l_joint, "WheelJoint")) { True -> jr.call(l_property, "equals_1", [jr.JStr("EnableWheelJointMotor")]) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_joint, "enableMotor_1", [l_enabled])
                Nil
            }
                False -> Nil
            }
            }
            }
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("RevoluteJointLimits")])) { True -> jr.instance_of(l_joint, "RevoluteJoint") False -> jr.JBool(False) }) {
            True -> {
            let l_lower = jr.as_f(jr.to_f(jr.call_static("Math", "toRadians_1", [jr.call(l_data, "n_1", [jr.JInt(3)])])))
            let l_upper = jr.as_f(jr.to_f(jr.call_static("Math", "toRadians_1", [jr.call(l_data, "n_1", [jr.JInt(4)])])))
            case jr.truth(jr.le(l_lower, l_upper)) {
                True -> {
                jr.call(l_joint, "setLimits_2", [l_lower, l_upper])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("PrismaticJointLimits")])) { True -> jr.instance_of(l_joint, "PrismaticJoint") False -> jr.JBool(False) }) {
            True -> {
            let l_lower = jr.as_f(jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(3)])), jr.get_field(this, "scale")))
            let l_upper = jr.as_f(jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(4)])), jr.get_field(this, "scale")))
            case jr.truth(jr.le(l_lower, l_upper)) {
                True -> {
                jr.call(l_joint, "setLimits_2", [l_lower, l_upper])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> case jr.truth(jr.call(jr.get_field(this, "drives"), "containsKey_1", [l_joint])) {
            True -> {
            let l_drive = jr.call(jr.get_field(this, "drives"), "get_1", [l_joint])
            case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MotorJointOffset")])) {
                True -> {
                jr.call(jr.get_field(l_drive, "offset"), "set_2", [jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(3)])), jr.get_field(this, "scale")), jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(4)])), jr.get_field(this, "scale"))])
                Nil
            }
                False -> {
                let l_value = jr.as_f(jr.to_f(jr.call(l_data, "speedValue_2", [jr.call(this, "jointValue_2", [l_property, l_id]), jr.JInt(3)])))
                case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MotorJointMaxForce")])) { True -> jr.ge(l_value, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set_field(l_drive, "force", l_value)
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MotorJointMaxTorque")])) { True -> jr.ge(l_value, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set_field(l_drive, "torque", l_value)
                    Nil
                }
                    False -> case jr.truth(case jr.truth(case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MotorJointCorrectionFactor")])) { True -> jr.ge(l_value, jr.JFloat(0.0)) False -> jr.JBool(False) }) { True -> jr.le(l_value, jr.JFloat(1.0)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set_field(l_drive, "correction", l_value)
                    Nil
                }
                    False -> case jr.truth(jr.call(l_property, "equals_1", [jr.JStr("MotorJointAngularOffset")])) {
                    True -> {
                    jr.set_field(l_drive, "angle", jr.to_f(jr.call_static("Math", "toRadians_1", [l_value])))
                    Nil
                }
                    False -> Nil
                }
                }
                }
                }
                Nil
            }
            }
            Nil
        }
            False -> {
            jr.call_static("GDPhysicsJointSettings", "update_4", [l_joint, l_property, jr.call(l_data, "speedValue_2", [jr.call(this, "jointValue_2", [l_property, l_id]), jr.JInt(3)]), jr.get_field(this, "scale")])
            Nil
        }
        }
        }
        }
        }
        jr.JNull
    })
}

fn c1_m40__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_joint] = jargs
        let l_id = jr.as_i(jr.incr(fn() { jr.get_field(this, "sequence") }, fn(jv) { jr.set_field(this, "sequence", jv) }, 1, False))
        jr.call(jr.get_field(this, "joints"), "put_2", [l_id, l_joint])
        jr.call(jr.call(l_joint, "getBodyB_0", []), "setAwake_1", [jr.JBool(True)])
    jr.as_i(l_id)
}

fn c1_m41__mouse(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y, l_force, l_frequency, l_damping] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_force = jr.as_d(l_force)
    let l_frequency = jr.as_d(l_frequency)
    let l_damping = jr.as_d(l_damping)
        let l_joint = jr.new("MouseJointDef", [])
        jr.set_field(l_joint, "bodyA", jr.get_field(this, "fixed"))
        jr.set_field(l_joint, "bodyB", jr.get_field(jr.call(this, "attach_2", [l_layer, jr.get_field(jr.get_field(l_layer, "gdObject"), "name")]), "body"))
        jr.call(jr.get_field(l_joint, "target"), "set_1", [jr.call(this, "point_2", [l_x, l_y])])
        jr.set_field(l_joint, "maxForce", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), l_force])))
        jr.set_field(l_joint, "frequencyHz", case jr.truth(jr.gt(l_frequency, jr.JDouble(0.0))) { True -> jr.to_f(l_frequency) False -> jr.JInt(1) })
        jr.set_field(l_joint, "dampingRatio", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), l_damping])))
    jr.as_i(jr.call(this, "add_1", [jr.call(jr.get_field(this, "world"), "createJoint_1", [l_joint])]))
}

fn c1_m42__target(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_x, l_y] = jargs
    let l_id = jr.as_i(l_id)
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        case jr.truth(jr.instance_of(jr.call(jr.get_field(this, "joints"), "get_1", [l_id]), "MouseJoint")) {
            True -> {
            jr.call(jr.call(jr.get_field(this, "joints"), "get_1", [l_id]), "setTarget_1", [jr.call(this, "point_2", [l_x, l_y])])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m43__remove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    let l_id = jr.as_i(l_id)
        case jr.truth(jr.call(jr.get_field(this, "joints"), "containsKey_1", [l_id])) {
            True -> {
            let l_joint = jr.call(jr.get_field(this, "joints"), "remove_1", [l_id])
            jr.call(jr.get_field(this, "drives"), "remove_1", [l_joint])
            jr.call(jr.get_field(this, "world"), "destroyJoint_1", [l_joint])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m44__pivot(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y, l_limit, l_reference, l_lower, l_upper, l_motor, l_speed, l_torque] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_reference = jr.as_d(l_reference)
    let l_lower = jr.as_d(l_lower)
    let l_upper = jr.as_d(l_upper)
    let l_speed = jr.as_d(l_speed)
    let l_torque = jr.as_d(l_torque)
        let l_joint = jr.new("RevoluteJointDef", [])
        jr.call(l_joint, "initialize_3", [jr.get_field(this, "fixed"), jr.get_field(jr.call(this, "attach_2", [l_layer, jr.get_field(jr.get_field(l_layer, "gdObject"), "name")]), "body"), jr.call(this, "point_2", [l_x, l_y])])
        jr.set_field(l_joint, "referenceAngle", jr.to_f(jr.call_static("Math", "toRadians_1", [l_reference])))
        jr.set_field(l_joint, "enableLimit", l_limit)
        jr.set_field(l_joint, "lowerAngle", jr.to_f(jr.call_static("Math", "toRadians_1", [l_lower])))
        jr.set_field(l_joint, "upperAngle", jr.to_f(jr.call_static("Math", "toRadians_1", [l_upper])))
        jr.set_field(l_joint, "enableMotor", l_motor)
        jr.set_field(l_joint, "motorSpeed", jr.to_f(jr.call_static("Math", "toRadians_1", [l_speed])))
        jr.set_field(l_joint, "maxMotorTorque", jr.to_f(l_torque))
    jr.as_i(jr.call(this, "add_1", [jr.call(jr.get_field(this, "world"), "createJoint_1", [l_joint])]))
}

fn c1_m45__reactionforce(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    let l_id = jr.as_i(l_id)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "joints"), "containsKey_1", [l_id]))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_force = jr.new("Vec2", [])
            jr.call(jr.call(jr.get_field(this, "joints"), "get_1", [l_id]), "getReactionForce_2", [jr.JInt(60), l_force])
            jr.ret(jr.as_d(jr.to_d(jr.call(l_force, "length_0", []))))
        jr.JNull
    })
}

fn c1_m46__body(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.get_field(jr.call(this, "attach_2", [l_layer, jr.get_field(jr.get_field(l_layer, "gdObject"), "name")]), "body")
}

fn c1_m47__stationary(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.eq(jr.call(jr.call(this, "body_1", [l_layer]), "getType_0", []), jr.get_static("BodyType", "STATIC"))
}

fn c1_m48__stationarymode(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.call(jr.call(this, "body_1", [l_layer]), "setType_1", [jr.get_static("BodyType", "STATIC")])
    jr.JNull
}

fn c1_m49__fixedrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_fixed] = jargs
        let l_body = jr.call(this, "body_1", [l_layer])
        case jr.truth(jr.ne(jr.call(l_body, "isFixedRotation_0", []), l_fixed)) {
            True -> {
            case jr.truth(l_fixed) {
                True -> {
                jr.call(l_body, "setAngularVelocity_1", [jr.JInt(0)])
                Nil
            }
                False -> Nil
            }
            jr.call(l_body, "setFixedRotation_1", [l_fixed])
            jr.call(l_body, "setAwake_1", [jr.JBool(True)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m50__resizecircle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_diameter] = jargs
    let l_diameter = jr.as_i(l_diameter)
    jr.method(fn() {
            let l_entry = jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer])
            case jr.truth(case jr.truth(jr.eq(l_entry, jr.JNull)) { True -> jr.JBool(True) False -> jr.not(jr.get_field(jr.get_field(l_entry, "config"), "circle")) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_circle = jr.new("CircleShape", [])
            jr.call(jr.get_field(l_circle, "m_p"), "set_1", [jr.call(this, "point_2", [jr.get_field(jr.get_field(l_entry, "config"), "offsetX"), jr.get_field(jr.get_field(l_entry, "config"), "offsetY")])])
            jr.set_field(l_circle, "m_radius", jr.to_f(jr.div(jr.call_static("Math", "max_2", [jr.JDouble(0.1), jr.mul(jr.to_d(l_diameter), jr.JDouble(0.5))]), jr.get_field(this, "scale"))))
            jr.set_field(jr.get_field(jr.get_field(l_entry, "config"), "fixture"), "shape", l_circle)
            jr.call(jr.get_field(l_entry, "body"), "destroyFixture_1", [jr.call(jr.get_field(l_entry, "body"), "getFixtureList_0", [])])
            jr.call(jr.get_field(l_entry, "body"), "createFixture_1", [jr.get_field(jr.get_field(l_entry, "config"), "fixture")])
            jr.call(jr.get_field(l_entry, "body"), "setTransform_2", [jr.call(this, "center_1", [jr.get_field(l_layer, "gdObject")]), jr.call(jr.get_field(l_entry, "body"), "getAngle_0", [])])
        jr.JNull
    })
}

fn c1_m51__velocity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_velocity_x] = jargs
        let l_v = jr.call(jr.call(this, "body_1", [l_layer]), "getLinearVelocity_0", [])
    jr.as_d(jr.mul(case jr.truth(l_velocity_x) { True -> jr.get_field(l_v, "x") False -> jr.get_field(l_v, "y") }, jr.get_field(this, "scale")))
}

fn c1_m52__velocity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        let l_body = jr.call(this, "body_1", [l_layer])
        jr.call(l_body, "setLinearVelocity_1", [jr.call(this, "point_2", [l_x, l_y])])
        jr.call(l_body, "setAwake_1", [jr.JBool(True)])
    jr.JNull
}

fn c1_m53__damping(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.as_d(jr.call(jr.call(this, "body_1", [l_layer]), "getLinearDamping_0", []))
}

fn c1_m54__damping(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    let l_value = jr.as_d(l_value)
        jr.call(jr.call(this, "body_1", [l_layer]), "setLinearDamping_1", [jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), l_value]))])
    jr.JNull
}

fn c1_m55__torque(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    let l_value = jr.as_d(l_value)
        jr.call(jr.call(this, "body_1", [l_layer]), "applyTorque_1", [jr.to_f(l_value)])
    jr.JNull
}

fn c1_m56__dragging(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    case jr.truth(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer])) { True -> jr.gt(jr.get_field(jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer]), "dragId"), jr.JInt(0)) False -> jr.JBool(False) }
}

fn c1_m57__release(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.call(this, "dragging_1", [l_layer])) {
            True -> {
            let l_entry = jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer])
            jr.call(this, "remove_1", [jr.get_field(l_entry, "dragId")])
            jr.set_field(l_entry, "dragId", jr.JInt(0))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m58__dragbutton(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_name] = jargs
        case jr.truth(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer])) {
            True -> {
            jr.set_field(jr.get_field(jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer]), "config"), "button", l_name)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m59__dragsetting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_property, l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_config = jr.get_field(jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer]), "config")
            case jr.truth(jr.call(jr.JStr("SetMaxForce"), "equals_1", [l_property])) {
            True -> {
            jr.set_field(l_config, "force", l_value)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("SetFrequency"), "equals_1", [l_property])) {
            True -> {
            jr.set_field(l_config, "frequency", l_value)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.JStr("SetDamping"), "equals_1", [l_property])) {
            True -> {
            jr.set_field(l_config, "damping", l_value)
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m60__mass(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer]))) { True -> jr.not(jr.call(jr.get_field(this, "templates"), "containsKey_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "name")])) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_body = jr.call(this, "body_1", [l_layer])
            jr.call(l_body, "setAwake_1", [jr.JBool(True)])
            jr.ret(jr.as_d(jr.call(l_body, "getMass_0", [])))
        jr.JNull
    })
}

fn c1_m61__masscenter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_horizontal] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer]))) { True -> jr.not(jr.call(jr.get_field(this, "templates"), "containsKey_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "name")])) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_d(jr.to_d(case jr.truth(l_horizontal) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", []) False -> jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", []) })))
            Nil
        }
            False -> Nil
        }
            let l_center = jr.call(jr.call(this, "body_1", [l_layer]), "getWorldCenter_0", [])
            jr.ret(jr.as_d(jr.mul(case jr.truth(l_horizontal) { True -> jr.get_field(l_center, "x") False -> jr.get_field(l_center, "y") }, jr.get_field(this, "scale"))))
        jr.JNull
    })
}

fn c1_m62__impulsetoward(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_magnitude, l_x, l_y, l_px, l_py] = jargs
    let l_magnitude = jr.as_d(l_magnitude)
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_px = jr.as_d(l_px)
    let l_py = jr.as_d(l_py)
        let l_position = jr.call(jr.call(this, "body_1", [l_layer]), "getPosition_0", [])
        let l_angle = jr.as_d(jr.call_static("Math", "atan2_2", [jr.sub(jr.div(l_y, jr.to_d(jr.get_field(this, "scale"))), jr.get_field(l_position, "y")), jr.sub(jr.div(l_x, jr.to_d(jr.get_field(this, "scale"))), jr.get_field(l_position, "x"))]))
        jr.call(this, "impulseAt_5", [l_layer, jr.mul(l_magnitude, jr.call_static("Math", "cos_1", [l_angle])), jr.mul(l_magnitude, jr.call_static("Math", "sin_1", [l_angle])), l_px, l_py])
    jr.JNull
}

fn c1_m63__impulseat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y, l_px, l_py] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_px = jr.as_d(l_px)
    let l_py = jr.as_d(l_py)
        jr.call(jr.call(this, "body_1", [l_layer]), "applyLinearImpulse_2", [jr.new("Vec2", [jr.to_f(l_x), jr.to_f(l_y)]), jr.call(this, "point_2", [l_px, l_py])])
    jr.JNull
}

fn c1_m64__forceat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y, l_px, l_py] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_px = jr.as_d(l_px)
    let l_py = jr.as_d(l_py)
        jr.call(jr.call(this, "body_1", [l_layer]), "applyForce_2", [jr.new("Vec2", [jr.to_f(l_x), jr.to_f(l_y)]), jr.call(this, "point_2", [l_px, l_py])])
    jr.JNull
}

fn c1_m65__dynamic(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.call(jr.get_field(jr.call(this, "attach_2", [l_layer, jr.get_field(jr.get_field(l_layer, "gdObject"), "name")]), "body"), "setType_1", [jr.get_static("BodyType", "DYNAMIC")])
    jr.JNull
}

fn c1_m66__force(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_strength, l_x, l_y, l_px, l_py] = jargs
    let l_strength = jr.as_d(l_strength)
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_px = jr.as_d(l_px)
    let l_py = jr.as_d(l_py)
        let l_body = jr.get_field(jr.call(this, "attach_2", [l_layer, jr.get_field(jr.get_field(l_layer, "gdObject"), "name")]), "body")
        let l_direction = jr.call(jr.call(this, "point_2", [l_x, l_y]), "sub_1", [jr.call(l_body, "getPosition_0", [])])
        case jr.truth(jr.gt(jr.call(l_direction, "normalize_0", []), jr.JInt(0))) {
            True -> {
            jr.call(l_body, "applyForce_2", [jr.call(l_direction, "mulLocal_1", [jr.to_f(l_strength)]), jr.call(this, "point_2", [l_px, l_py])])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m67__touching(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_others, l_started] = jargs
    jr.method(fn() {
            jr.for_each_simple(l_others, fn(l_other) { {
            case jr.truth(jr.call(this, "touching_3", [l_layer, l_other, l_started])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m68__touching(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_other, l_started] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_entry = jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer])
            case jr.truth(jr.not(jr.get_field(l_entry, "trackingContacts"))) {
            True -> {
            jr.set_field(l_entry, "trackingContacts", jr.JBool(True))
            jr.call(jr.get_field(l_entry, "contacts"), "sample_1", [jr.get_field(l_entry, "body")])
            Nil
        }
            False -> Nil
        }
            jr.ret(case jr.truth(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_other])) { True -> jr.call(jr.get_field(l_entry, "contacts"), "touching_2", [jr.get_field(jr.call(jr.get_field(this, "bodies"), "get_1", [l_other]), "body"), l_started]) False -> jr.JBool(False) })
        jr.JNull
    })
}

fn c1_m69__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_elapsed] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    jr.method(fn() {
            jr.call(jr.get_field(this, "contactQueries"), "clear_0", [])
            let l_it = jr.call(jr.call(jr.get_field(this, "bodies"), "keySet_0", []), "iterator_0", [])
            jr.while_loop("", fn() { jr.call(l_it, "hasNext_0", []) }, fn() {
            let l_layer = jr.call(l_it, "next_0", [])
            let l_entry = jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer])
            case jr.truth(case jr.truth(jr.eq(jr.get_field(l_entry, "seen"), jr.get_field(this, "frame"))) { True -> jr.not(jr.call(l_layer, "isDestroyed_0", [])) False -> jr.JBool(False) }) {
                True -> {
                let l_any_type = jr.get_field(l_layer, "gdObject")
                let l_moved = case jr.truth(case jr.truth(jr.ne(jr.get_field(l_entry, "x"), jr.call(l_any_type, "X_0", []))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_entry, "y"), jr.call(l_any_type, "Y_0", [])) }) { True -> jr.gt(jr.call(jr.get_field(l_state, "eventForces"), "speed_1", [l_layer]), jr.JDouble(0.0)) False -> jr.JBool(False) }
                case jr.truth(case jr.truth(l_moved) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(l_entry, "angle"), jr.call(l_any_type, "Angle_0", [])) }) {
                    True -> {
                    let l_position = case jr.truth(l_moved) { True -> jr.call(this, "center_1", [l_any_type]) False -> jr.call(jr.get_field(l_entry, "body"), "getPosition_0", []) }
                    jr.call(jr.get_field(l_entry, "body"), "setTransform_2", [l_position, jr.to_f(jr.call_static("Math", "toRadians_1", [jr.call(l_any_type, "Angle_0", [])]))])
                    jr.call(jr.get_field(l_entry, "body"), "setAwake_1", [jr.JBool(True)])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.ne(jr.get_field(l_entry, "seen"), jr.get_field(this, "frame"))) { True -> jr.JBool(True) False -> jr.call(l_layer, "isDestroyed_0", []) }) {
                True -> {
                let l_joints = jr.call(jr.call(jr.get_field(this, "joints"), "values_0", []), "iterator_0", [])
                jr.while_simple(fn() { jr.call(l_joints, "hasNext_0", []) }, fn() {
                    let l_joint = jr.call(l_joints, "next_0", [])
                    case jr.truth(case jr.truth(jr.eq(jr.call(l_joint, "getBodyB_0", []), jr.get_field(l_entry, "body"))) { True -> jr.JBool(True) False -> jr.eq(jr.call(l_joint, "getBodyA_0", []), jr.get_field(l_entry, "body")) }) {
                        True -> {
                        jr.call(jr.get_field(this, "drives"), "remove_1", [l_joint])
                        jr.call(l_joints, "remove_0", [])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                })
                jr.call(jr.get_field(this, "world"), "destroyBody_1", [jr.get_field(l_entry, "body")])
                jr.call(l_it, "remove_0", [])
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_config = jr.get_field(l_entry, "config")
            case jr.truth(jr.not(jr.call(jr.get_field(l_config, "activationName"), "isEmpty_0", []))) {
                True -> {
                let l_active = jr.call(l_state, "enabled_2", [l_layer, jr.get_field(l_config, "activationName")])
                case jr.truth(jr.ne(jr.call(jr.get_field(l_entry, "body"), "isActive_0", []), l_active)) {
                    True -> {
                    case jr.truth(l_active) {
                        True -> {
                        jr.call(jr.get_field(l_entry, "body"), "setTransform_2", [jr.call(this, "center_1", [jr.get_field(l_layer, "gdObject")]), jr.to_f(jr.call_static("Math", "toRadians_1", [jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", [])]))])
                        jr.call(jr.get_field(l_entry, "body"), "setAwake_1", [jr.JBool(True)])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(jr.get_field(l_entry, "body"), "setActive_1", [l_active])
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.not(l_active)) {
                    True -> {
                    case jr.truth(jr.gt(jr.get_field(l_entry, "dragId"), jr.JInt(0))) {
                        True -> {
                        jr.call(this, "remove_1", [jr.get_field(l_entry, "dragId")])
                        jr.set_field(l_entry, "dragId", jr.JInt(0))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(jr.get_field(l_entry, "contacts"), "begin_1", [jr.get_field(l_entry, "body")])
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.get_field(l_entry, "trackingContacts")) {
                True -> {
                jr.call(jr.get_field(this, "contactQueries"), "add_1", [l_entry])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.get_field(l_config, "draggable"))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(l_entry, "dragId"), jr.JInt(0))) { True -> jr.get_field(l_state, "touchStarted") False -> jr.JBool(False) }) { True -> jr.call(l_state, "pointerDown_1", [jr.get_field(l_config, "button")]) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(l_entry, "dragPointer", jr.call(l_state, "physicsPress_1", [l_layer]))
                case jr.truth(jr.ne(jr.get_field(l_entry, "dragPointer"), jr.get_static("GDInstructionState", "NO_PHYSICS_POINTER"))) {
                    True -> {
                    jr.set_field(l_entry, "dragId", jr.call(this, "mouse_6", [l_layer, jr.call(l_state, "physicsPointer_4", [l_layer, jr.get_field(l_entry, "dragPointer"), jr.JBool(True), jr.JBool(True)]), jr.call(l_state, "physicsPointer_4", [l_layer, jr.get_field(l_entry, "dragPointer"), jr.JBool(True), jr.JBool(False)]), jr.get_field(l_config, "force"), jr.get_field(l_config, "frequency"), jr.get_field(l_config, "damping")]))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.gt(jr.get_field(l_entry, "dragId"), jr.JInt(0))) {
                True -> {
                case jr.truth(case jr.truth(jr.call(l_state, "pointerDown_1", [jr.get_field(l_config, "button")])) { True -> jr.call(l_state, "physicsHeld_1", [jr.get_field(l_entry, "dragPointer")]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(this, "target_3", [jr.get_field(l_entry, "dragId"), jr.call(l_state, "physicsPointer_4", [l_layer, jr.get_field(l_entry, "dragPointer"), jr.JBool(False), jr.JBool(True)]), jr.call(l_state, "physicsPointer_4", [l_layer, jr.get_field(l_entry, "dragPointer"), jr.JBool(False), jr.JBool(False)])])
                    Nil
                }
                    False -> {
                    jr.call(this, "remove_1", [jr.get_field(l_entry, "dragId")])
                    jr.set_field(l_entry, "dragId", jr.JInt(0))
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            Nil
        })
            case jr.truth(jr.le(l_elapsed, jr.JLong(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get_field(this, "rate"), jr.JDouble(0.0))) {
            True -> {
            jr.call(jr.get_field(this, "world"), "clearForces_0", [])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_seconds = jr.as_f(jr.to_f(jr.div(jr.mul(jr.call_static("Math", "min_2", [jr.JInt(100), l_elapsed]), jr.get_field(this, "rate")), jr.JInt(1000))))
            jr.for_each_simple(jr.get_field(this, "contactQueries"), fn(l_entry) { {
            jr.call(jr.get_field(l_entry, "contacts"), "begin_1", [jr.get_field(l_entry, "body")])
            Nil
        } })
            let l_steps = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(60), jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "ceil_1", [jr.mul(l_seconds, jr.JFloat(60.0))]))])]))
            {
            let l_frame_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_frame_index), l_steps) }, fn() { jr.incr(fn() { jr.get(l_frame_index) }, fn(jv) { jr.set(l_frame_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "drives"), "isEmpty_0", []))) {
                True -> {
                jr.for_each_simple(jr.call(jr.get_field(this, "drives"), "keySet_0", []), fn(l_joint) { {
                    jr.call(jr.call(jr.get_field(this, "drives"), "get_1", [l_joint]), "step_2", [l_joint, jr.div(l_seconds, jr.to_f(l_steps))])
                    Nil
                } })
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.gt(l_seconds, jr.JFloat(0.0))) {
                True -> {
                jr.set_field(this, "inverseStep", jr.as_f(jr.div(jr.to_f(l_steps), l_seconds)))
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "pool"), "step_4", [jr.get_field(this, "world"), jr.div(l_seconds, jr.to_f(l_steps)), jr.JInt(8), jr.JInt(4)])
            jr.for_each_simple(jr.get_field(this, "contactQueries"), fn(l_entry) { {
                jr.call(jr.get_field(l_entry, "contacts"), "sample_1", [jr.get_field(l_entry, "body")])
                Nil
            } })
            Nil
        })
            Nil
        }
            jr.call(jr.get_field(this, "world"), "clearForces_0", [])
            jr.for_each("", jr.call(jr.get_field(this, "bodies"), "keySet_0", []), fn(l_layer) { {
            let l_entry = jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer])
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(l_entry, "body"), "isActive_0", []))) { True -> jr.JBool(True) False -> jr.eq(jr.call(jr.get_field(l_entry, "body"), "getType_0", []), jr.get_static("BodyType", "STATIC")) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_any_type = jr.get_field(l_layer, "gdObject")
            let l_position = jr.call(jr.get_field(l_entry, "body"), "getPosition_0", [])
            jr.set_field(l_entry, "x", jr.call_static("Math", "round_1", [jr.sub(jr.mul(jr.get_field(l_position, "x"), jr.get_field(this, "scale")), jr.mul(jr.to_f(jr.get_field(l_any_type, "width")), jr.JFloat(0.5)))]))
            jr.set_field(l_entry, "y", jr.call_static("Math", "round_1", [jr.sub(jr.mul(jr.get_field(l_position, "y"), jr.get_field(this, "scale")), jr.mul(jr.to_f(jr.get_field(l_any_type, "height")), jr.JFloat(0.5)))]))
            jr.set_field(l_entry, "angle", jr.to_s(jr.call_static("Math", "round_1", [jr.rem(jr.call_static("Math", "toDegrees_1", [jr.call(jr.get_field(l_entry, "body"), "getAngle_0", [])]), jr.JDouble(360.0))])))
            jr.call(l_layer, "setPosition_3", [jr.get_field(l_entry, "x"), jr.get_field(l_entry, "y"), jr.call(l_layer, "getZP_0", [])])
            case jr.truth(jr.ne(jr.get_field(l_entry, "angle"), jr.call(l_any_type, "Angle_0", []))) {
                True -> {
                jr.call(l_any_type, "setAngle_2", [jr.get_field(l_entry, "angle"), l_layer])
                Nil
            }
                False -> Nil
            }
            jr.call(l_layer, "updateGDObject_1", [l_elapsed])
            jr.set_field(l_entry, "angle", jr.call(l_any_type, "Angle_0", []))
            Nil
        } })
            jr.for_each_simple(jr.call(jr.get_field(this, "cameraTargets"), "keySet_0", []), fn(l_camera) { {
            let l_target = jr.call(jr.get_field(this, "cameraTargets"), "get_1", [l_camera])
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_target])) { True -> jr.not(jr.call(l_target, "isDestroyed_0", [])) False -> jr.JBool(False) }) {
                True -> {
                let l_focus = jr.get_field(l_target, "gdObject")
                let l_util = jr.call_static("GDUtil", "getInstance_0", [])
                jr.call(l_state, "centerWorldView_3", [l_camera, jr.sub(jr.add(jr.call(l_focus, "X_0", []), jr.div(jr.get_field(l_focus, "width"), jr.JInt(2))), jr.div(jr.call(l_util, "SceneWindowWidth_0", []), jr.JInt(2))), jr.sub(jr.add(jr.call(l_focus, "Y_0", []), jr.div(jr.get_field(l_focus, "height"), jr.JInt(2))), jr.div(jr.call(l_util, "SceneWindowHeight_0", []), jr.JInt(2)))])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.call(jr.get_field(this, "cameraTargets"), "clear_0", [])
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPhysicsWorld",
        "org.allbinary.game.canvas.GDPhysicsWorld",
        "Object",
        [],
        False,
        [#("pool", jr.JNull), #("world", jr.JNull), #("fixed", jr.JNull), #("bodies", jr.JNull), #("contactQueries", jr.JNull), #("joints", jr.JNull), #("cameraTargets", jr.JNull), #("templates", jr.JNull), #("sequence", jr.JInt(0)), #("scale", jr.JFloat(0.0)), #("rate", jr.JDouble(0.0)), #("frame", jr.JInt(0)), #("drives", jr.JNull), #("inverseStep", jr.JFloat(0.0))],
        [],
        [
            jr.Method("followCamera_2", ["String", "GDGameLayer"], False, c1_m8__followcamera), 
            jr.Method("timeScale_0", [], False, c1_m13__timescale), 
            jr.Method("timeScale_1", ["double"], False, c1_m14__timescale), 
            jr.Method("gravity_2", ["double", "double"], False, c1_m15__gravity), 
            jr.Method("ready_0", [], False, c1_m19__ready), 
            jr.Method("restorePlacement_1", ["GDGameLayer"], False, c1_m20__restoreplacement), 
            jr.Method("begin_3", ["double", "double", "double"], False, c1_m21__begin), 
            jr.Method("bind_24", ["BasicArrayList", "String", "String", "String", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "boolean", "boolean", "boolean", "int", "int", "boolean", "String", "double", "double", "double"], False, c1_m22__bind), 
            jr.Method("configureActivation_2", ["String", "String"], False, c1_m23__configureactivation), 
            jr.Method("anchor_4", ["String", "String", "double", "double"], False, c1_m24__anchor), 
            jr.Method("hasAnchor_2", ["GDGameLayer", "String"], False, c1_m25__hasanchor), 
            jr.Method("anchorValue_3", ["GDGameLayer", "String", "boolean"], False, c1_m26__anchorvalue), 
            jr.Method("point_2", ["double", "double"], False, c1_m27__point), 
            jr.Method("center_1", ["GDObject"], False, c1_m28__center), 
            jr.Method("attach_2", ["GDGameLayer", "String"], False, c1_m29__attach), 
            jr.Method("connect_4", ["String", "GDGameLayer", "GDGameLayer", "GDInstruction"], False, c1_m32__connect), 
            jr.Method("gear_1", ["GDInstruction"], False, c1_m33__gear), 
            jr.Method("sleeping_1", ["GDGameLayer"], False, c1_m35__sleeping), 
            jr.Method("firstJointBody_2", ["GDGameLayer", "int"], False, c1_m36__firstjointbody), 
            jr.Method("changeGravityY_1", ["GDInstruction"], False, c1_m37__changegravityy), 
            jr.Method("jointValue_2", ["String", "int"], False, c1_m38__jointvalue), 
            jr.Method("adjustJoint_2", ["String", "GDInstruction"], False, c1_m39__adjustjoint), 
            jr.Method("add_1", ["Joint"], False, c1_m40__add), 
            jr.Method("mouse_6", ["GDGameLayer", "double", "double", "double", "double", "double"], False, c1_m41__mouse), 
            jr.Method("target_3", ["int", "double", "double"], False, c1_m42__target), 
            jr.Method("remove_1", ["int"], False, c1_m43__remove), 
            jr.Method("pivot_10", ["GDGameLayer", "double", "double", "boolean", "double", "double", "double", "boolean", "double", "double"], False, c1_m44__pivot), 
            jr.Method("reactionForce_1", ["int"], False, c1_m45__reactionforce), 
            jr.Method("body_1", ["GDGameLayer"], False, c1_m46__body), 
            jr.Method("stationary_1", ["GDGameLayer"], False, c1_m47__stationary), 
            jr.Method("stationaryMode_1", ["GDGameLayer"], False, c1_m48__stationarymode), 
            jr.Method("fixedRotation_2", ["GDGameLayer", "boolean"], False, c1_m49__fixedrotation), 
            jr.Method("resizeCircle_2", ["GDGameLayer", "int"], False, c1_m50__resizecircle), 
            jr.Method("velocity_2", ["GDGameLayer", "boolean"], False, c1_m51__velocity), 
            jr.Method("velocity_3", ["GDGameLayer", "double", "double"], False, c1_m52__velocity), 
            jr.Method("damping_1", ["GDGameLayer"], False, c1_m53__damping), 
            jr.Method("damping_2", ["GDGameLayer", "double"], False, c1_m54__damping), 
            jr.Method("torque_2", ["GDGameLayer", "double"], False, c1_m55__torque), 
            jr.Method("dragging_1", ["GDGameLayer"], False, c1_m56__dragging), 
            jr.Method("release_1", ["GDGameLayer"], False, c1_m57__release), 
            jr.Method("dragButton_2", ["GDGameLayer", "String"], False, c1_m58__dragbutton), 
            jr.Method("dragSetting_3", ["GDGameLayer", "String", "double"], False, c1_m59__dragsetting), 
            jr.Method("mass_1", ["GDGameLayer"], False, c1_m60__mass), 
            jr.Method("massCenter_2", ["GDGameLayer", "boolean"], False, c1_m61__masscenter), 
            jr.Method("impulseToward_6", ["GDGameLayer", "double", "double", "double", "double", "double"], False, c1_m62__impulsetoward), 
            jr.Method("impulseAt_5", ["GDGameLayer", "double", "double", "double", "double"], False, c1_m63__impulseat), 
            jr.Method("forceAt_5", ["GDGameLayer", "double", "double", "double", "double"], False, c1_m64__forceat), 
            jr.Method("dynamic_1", ["GDGameLayer"], False, c1_m65__dynamic), 
            jr.Method("force_6", ["GDGameLayer", "double", "double", "double", "double", "double"], False, c1_m66__force), 
            jr.Method("touching_3", ["GDGameLayer", "ArrayList", "boolean"], False, c1_m67__touching), 
            jr.Method("touching_3", ["GDGameLayer", "GDGameLayer", "boolean"], False, c1_m68__touching), 
            jr.Method("step_2", ["GDInstructionState", "long"], False, c1_m69__step), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDPhysicsWorld$Config

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "activationName", jr.JStr(""))
    jr.set_field(this, "body", jr.new("BodyDef", []))
    jr.set_field(this, "fixture", jr.new("FixtureDef", []))
    jr.set_field(this, "anchors", jr.new("HashMap", []))
    jr.set_field(this, "button", jr.JStr("Left"))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDPhysicsWorld$Config",
        "org.allbinary.game.canvas.GDPhysicsWorld$Config",
        "Object",
        [],
        False,
        [#("activationName", jr.JNull), #("body", jr.JNull), #("fixture", jr.JNull), #("anchors", jr.JNull), #("circle", jr.JBool(False)), #("width", jr.JDouble(0.0)), #("height", jr.JDouble(0.0)), #("offsetX", jr.JDouble(0.0)), #("offsetY", jr.JDouble(0.0)), #("draggable", jr.JBool(False)), #("button", jr.JNull), #("force", jr.JDouble(0.0)), #("frequency", jr.JDouble(0.0)), #("damping", jr.JDouble(0.0))],
        [],
        [
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDPhysicsWorld$Entry

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "dragPointer", jr.as_i(jr.get_static("GDInstructionState", "NO_PHYSICS_POINTER")))
    jr.set_field(this, "contacts", jr.new("GDPhysicsContacts", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_body, l_config, l_any_type] = jargs
    jr.super_init("Object", this, [])
    c3_jfields(this)
            jr.set_field(this, "body", l_body)
            jr.set_field(this, "config", l_config)
            jr.set_field(this, "x", jr.as_i(jr.call(l_any_type, "X_0", [])))
            jr.set_field(this, "y", jr.as_i(jr.call(l_any_type, "Y_0", [])))
            jr.set_field(this, "angle", jr.call(l_any_type, "Angle_0", []))
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDPhysicsWorld$Entry",
        "org.allbinary.game.canvas.GDPhysicsWorld$Entry",
        "Object",
        [],
        False,
        [#("body", jr.JNull), #("config", jr.JNull), #("x", jr.JInt(0)), #("y", jr.JInt(0)), #("angle", jr.JShort(0)), #("seen", jr.JInt(0)), #("dragId", jr.JInt(0)), #("dragPointer", jr.JInt(0)), #("trackingContacts", jr.JBool(False)), #("contacts", jr.JNull)],
        [],
        [
            jr.Method("jinit_3", ["Body", "GDPhysicsWorld$Config", "GDObject"], False, c3_jinit11)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDPhysicsWorld$Drive

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m7__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_joint, l_dt] = jargs
    let l_dt = jr.as_f(l_dt)
            let l_a = jr.call(l_joint, "getBodyA_0", [])
            let l_b = jr.call(l_joint, "getBodyB_0", [])
            let l_target = jr.call(l_a, "getWorldPoint_1", [jr.get_field(this, "offset")])
            let l_error = jr.call(l_target, "sub_1", [jr.call(l_b, "getPosition_0", [])])
            let l_desired = jr.call(jr.call(jr.call(l_error, "mulLocal_1", [jr.div(jr.get_field(this, "correction"), l_dt)]), "addLocal_1", [jr.call(l_a, "getLinearVelocityFromWorldPoint_1", [l_target])]), "subLocal_1", [jr.call(l_b, "getLinearVelocity_0", [])])
            let l_speed = jr.as_f(jr.call(l_desired, "normalize_0", []))
            let l_arm = jr.as_f(jr.call_static("Vec2", "cross_2", [jr.call(l_target, "sub_1", [jr.call(l_a, "getWorldCenter_0", [])]), l_desired]))
            let l_inverse = jr.as_f(jr.add(jr.add(jr.get_field(l_a, "m_invMass"), jr.get_field(l_b, "m_invMass")), jr.mul(jr.mul(l_arm, l_arm), jr.get_field(l_a, "m_invI"))))
            case jr.truth(case jr.truth(jr.gt(l_inverse, jr.JFloat(0.0))) { True -> jr.gt(l_speed, jr.JFloat(0.0)) False -> jr.JBool(False) }) {
                True -> {
                let l_impulse = jr.call(l_desired, "mulLocal_1", [jr.call_static("Math", "min_2", [jr.mul(jr.get_field(this, "force"), l_dt), jr.div(l_speed, l_inverse)])])
                jr.call(l_b, "applyLinearImpulse_2", [l_impulse, jr.call(l_b, "getWorldCenter_0", [])])
                jr.call(l_a, "applyLinearImpulse_2", [jr.call(l_impulse, "negate_0", []), l_target])
                Nil
            }
                False -> Nil
            }
            let l_angular_inverse = jr.as_f(jr.add(jr.get_field(l_a, "m_invI"), jr.get_field(l_b, "m_invI")))
            case jr.truth(jr.gt(l_angular_inverse, jr.JFloat(0.0))) {
                True -> {
                let l_delta = jr.as_f(jr.sub(jr.add(jr.call(l_a, "getAngle_0", []), jr.get_field(this, "angle")), jr.call(l_b, "getAngle_0", [])))
                let l_required = jr.as_f(jr.div(jr.sub(jr.add(jr.div(jr.mul(l_delta, jr.get_field(this, "correction")), l_dt), jr.call(l_a, "getAngularVelocity_0", [])), jr.call(l_b, "getAngularVelocity_0", [])), l_angular_inverse))
                let l_impulse = jr.as_f(jr.call_static("Math", "max_2", [jr.mul(jr.neg(jr.get_field(this, "torque")), l_dt), jr.call_static("Math", "min_2", [jr.mul(jr.get_field(this, "torque"), l_dt), l_required])]))
                jr.call(l_b, "applyAngularImpulse_1", [l_impulse])
                jr.call(l_a, "applyAngularImpulse_1", [jr.neg(l_impulse)])
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c4_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_scale] = jargs
    let l_scale = jr.as_f(l_scale)
    jr.super_init("Object", this, [])
    c4_jfields(this)
            jr.set_field(this, "offset", jr.new("Vec2", [jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(3)])), l_scale), jr.div(jr.to_f(jr.call(l_data, "n_1", [jr.JInt(4)])), l_scale)]))
            jr.set_field(this, "angle", jr.to_f(jr.call_static("Math", "toRadians_1", [jr.call(l_data, "n_1", [jr.JInt(5)])])))
            jr.set_field(this, "force", jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(6)])])))
            jr.set_field(this, "torque", jr.as_f(jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_data, "n_1", [jr.JInt(7)])]))))
            jr.set_field(this, "correction", jr.as_f(case jr.truth(jr.call(jr.call(l_data, "p_1", [jr.JInt(8)]), "isEmpty_0", [])) { True -> jr.JFloat(0.3) False -> jr.to_f(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(1), jr.call(l_data, "n_1", [jr.JInt(8)])])])) }))
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDPhysicsWorld$Drive",
        "org.allbinary.game.canvas.GDPhysicsWorld$Drive",
        "Object",
        [],
        False,
        [#("offset", jr.JNull), #("angle", jr.JFloat(0.0)), #("force", jr.JFloat(0.0)), #("torque", jr.JFloat(0.0)), #("correction", jr.JFloat(0.0))],
        [],
        [
            jr.Method("step_2", ["Joint", "float"], False, c4_m7__step), 
            jr.Method("jinit_2", ["GDInstruction", "float"], False, c4_jinit6)],
        c4_jfields,
        c4_jclinit,
    )
}

