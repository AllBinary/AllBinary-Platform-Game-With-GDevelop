-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDObjectSpawner

def jfields (this : JV) : JM JV := do
    JR.setField this "children" (<- JR.new "ArrayList" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_configure_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_period : JV := (JR.asD (JR.arg jargs 0))
    let mut l_capacity : JV := (JR.asI (JR.arg jargs 1))
    let mut l_maximum : JV := (JR.asI (JR.arg jargs 2))
    let mut l_offsetX : JV := (JR.asI (JR.arg jargs 3))
    let mut l_offsetY : JV := (JR.asI (JR.arg jargs 4))
    let mut l_unlimited : JV := (JR.arg jargs 5)
    JR.setField this "period" (JR.asD l_period)
    JR.setField this "capacity" (JR.asI l_capacity)
    JR.setField this "maximum" (JR.asI l_maximum)
    JR.setField this "offsetX" (JR.asI l_offsetX)
    JR.setField this "offsetY" (JR.asI l_offsetY)
    JR.setField this "unlimited" l_unlimited
    pure JV.null


def m_capacity_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "capacity"))


def m_period_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "period"))


def m_active_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "children") "size_0" #[]))


def m_spawn_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_owner : JV := (JR.arg jargs 1)
    let mut l_target : JV := (JR.arg jargs 2)
    JR.setField this "spawned" (JV.bool false)
    let mut l_now : JV := (JR.asJ (<- JR.call l_state "sceneTime_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "children") "size_0" #[]) (JV.int 1)))
        repeat
            if !(JR.truth (<- JR.ge l_i (JV.int 0))) then break
            let mut l_child : JV := (<- JR.call (<- JR.getField this "children") "get_1" #[l_i])
            if JR.truth (<- JR.cor (<- JR.call l_child "isDestroyed_0" #[]) (do pure (JR.not (<- JR.call (<- JR.getField l_target "instances") "contains_1" #[l_child])))) then
                let _ := (<- JR.call (<- JR.getField this "children") "remove_1" #[l_i])
                pure ()
            l_i := (JR.dec l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "maximum") (JV.int 0)) (do pure (<- JR.ge (<- JR.call (<- JR.getField this "children") "size_0" #[]) (<- JR.getField this "maximum")))) then
        JR.setField this "full" (JV.bool true)
        return JV.null
    if JR.truth (<- JR.cor (<- JR.getField this "full") (do pure (<- JR.lt l_now (<- JR.getField this "last")))) then
        JR.setField this "last" (JR.asJ l_now)
        JR.setField this "full" (JV.bool false)
        pure ()
    if JR.truth (<- JR.cor ((<- JR.cand (JR.not (<- JR.getField this "unlimited")) (do pure (<- JR.le (<- JR.getField this "capacity") (JV.int 0))))) (do pure (<- JR.le (JR.toD (<- JR.sub l_now (<- JR.getField this "last"))) (<- JR.mul (JV.double 1000.0) (<- JR.getField this "period"))))) then
        return JV.null
    let mut l_child : JV := (<- JR.call l_target "create_4" #[l_state, (<- JR.add (<- JR.call (<- JR.getField l_owner "gdObject") "BoundingBoxCenterX_0" #[]) (<- JR.getField this "offsetX")), (<- JR.add (<- JR.call (<- JR.getField l_owner "gdObject") "BoundingBoxCenterY_0" #[]) (<- JR.getField this "offsetY")), (<- JR.getField (<- JR.getField l_owner "gdObject") "gdLayerName")])
    let _ := (<- JR.call (<- JR.getField l_child "linkedGDGameLayerList") "add_1" #[l_owner])
    let _ := (<- JR.call (<- JR.getField l_owner "linkedGDGameLayerList") "add_1" #[l_child])
    let _ := (<- JR.call (<- JR.getField this "children") "add_1" #[l_child])
    if JR.truth (JR.not (<- JR.getField this "unlimited")) then
        JR.setField this "capacity" (JR.dec (<- JR.getField this "capacity"))
        pure ()
    JR.setField this "last" (JR.asJ l_now)
    JR.setField this "spawned" (JV.bool true)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDObjectSpawner",
    javaName := "org.allbinary.game.canvas.GDObjectSpawner",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("children", JV.null), ("maximum", (JV.int 0)), ("offsetX", (JV.int 0)), ("offsetY", (JV.int 0)), ("last", (JV.long 0)), ("full", (JV.bool false)), ("unlimited", (JV.bool false)), ("capacity", (JV.int 0)), ("period", (JV.double 0.0)), ("spawned", (JV.bool false))],
    statics := #[],
    methods := #[
        ("configure_6", #["double", "int", "int", "int", "int", "boolean"], false, m_configure_6), 
        ("capacity_0", #[], false, m_capacity_0), 
        ("period_0", #[], false, m_period_0), 
        ("active_0", #[], false, m_active_0), 
        ("spawn_3", #["GDInstructionState", "GDGameLayer", "GDExtensionObjectList"], false, m_spawn_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDObjectSpawner


