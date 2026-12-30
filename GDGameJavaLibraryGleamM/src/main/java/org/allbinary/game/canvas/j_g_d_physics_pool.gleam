// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPhysicsPool

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pool", jr.new("DefaultWorldPool", [jr.get_static("World", "WORLD_POOL_SIZE"), jr.get_static("World", "WORLD_POOL_CONTAINER_SIZE")]))
    jr.set_field(this, "rotationStack", jr.new("ArrayList", []))
    jr.set_field(this, "vectorStack", jr.new("ArrayList", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_world, l_seconds, l_velocity_iterations, l_position_iterations] = jargs
    let l_seconds = jr.as_f(l_seconds)
    let l_velocity_iterations = jr.as_i(l_velocity_iterations)
    let l_position_iterations = jr.as_i(l_position_iterations)
        let l_start_rotations = jr.as_i(jr.get_field(this, "rotations"))
        let l_start_vectors = jr.as_i(jr.get_field(this, "vectors"))
        jr.call(l_world, "step_3", [l_seconds, l_velocity_iterations, l_position_iterations])
        case jr.truth(jr.gt(jr.get_field(this, "rotations"), l_start_rotations)) {
            True -> {
            jr.call(this, "pushRot_1", [jr.sub(jr.get_field(this, "rotations"), l_start_rotations)])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.gt(jr.get_field(this, "vectors"), l_start_vectors)) {
            True -> {
            jr.call(this, "pushVec2_1", [jr.sub(jr.get_field(this, "vectors"), l_start_vectors)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m7__poprot(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_field(this, "rotations"), jr.call(jr.get_field(this, "rotationStack"), "size_0", []))) {
            True -> {
            jr.call(jr.get_field(this, "rotationStack"), "add_1", [jr.new("Rot", [])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "rotationStack"), "get_1", [jr.incr(fn() { jr.get_field(this, "rotations") }, fn(jv) { jr.set_field(this, "rotations", jv) }, 1, True)])
}

fn c1_m8__pushrot(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
        case jr.truth(case jr.truth(jr.lt(l_count, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.gt(l_count, jr.get_field(this, "rotations")) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Rotation pool underflow")]))
            Nil
        }
            False -> Nil
        }
        jr.compound(fn() { jr.get_field(this, "rotations") }, fn(jv) { jr.sub(jv, l_count) }, fn(jv) { jr.set_field(this, "rotations", jv) })
    jr.JNull
}

fn c1_m9__popvec2(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_field(this, "vectors"), jr.call(jr.get_field(this, "vectorStack"), "size_0", []))) {
            True -> {
            jr.call(jr.get_field(this, "vectorStack"), "add_1", [jr.new("Vec2", [])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "vectorStack"), "get_1", [jr.incr(fn() { jr.get_field(this, "vectors") }, fn(jv) { jr.set_field(this, "vectors", jv) }, 1, True)])
}

fn c1_m10__popvec2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
        let l_values = jr.new_array("L", 1, [l_count])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_count) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(l_values, jr.get(l_index), jr.call(this, "popVec2_0", []))
            Nil
        })
            Nil
        }
    l_values
}

fn c1_m11__pushvec2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
        case jr.truth(case jr.truth(jr.lt(l_count, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.gt(l_count, jr.get_field(this, "vectors")) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Vector pool underflow")]))
            Nil
        }
            False -> Nil
        }
        jr.compound(fn() { jr.get_field(this, "vectors") }, fn(jv) { jr.sub(jv, l_count) }, fn(jv) { jr.set_field(this, "vectors", jv) })
    jr.JNull
}

fn c1_m12__getpolycontactstack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getPolyContactStack_0", [])
}

fn c1_m13__getcirclecontactstack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getCircleContactStack_0", [])
}

fn c1_m14__getpolycirclecontactstack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getPolyCircleContactStack_0", [])
}

fn c1_m15__getedgecirclecontactstack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getEdgeCircleContactStack_0", [])
}

fn c1_m16__getedgepolycontactstack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getEdgePolyContactStack_0", [])
}

fn c1_m17__getchaincirclecontactstack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getChainCircleContactStack_0", [])
}

fn c1_m18__getchainpolycontactstack(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getChainPolyContactStack_0", [])
}

fn c1_m19__popvec3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "popVec3_0", [])
}

fn c1_m20__popvec3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
    jr.call(jr.get_field(this, "pool"), "popVec3_1", [l_count])
}

fn c1_m21__pushvec3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
        jr.call(jr.get_field(this, "pool"), "pushVec3_1", [l_count])
    jr.JNull
}

fn c1_m22__popmat22(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "popMat22_0", [])
}

fn c1_m23__popmat22(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
    jr.call(jr.get_field(this, "pool"), "popMat22_1", [l_count])
}

fn c1_m24__pushmat22(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
        jr.call(jr.get_field(this, "pool"), "pushMat22_1", [l_count])
    jr.JNull
}

fn c1_m25__popmat33(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "popMat33_0", [])
}

fn c1_m26__pushmat33(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
        jr.call(jr.get_field(this, "pool"), "pushMat33_1", [l_count])
    jr.JNull
}

fn c1_m27__popaabb(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "popAABB_0", [])
}

fn c1_m28__popaabb(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
    jr.call(jr.get_field(this, "pool"), "popAABB_1", [l_count])
}

fn c1_m29__pushaabb(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
        jr.call(jr.get_field(this, "pool"), "pushAABB_1", [l_count])
    jr.JNull
}

fn c1_m30__getcollision(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getCollision_0", [])
}

fn c1_m31__gettimeofimpact(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getTimeOfImpact_0", [])
}

fn c1_m32__getdistance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call(jr.get_field(this, "pool"), "getDistance_0", [])
}

fn c1_m33__getfloatarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
    jr.call(jr.get_field(this, "pool"), "getFloatArray_1", [l_count])
}

fn c1_m34__getintarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
    jr.call(jr.get_field(this, "pool"), "getIntArray_1", [l_count])
}

fn c1_m35__getvec2array(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_count] = jargs
    let l_count = jr.as_i(l_count)
    jr.call(jr.get_field(this, "pool"), "getVec2Array_1", [l_count])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPhysicsPool",
        "org.allbinary.game.canvas.GDPhysicsPool",
        "Object",
        ["IWorldPool"],
        False,
        [#("pool", jr.JNull), #("rotationStack", jr.JNull), #("vectorStack", jr.JNull), #("rotations", jr.JInt(0)), #("vectors", jr.JInt(0))],
        [],
        [
            jr.Method("step_4", ["World", "float", "int", "int"], False, c1_m6__step), 
            jr.Method("popRot_0", [], False, c1_m7__poprot), 
            jr.Method("pushRot_1", ["int"], False, c1_m8__pushrot), 
            jr.Method("popVec2_0", [], False, c1_m9__popvec2), 
            jr.Method("popVec2_1", ["int"], False, c1_m10__popvec2), 
            jr.Method("pushVec2_1", ["int"], False, c1_m11__pushvec2), 
            jr.Method("getPolyContactStack_0", [], False, c1_m12__getpolycontactstack), 
            jr.Method("getCircleContactStack_0", [], False, c1_m13__getcirclecontactstack), 
            jr.Method("getPolyCircleContactStack_0", [], False, c1_m14__getpolycirclecontactstack), 
            jr.Method("getEdgeCircleContactStack_0", [], False, c1_m15__getedgecirclecontactstack), 
            jr.Method("getEdgePolyContactStack_0", [], False, c1_m16__getedgepolycontactstack), 
            jr.Method("getChainCircleContactStack_0", [], False, c1_m17__getchaincirclecontactstack), 
            jr.Method("getChainPolyContactStack_0", [], False, c1_m18__getchainpolycontactstack), 
            jr.Method("popVec3_0", [], False, c1_m19__popvec3), 
            jr.Method("popVec3_1", ["int"], False, c1_m20__popvec3), 
            jr.Method("pushVec3_1", ["int"], False, c1_m21__pushvec3), 
            jr.Method("popMat22_0", [], False, c1_m22__popmat22), 
            jr.Method("popMat22_1", ["int"], False, c1_m23__popmat22), 
            jr.Method("pushMat22_1", ["int"], False, c1_m24__pushmat22), 
            jr.Method("popMat33_0", [], False, c1_m25__popmat33), 
            jr.Method("pushMat33_1", ["int"], False, c1_m26__pushmat33), 
            jr.Method("popAABB_0", [], False, c1_m27__popaabb), 
            jr.Method("popAABB_1", ["int"], False, c1_m28__popaabb), 
            jr.Method("pushAABB_1", ["int"], False, c1_m29__pushaabb), 
            jr.Method("getCollision_0", [], False, c1_m30__getcollision), 
            jr.Method("getTimeOfImpact_0", [], False, c1_m31__gettimeofimpact), 
            jr.Method("getDistance_0", [], False, c1_m32__getdistance), 
            jr.Method("getFloatArray_1", ["int"], False, c1_m33__getfloatarray), 
            jr.Method("getIntArray_1", ["int"], False, c1_m34__getintarray), 
            jr.Method("getVec2Array_1", ["int"], False, c1_m35__getvec2array), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

