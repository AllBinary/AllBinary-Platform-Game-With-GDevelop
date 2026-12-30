-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPhysicsPool

def jfields (this : JV) : JM JV := do
    JR.setField this "pool" (<- JR.new "DefaultWorldPool" #[(<- JR.getStatic "World" "WORLD_POOL_SIZE"), (<- JR.getStatic "World" "WORLD_POOL_CONTAINER_SIZE")])
    JR.setField this "rotationStack" (<- JR.new "ArrayList" #[])
    JR.setField this "vectorStack" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_step_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_world : JV := (JR.arg jargs 0)
    let mut l_seconds : JV := (JR.asF (JR.arg jargs 1))
    let mut l_velocityIterations : JV := (JR.asI (JR.arg jargs 2))
    let mut l_positionIterations : JV := (JR.asI (JR.arg jargs 3))
    let mut l_startRotations : JV := (JR.asI (<- JR.getField this "rotations"))
    let mut l_startVectors : JV := (JR.asI (<- JR.getField this "vectors"))
    let _ := (<- JR.call l_world "step_3" #[l_seconds, l_velocityIterations, l_positionIterations])
    if JR.truth (<- JR.gt (<- JR.getField this "rotations") l_startRotations) then
        let _ := (<- JR.call this "pushRot_1" #[(<- JR.sub (<- JR.getField this "rotations") l_startRotations)])
        pure ()
    if JR.truth (<- JR.gt (<- JR.getField this "vectors") l_startVectors) then
        let _ := (<- JR.call this "pushVec2_1" #[(<- JR.sub (<- JR.getField this "vectors") l_startVectors)])
        pure ()
    pure JV.null


def m_popRot_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "rotations") (<- JR.call (<- JR.getField this "rotationStack") "size_0" #[])) then
        let _ := (<- JR.call (<- JR.getField this "rotationStack") "add_1" #[(<- JR.new "Rot" #[])])
        pure ()
    let jtemp1 : JV := (<- JR.getField this "rotations")
    JR.setField this "rotations" (JR.inc jtemp1)
    return (<- JR.call (<- JR.getField this "rotationStack") "get_1" #[jtemp1])


def m_pushRot_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.cor (<- JR.lt l_count (JV.int 0)) (do pure (<- JR.gt l_count (<- JR.getField this "rotations")))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Rotation pool underflow")])
    JR.setField this "rotations" (JR.castLike (<- JR.getField this "rotations") (<- JR.sub (<- JR.getField this "rotations") l_count))
    pure JV.null


def m_popVec2_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "vectors") (<- JR.call (<- JR.getField this "vectorStack") "size_0" #[])) then
        let _ := (<- JR.call (<- JR.getField this "vectorStack") "add_1" #[(<- JR.new "Vec2" #[])])
        pure ()
    let jtemp2 : JV := (<- JR.getField this "vectors")
    JR.setField this "vectors" (JR.inc jtemp2)
    return (<- JR.call (<- JR.getField this "vectorStack") "get_1" #[jtemp2])


def m_popVec2Array_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    let mut l_values : JV := (<- JR.newArray "L" 1 #[l_count])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_count)) then break
            JR.aset l_values l_index (<- JR.call this "popVec2_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_values


def m_pushVec2_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.cor (<- JR.lt l_count (JV.int 0)) (do pure (<- JR.gt l_count (<- JR.getField this "vectors")))) then
        throw (<- JR.new "IllegalArgumentException" #[(JV.str "Vector pool underflow")])
    JR.setField this "vectors" (JR.castLike (<- JR.getField this "vectors") (<- JR.sub (<- JR.getField this "vectors") l_count))
    pure JV.null


def m_getPolyContactStack_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getPolyContactStack_0" #[])


def m_getCircleContactStack_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getCircleContactStack_0" #[])


def m_getPolyCircleContactStack_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getPolyCircleContactStack_0" #[])


def m_getEdgeCircleContactStack_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getEdgeCircleContactStack_0" #[])


def m_getEdgePolyContactStack_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getEdgePolyContactStack_0" #[])


def m_getChainCircleContactStack_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getChainCircleContactStack_0" #[])


def m_getChainPolyContactStack_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getChainPolyContactStack_0" #[])


def m_popVec3_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "popVec3_0" #[])


def m_popVec3Array_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "pool") "popVec3Array_1" #[l_count])


def m_pushVec3_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "pool") "pushVec3_1" #[l_count])
    pure JV.null


def m_popMat22_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "popMat22_0" #[])


def m_popMat22Array_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "pool") "popMat22Array_1" #[l_count])


def m_pushMat22_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "pool") "pushMat22_1" #[l_count])
    pure JV.null


def m_popMat33_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "popMat33_0" #[])


def m_pushMat33_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "pool") "pushMat33_1" #[l_count])
    pure JV.null


def m_popAABB_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "popAABB_0" #[])


def m_popAABBArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "pool") "popAABBArray_1" #[l_count])


def m_pushAABB_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "pool") "pushAABB_1" #[l_count])
    pure JV.null


def m_getCollision_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getCollision_0" #[])


def m_getTimeOfImpact_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getTimeOfImpact_0" #[])


def m_getDistance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "pool") "getDistance_0" #[])


def m_getFloatArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "pool") "getFloatArray_1" #[l_count])


def m_getIntArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "pool") "getIntArray_1" #[l_count])


def m_getVec2Array_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "pool") "getVec2Array_1" #[l_count])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPhysicsPool",
    javaName := "org.allbinary.game.canvas.GDPhysicsPool",
    super := "Object",
    interfaces := #["IWorldPool"],
    isInterface := false,
    fields := #[("pool", JV.null), ("rotationStack", JV.null), ("vectorStack", JV.null), ("rotations", (JV.int 0)), ("vectors", (JV.int 0))],
    statics := #[],
    methods := #[
        ("step_4", #["World", "float", "int", "int"], false, m_step_4), 
        ("popRot_0", #[], false, m_popRot_0), 
        ("pushRot_1", #["int"], false, m_pushRot_1), 
        ("popVec2_0", #[], false, m_popVec2_0), 
        ("popVec2Array_1", #["int"], false, m_popVec2Array_1), 
        ("pushVec2_1", #["int"], false, m_pushVec2_1), 
        ("getPolyContactStack_0", #[], false, m_getPolyContactStack_0), 
        ("getCircleContactStack_0", #[], false, m_getCircleContactStack_0), 
        ("getPolyCircleContactStack_0", #[], false, m_getPolyCircleContactStack_0), 
        ("getEdgeCircleContactStack_0", #[], false, m_getEdgeCircleContactStack_0), 
        ("getEdgePolyContactStack_0", #[], false, m_getEdgePolyContactStack_0), 
        ("getChainCircleContactStack_0", #[], false, m_getChainCircleContactStack_0), 
        ("getChainPolyContactStack_0", #[], false, m_getChainPolyContactStack_0), 
        ("popVec3_0", #[], false, m_popVec3_0), 
        ("popVec3Array_1", #["int"], false, m_popVec3Array_1), 
        ("pushVec3_1", #["int"], false, m_pushVec3_1), 
        ("popMat22_0", #[], false, m_popMat22_0), 
        ("popMat22Array_1", #["int"], false, m_popMat22Array_1), 
        ("pushMat22_1", #["int"], false, m_pushMat22_1), 
        ("popMat33_0", #[], false, m_popMat33_0), 
        ("pushMat33_1", #["int"], false, m_pushMat33_1), 
        ("popAABB_0", #[], false, m_popAABB_0), 
        ("popAABBArray_1", #["int"], false, m_popAABBArray_1), 
        ("pushAABB_1", #["int"], false, m_pushAABB_1), 
        ("getCollision_0", #[], false, m_getCollision_0), 
        ("getTimeOfImpact_0", #[], false, m_getTimeOfImpact_0), 
        ("getDistance_0", #[], false, m_getDistance_0), 
        ("getFloatArray_1", #["int"], false, m_getFloatArray_1), 
        ("getIntArray_1", #["int"], false, m_getIntArray_1), 
        ("getVec2Array_1", #["int"], false, m_getVec2Array_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPhysicsPool


