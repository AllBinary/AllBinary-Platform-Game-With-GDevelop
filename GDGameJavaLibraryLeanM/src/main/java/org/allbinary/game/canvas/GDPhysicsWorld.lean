-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPhysicsWorld

def jfields (this : JV) : JM JV := do
    JR.setField this "pool" (<- JR.new "GDPhysicsPool" #[])
    JR.setField this "world" (<- JR.new "World" #[(<- JR.new "Vec2" #[(JV.int 0), (JV.float 9.8)]), (<- JR.getField this "pool")])
    JR.setField this "fixed" (<- JR.call (<- JR.getField this "world") "createBody_1" #[(<- JR.new "BodyDef" #[])])
    JR.setField this "bodies" (<- JR.new "IdentityHashMap" #[])
    JR.setField this "contactQueries" (<- JR.new "ArrayList" #[])
    JR.setField this "joints" (<- JR.new "HashMap" #[])
    JR.setField this "cameraTargets" (<- JR.new "HashMap" #[])
    JR.setField this "templates" (<- JR.new "HashMap" #[])
    JR.setField this "scale" (JR.asF (JV.float 100.0))
    JR.setField this "rate" (JR.asD (JV.double 1.0))
    JR.setField this "drives" (<- JR.new "IdentityHashMap" #[])
    JR.setField this "inverseStep" (JR.asF (JV.float 60.0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_followCamera_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_layer : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "cameraTargets") "put_2" #[l_name, l_layer])
    pure JV.null


def m_timeScale_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.getField this "rate"))


def m_timeScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rate : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.ge l_rate (JV.double 0.0)) then
        JR.setField this "rate" (JR.asD l_rate)
        pure ()
    pure JV.null


def m_gravity_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "world") "setGravity_1" #[(<- JR.new "Vec2" #[(JR.toF l_x), (JR.toF l_y)])])
    for jeach0 in (<- JR.elements (<- JR.call (<- JR.getField this "bodies") "values_0" #[])) do
        let mut l_entry : JV := jeach0
        let _ := (<- JR.call (<- JR.getField l_entry "body") "setAwake_1" #[(JV.bool true)])
        pure ()
    pure JV.null


def m_ready_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.gt (<- JR.getField this "frame") (JV.int 0))


def m_restorePlacement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer])) then
        return JV.null
    let mut l_entry : JV := (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])
    let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
    JR.setField l_entry "x" (<- JR.call l_anyType "X_0" #[])
    JR.setField l_entry "y" (<- JR.call l_anyType "Y_0" #[])
    JR.setField l_entry "angle" (<- JR.call l_anyType "Angle_0" #[])
    let _ := (<- JR.call (<- JR.getField l_entry "body") "setTransform_2" #[(<- JR.call this "center_1" #[l_anyType]), (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.getField l_entry "angle")]))])
    let _ := (<- JR.call (<- JR.getField l_entry "body") "setLinearVelocity_1" #[(<- JR.new "Vec2" #[])])
    let _ := (<- JR.call (<- JR.getField l_entry "body") "setAngularVelocity_1" #[(JV.int 0)])
    let _ := (<- JR.call (<- JR.getField l_entry "body") "setAwake_1" #[(JV.bool true)])
    pure JV.null


def m_begin_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scale : JV := (JR.asD (JR.arg jargs 0))
    let mut l_gravityX : JV := (JR.asD (JR.arg jargs 1))
    let mut l_gravityY : JV := (JR.asD (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "cameraTargets") "clear_0" #[])
    if JR.truth (<- JR.eq (<- JR.getField this "frame") (JV.int 0)) then
        JR.setField this "scale" (JR.asF (<- JR.cond (<- JR.gt l_scale (JV.double 0.0)) (do pure (JR.toF l_scale)) (do pure (JV.int 100))))
        let _ := (<- JR.call (<- JR.getField this "world") "setGravity_1" #[(<- JR.new "Vec2" #[(JR.toF l_gravityX), (JR.toF l_gravityY)])])
        let _ := (<- JR.call (<- JR.getField this "world") "setAutoClearForces_1" #[(JV.bool false)])
        pure ()
    JR.setField this "frame" (JR.inc (<- JR.getField this "frame"))
    pure JV.null


def m_bind_24 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layers : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_bodyType : JV := (JR.arg jargs 2)
    let mut l_shape : JV := (JR.arg jargs 3)
    let mut l_width : JV := (JR.asD (JR.arg jargs 4))
    let mut l_height : JV := (JR.asD (JR.arg jargs 5))
    let mut l_offsetX : JV := (JR.asD (JR.arg jargs 6))
    let mut l_offsetY : JV := (JR.asD (JR.arg jargs 7))
    let mut l_density : JV := (JR.asD (JR.arg jargs 8))
    let mut l_friction : JV := (JR.asD (JR.arg jargs 9))
    let mut l_restitution : JV := (JR.asD (JR.arg jargs 10))
    let mut l_gravityScale : JV := (JR.asD (JR.arg jargs 11))
    let mut l_linearDamping : JV := (JR.asD (JR.arg jargs 12))
    let mut l_angularDamping : JV := (JR.asD (JR.arg jargs 13))
    let mut l_fixedRotation : JV := (JR.arg jargs 14)
    let mut l_bullet : JV := (JR.arg jargs 15)
    let mut l_canSleep : JV := (JR.arg jargs 16)
    let mut l_category : JV := (JR.asI (JR.arg jargs 17))
    let mut l_mask : JV := (JR.asI (JR.arg jargs 18))
    let mut l_draggable : JV := (JR.arg jargs 19)
    let mut l_button : JV := (JR.arg jargs 20)
    let mut l_force : JV := (JR.asD (JR.arg jargs 21))
    let mut l_frequency : JV := (JR.asD (JR.arg jargs 22))
    let mut l_damping : JV := (JR.asD (JR.arg jargs 23))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "templates") "containsKey_1" #[l_name])) then
        let mut l_config : JV := (<- JR.new "GDPhysicsWorld_Config" #[])
        JR.setField (<- JR.getField l_config "body") "type" (<- JR.cond (<- JR.call (JV.str "Static") "equals_1" #[l_bodyType]) (do pure (<- JR.getStatic "BodyType" "STATIC")) (do pure (<- JR.cond (<- JR.call (JV.str "Kinematic") "equals_1" #[l_bodyType]) (do pure (<- JR.getStatic "BodyType" "KINEMATIC")) (do pure (<- JR.getStatic "BodyType" "DYNAMIC")))))
        JR.setField (<- JR.getField l_config "body") "bullet" l_bullet
        JR.setField (<- JR.getField l_config "body") "fixedRotation" l_fixedRotation
        JR.setField (<- JR.getField l_config "body") "allowSleep" l_canSleep
        JR.setField (<- JR.getField l_config "body") "gravityScale" (JR.toF l_gravityScale)
        JR.setField (<- JR.getField l_config "body") "linearDamping" (JR.toF l_linearDamping)
        JR.setField (<- JR.getField l_config "body") "angularDamping" (JR.toF l_angularDamping)
        JR.setField (<- JR.getField (<- JR.getField l_config "fixture") "filter") "categoryBits" l_category
        JR.setField (<- JR.getField (<- JR.getField l_config "fixture") "filter") "maskBits" l_mask
        JR.setField (<- JR.getField l_config "fixture") "density" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_density]))
        JR.setField (<- JR.getField l_config "fixture") "friction" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_friction]))
        JR.setField (<- JR.getField l_config "fixture") "restitution" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_restitution]))
        JR.setField l_config "circle" (<- JR.call (JV.str "Circle") "equals_1" #[l_shape])
        JR.setField l_config "width" l_width
        JR.setField l_config "height" l_height
        JR.setField l_config "offsetX" l_offsetX
        JR.setField l_config "offsetY" l_offsetY
        JR.setField l_config "draggable" l_draggable
        JR.setField l_config "button" l_button
        JR.setField l_config "force" l_force
        JR.setField l_config "frequency" l_frequency
        JR.setField l_config "damping" l_damping
        let _ := (<- JR.call (<- JR.getField this "templates") "put_2" #[l_name, l_config])
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        let mut jfor0 := true
        repeat
            if !jfor0 then
                l_i := (JR.inc l_i)
                pure ()
            jfor0 := false
            if !(JR.truth (<- JR.lt l_i (<- JR.call l_layers "size_0" #[]))) then break
            let mut l_layer : JV := (<- JR.call l_layers "get_1" #[l_i])
            if JR.truth (<- JR.call l_layer "isDestroyed_0" #[]) then
                continue
            let mut l_entry : JV := (<- JR.call this "attach_2" #[l_layer, l_name])
            let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
            JR.setField l_entry "seen" (<- JR.getField this "frame")
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.ne (<- JR.getField l_entry "x") (<- JR.call l_anyType "X_0" #[])) (do pure (<- JR.ne (<- JR.getField l_entry "y") (<- JR.call l_anyType "Y_0" #[])))) (do pure (<- JR.ne (<- JR.getField l_entry "angle") (<- JR.call l_anyType "Angle_0" #[])))) then
                let _ := (<- JR.call (<- JR.getField l_entry "body") "setTransform_2" #[(<- JR.call this "center_1" #[l_anyType]), (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call l_anyType "Angle_0" #[])]))])
                let _ := (<- JR.call (<- JR.getField l_entry "body") "setAwake_1" #[(JV.bool true)])
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_configureActivation_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_behavior : JV := (JR.arg jargs 1)
    JR.setField (<- JR.call (<- JR.getField this "templates") "get_1" #[l_anyType]) "activationName" l_behavior
    pure JV.null


def m_anchor_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_point : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y : JV := (JR.asD (JR.arg jargs 3))
    if JR.truth (<- JR.eq (<- JR.getField this "frame") (JV.int 1)) then
        let _ := (<- JR.call (<- JR.getField (<- JR.call (<- JR.getField this "templates") "get_1" #[l_anyType]) "anchors") "put_2" #[l_point, (<- JR.new "Vec2" #[(JR.toF l_x), (JR.toF l_y)])])
        pure ()
    pure JV.null


def m_hasAnchor_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    return (<- JR.cand (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer]) (do pure ((<- JR.cor (<- JR.cor (<- JR.call (<- JR.getField (<- JR.getField (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer]) "config") "anchors") "containsKey_1" #[l_name]) (do pure (<- JR.call (JV.str "Centre") "equalsIgnoreCase_1" #[l_name]))) (do pure (<- JR.call (JV.str "Center") "equalsIgnoreCase_1" #[l_name]))))))


def m_anchorValue_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_horizontal : JV := (JR.arg jargs 2)
    let mut l_entry : JV := (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])
    let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
    if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.getField l_entry "config") "anchors") "containsKey_1" #[l_name])) then
        return (JR.asD (JR.toD (<- JR.cond l_horizontal (do pure (<- JR.call l_anyType "CenterX_0" #[])) (do pure (<- JR.call l_anyType "CenterY_0" #[])))))
    let mut l_point : JV := (<- JR.call (<- JR.getField (<- JR.getField l_entry "config") "anchors") "get_1" #[l_name])
    let mut l_local : JV := (<- JR.call this "point_2" #[(<- JR.sub (<- JR.mul (<- JR.getField l_point "x") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_anyType "scaleX")])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "width")) (JV.double 0.5))), (<- JR.sub (<- JR.mul (<- JR.getField l_point "y") (<- JR.callStatic "Math" "abs_1" #[(<- JR.getField l_anyType "scaleY")])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "height")) (JV.double 0.5)))])
    let mut l_worldPoint : JV := (<- JR.call (<- JR.getField l_entry "body") "getWorldPoint_1" #[l_local])
    return (JR.asD (<- JR.mul (<- JR.getField this "scale") ((<- JR.cond l_horizontal (do pure (<- JR.getField l_worldPoint "x")) (do pure (<- JR.getField l_worldPoint "y"))))))


def m_point_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    return (<- JR.new "Vec2" #[(JR.toF ((<- JR.div l_x (JR.toD (<- JR.getField this "scale"))))), (JR.toF ((<- JR.div l_y (JR.toD (<- JR.getField this "scale")))))])


def m_center_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    return (<- JR.call this "point_2" #[(<- JR.add (JR.toD (<- JR.call l_anyType "X_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "width")) (JV.double 0.5))), (<- JR.add (JR.toD (<- JR.call l_anyType "Y_0" #[])) (<- JR.mul (JR.toD (<- JR.getField l_anyType "height")) (JV.double 0.5)))])


def m_attach_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer]) then
        return (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])
    let mut l_config : JV := (<- JR.call (<- JR.getField this "templates") "get_1" #[l_name])
    if JR.truth (<- JR.eq l_config JV.null) then
        throw (<- JR.new "IllegalStateException" #[(<- JR.concat (JV.str "Missing Physics2 definition ") l_name)])
    let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
    let _ := (<- JR.call (<- JR.getField (<- JR.getField l_config "body") "position") "set_1" #[(<- JR.call this "center_1" #[l_anyType])])
    JR.setField (<- JR.getField l_config "body") "angle" (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call l_anyType "Angle_0" #[])]))
    let mut l_body : JV := (<- JR.call (<- JR.getField this "world") "createBody_1" #[(<- JR.getField l_config "body")])
    if JR.truth (<- JR.getField l_config "circle") then
        let mut l_circle : JV := (<- JR.new "CircleShape" #[])
        let _ := (<- JR.call (<- JR.getField l_circle "m_p") "set_1" #[(<- JR.call this "point_2" #[(<- JR.getField l_config "offsetX"), (<- JR.getField l_config "offsetY")])])
        let mut l_radius : JV := (JR.asD (<- JR.cond (<- JR.gt (<- JR.getField l_config "width") (JV.int 0)) (do pure (<- JR.getField l_config "width")) (do pure (<- JR.mul (JR.toD ((<- JR.add (<- JR.getField l_anyType "width") (<- JR.getField l_anyType "height")))) (JV.double 0.25)))))
        JR.setField l_circle "m_radius" (JR.toF ((<- JR.div (<- JR.callStatic "Math" "max_2" #[(JV.double 0.1), l_radius]) (<- JR.getField this "scale"))))
        JR.setField (<- JR.getField l_config "fixture") "shape" l_circle
        pure ()
    else
        let mut l_rectangle : JV := (<- JR.new "PolygonShape" #[])
        let mut l_w : JV := (JR.asD (<- JR.cond (<- JR.gt (<- JR.getField l_config "width") (JV.int 0)) (do pure (<- JR.getField l_config "width")) (do pure (<- JR.getField l_anyType "width"))))
        let mut l_h : JV := (JR.asD (<- JR.cond (<- JR.gt (<- JR.getField l_config "height") (JV.int 0)) (do pure (<- JR.getField l_config "height")) (do pure (<- JR.getField l_anyType "height"))))
        let _ := (<- JR.call l_rectangle "setAsBox_4" #[(JR.toF ((<- JR.div (<- JR.mul (<- JR.callStatic "Math" "max_2" #[(JV.double 0.1), l_w]) (JV.double 0.5)) (<- JR.getField this "scale")))), (JR.toF ((<- JR.div (<- JR.mul (<- JR.callStatic "Math" "max_2" #[(JV.double 0.1), l_h]) (JV.double 0.5)) (<- JR.getField this "scale")))), (<- JR.call this "point_2" #[(<- JR.getField l_config "offsetX"), (<- JR.getField l_config "offsetY")]), (JV.int 0)])
        JR.setField (<- JR.getField l_config "fixture") "shape" l_rectangle
        pure ()
    let _ := (<- JR.call l_body "createFixture_1" #[(<- JR.getField l_config "fixture")])
    let mut l_entry : JV := (<- JR.new "GDPhysicsWorld_Entry" #[l_body, l_config, l_anyType])
    JR.setField l_entry "seen" (<- JR.getField this "frame")
    let _ := (<- JR.call (<- JR.getField this "bodies") "put_2" #[l_layer, l_entry])
    return l_entry


def m_connect_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_first : JV := (JR.arg jargs 1)
    let mut l_second : JV := (JR.arg jargs 2)
    let mut l_data : JV := (JR.arg jargs 3)
    if JR.truth (<- JR.eq l_first l_second) then
        return (JR.asI (JV.int 0))
    let mut l_a : JV := (<- JR.call this "body_1" #[l_first])
    let mut l_b : JV := (<- JR.call this "body_1" #[l_second])
    if JR.truth (<- JR.call l_type "equals_1" #[(JV.str "Physics2::AddMotorJoint")]) then
        let mut l_link : JV := (<- JR.new "FrictionJointDef" #[])
        JR.setField l_link "bodyA" l_a
        JR.setField l_link "bodyB" l_b
        JR.setField l_link "collideConnected" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 9)])])
        let mut l_drive : JV := (<- JR.new "GDPhysicsWorld_Drive" #[l_data, (<- JR.getField this "scale")])
        let mut l_handle : JV := (<- JR.call (<- JR.getField this "world") "createJoint_1" #[l_link])
        let _ := (<- JR.call (<- JR.getField this "drives") "put_2" #[l_handle, l_drive])
        return (JR.asI (<- JR.call this "add_1" #[l_handle]))
    return (JR.asI (<- JR.call this "add_1" #[(<- JR.call (<- JR.getField this "world") "createJoint_1" #[(<- JR.callStatic "GDPhysicsJoints" "create_5" #[l_type, l_a, l_b, l_data, (<- JR.getField this "scale")])])]))


def m_gear_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_first : JV := (<- JR.call (<- JR.getField this "joints") "get_1" #[(JR.toI (<- JR.call l_data "n_1" #[(JV.int 2)]))])
    let mut l_second : JV := (<- JR.call (<- JR.getField this "joints") "get_1" #[(JR.toI (<- JR.call l_data "n_1" #[(JV.int 3)]))])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_first l_second) (do pure (JR.not ((<- JR.cor (<- JR.instanceOf l_first "RevoluteJoint") (do pure (<- JR.instanceOf l_first "PrismaticJoint"))))))) (do pure (JR.not ((<- JR.cor (<- JR.instanceOf l_second "RevoluteJoint") (do pure (<- JR.instanceOf l_second "PrismaticJoint"))))))) then
        return (JR.asI (JV.int 0))
    let mut l_gear : JV := (<- JR.new "GearJointDef" #[])
    JR.setField l_gear "joint1" l_first
    JR.setField l_gear "joint2" l_second
    JR.setField l_gear "bodyA" (<- JR.call l_first "getBodyB_0" #[])
    JR.setField l_gear "bodyB" (<- JR.call l_second "getBodyB_0" #[])
    JR.setField l_gear "ratio" (<- JR.cond (<- JR.call (<- JR.call l_data "p_1" #[(JV.int 4)]) "isEmpty_0" #[]) (do pure (JV.int 1)) (do pure (JR.toF (<- JR.call l_data "n_1" #[(JV.int 4)]))))
    JR.setField l_gear "collideConnected" (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 5)])])
    return (JR.asI (<- JR.call this "add_1" #[(<- JR.call (<- JR.getField this "world") "createJoint_1" #[l_gear])]))


def m_sleeping_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer]) (do pure (JR.not (<- JR.call (<- JR.call this "body_1" #[l_layer]) "isAwake_0" #[]))))


def m_firstJointBody_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_id : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.cand (<- JR.cand (<- JR.call (<- JR.getField this "joints") "containsKey_1" #[l_id]) (do pure (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer]))) (do pure (<- JR.eq (<- JR.call (<- JR.call (<- JR.getField this "joints") "get_1" #[l_id]) "getBodyA_0" #[]) (<- JR.call this "body_1" #[l_layer]))))


def m_changeGravityY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "gravity_2" #[(<- JR.getField (<- JR.call (<- JR.getField this "world") "getGravity_0" #[]) "x"), (<- JR.call l_data "speedValue_2" #[(<- JR.getField (<- JR.call (<- JR.getField this "world") "getGravity_0" #[]) "y"), (JV.int 2)])])
    pure JV.null


def m_jointValue_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_property : JV := (JR.arg jargs 0)
    let mut l_id : JV := (JR.asI (JR.arg jargs 1))
    let mut l_joint : JV := (<- JR.call (<- JR.getField this "joints") "get_1" #[l_id])
    if JR.truth (<- JR.call (<- JR.getField this "drives") "containsKey_1" #[l_joint]) then
        let mut l_drive : JV := (<- JR.call (<- JR.getField this "drives") "get_1" #[l_joint])
        let jsw0 : JV := l_property
        let mut jfall0 := false
        repeat
            if jfall0 || JR.caseOf jsw0 #[(JV.str "MotorJointOffsetX")] then
                jfall0 := true
                return (JR.asD (<- JR.mul (<- JR.getField (<- JR.getField l_drive "offset") "x") (<- JR.getField this "scale")))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "MotorJointOffsetY")] then
                jfall0 := true
                return (JR.asD (<- JR.mul (<- JR.getField (<- JR.getField l_drive "offset") "y") (<- JR.getField this "scale")))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "MotorJointAngularOffset")] then
                jfall0 := true
                return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.getField l_drive "angle")]))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "MotorJointMaxForce")] then
                jfall0 := true
                return (JR.asD (<- JR.getField l_drive "force"))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "MotorJointMaxTorque")] then
                jfall0 := true
                return (JR.asD (<- JR.getField l_drive "torque"))
            if jfall0 || JR.caseOf jsw0 #[(JV.str "MotorJointCorrectionFactor")] then
                jfall0 := true
                return (JR.asD (<- JR.getField l_drive "correction"))
            if jfall0 || !(JR.caseOf jsw0 #[(JV.str "MotorJointOffsetX"), (JV.str "MotorJointOffsetY"), (JV.str "MotorJointAngularOffset"), (JV.str "MotorJointMaxForce"), (JV.str "MotorJointMaxTorque"), (JV.str "MotorJointCorrectionFactor")]) then
                jfall0 := true
                return (JR.asD (JV.double 0.0))
            break
        pure ()
    return (JR.asD (<- JR.callStatic "GDPhysicsJointSettings" "read_5" #[(<- JR.getField this "joints"), l_joint, l_property, (<- JR.getField this "scale"), (<- JR.getField this "inverseStep")]))


def m_adjustJoint_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_data : JV := (JR.arg jargs 1)
    let mut l_id : JV := (JR.asI (JR.toI (<- JR.call l_data "n_1" #[(JV.int 2)])))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "joints") "containsKey_1" #[l_id])) then
        return JV.null
    let mut l_joint : JV := (<- JR.call (<- JR.getField this "joints") "get_1" #[l_id])
    let mut l_property : JV := (<- JR.call l_type "substring_1" #[(<- JR.call (JV.str "Physics2::") "length_0" #[])])
    let _ := (<- JR.call (<- JR.call l_joint "getBodyA_0" #[]) "setAwake_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.call l_joint "getBodyB_0" #[]) "setAwake_1" #[(JV.bool true)])
    if JR.truth (<- JR.call l_property "startsWith_1" #[(JV.str "Enable")]) then
        let mut l_enabled : JV := (<- JR.callStatic "GDPhysicsJoints" "enabled_1" #[(<- JR.call l_data "p_1" #[(JV.int 3)])])
        if JR.truth (<- JR.instanceOf l_joint "RevoluteJoint") then
            if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "EnableRevoluteJointLimits")]) then
                let _ := (<- JR.call (l_joint) "enableLimit_1" #[l_enabled])
                pure ()
            else
                if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "EnableRevoluteJointMotor")]) then
                    let _ := (<- JR.call (l_joint) "enableMotor_1" #[l_enabled])
                    pure ()
            pure ()
        else
            if JR.truth (<- JR.instanceOf l_joint "PrismaticJoint") then
                if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "EnablePrismaticJointLimits")]) then
                    let _ := (<- JR.call (l_joint) "enableLimit_1" #[l_enabled])
                    pure ()
                else
                    if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "EnablePrismaticJointMotor")]) then
                        let _ := (<- JR.call (l_joint) "enableMotor_1" #[l_enabled])
                        pure ()
                pure ()
            else
                if JR.truth (<- JR.cand (<- JR.instanceOf l_joint "WheelJoint") (do pure (<- JR.call l_property "equals_1" #[(JV.str "EnableWheelJointMotor")]))) then
                    let _ := (<- JR.call (l_joint) "enableMotor_1" #[l_enabled])
                    pure ()
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "RevoluteJointLimits")]) (do pure (<- JR.instanceOf l_joint "RevoluteJoint"))) then
            let mut l_lower : JV := (JR.asF (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call l_data "n_1" #[(JV.int 3)])])))
            let mut l_upper : JV := (JR.asF (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call l_data "n_1" #[(JV.int 4)])])))
            if JR.truth (<- JR.le l_lower l_upper) then
                let _ := (<- JR.call (l_joint) "setLimits_2" #[l_lower, l_upper])
                pure ()
            pure ()
        else
            if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "PrismaticJointLimits")]) (do pure (<- JR.instanceOf l_joint "PrismaticJoint"))) then
                let mut l_lower : JV := (JR.asF (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 3)])) (<- JR.getField this "scale")))
                let mut l_upper : JV := (JR.asF (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 4)])) (<- JR.getField this "scale")))
                if JR.truth (<- JR.le l_lower l_upper) then
                    let _ := (<- JR.call (l_joint) "setLimits_2" #[l_lower, l_upper])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.call (<- JR.getField this "drives") "containsKey_1" #[l_joint]) then
                    let mut l_drive : JV := (<- JR.call (<- JR.getField this "drives") "get_1" #[l_joint])
                    if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "MotorJointOffset")]) then
                        let _ := (<- JR.call (<- JR.getField l_drive "offset") "set_2" #[(<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 3)])) (<- JR.getField this "scale")), (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 4)])) (<- JR.getField this "scale"))])
                        pure ()
                    else
                        let mut l_value : JV := (JR.asF (JR.toF (<- JR.call l_data "speedValue_2" #[(<- JR.call this "jointValue_2" #[l_property, l_id]), (JV.int 3)])))
                        if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "MotorJointMaxForce")]) (do pure (<- JR.ge l_value (JV.float 0.0)))) then
                            JR.setField l_drive "force" l_value
                            pure ()
                        else
                            if JR.truth (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "MotorJointMaxTorque")]) (do pure (<- JR.ge l_value (JV.float 0.0)))) then
                                JR.setField l_drive "torque" l_value
                                pure ()
                            else
                                if JR.truth (<- JR.cand (<- JR.cand (<- JR.call l_property "equals_1" #[(JV.str "MotorJointCorrectionFactor")]) (do pure (<- JR.ge l_value (JV.float 0.0)))) (do pure (<- JR.le l_value (JV.float 1.0)))) then
                                    JR.setField l_drive "correction" l_value
                                    pure ()
                                else
                                    if JR.truth (<- JR.call l_property "equals_1" #[(JV.str "MotorJointAngularOffset")]) then
                                        JR.setField l_drive "angle" (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_value]))
                                        pure ()
                        pure ()
                    pure ()
                else
                    let _ := (<- JR.callStatic "GDPhysicsJointSettings" "update_4" #[l_joint, l_property, (<- JR.call l_data "speedValue_2" #[(<- JR.call this "jointValue_2" #[l_property, l_id]), (JV.int 3)]), (<- JR.getField this "scale")])
                    pure ()
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_joint : JV := (JR.arg jargs 0)
    let jtemp14 : JV := (JR.inc (<- JR.getField this "sequence"))
    JR.setField this "sequence" jtemp14
    let mut l_id : JV := (JR.asI jtemp14)
    let _ := (<- JR.call (<- JR.getField this "joints") "put_2" #[l_id, l_joint])
    let _ := (<- JR.call (<- JR.call l_joint "getBodyB_0" #[]) "setAwake_1" #[(JV.bool true)])
    return (JR.asI l_id)


def m_mouse_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_force : JV := (JR.asD (JR.arg jargs 3))
    let mut l_frequency : JV := (JR.asD (JR.arg jargs 4))
    let mut l_damping : JV := (JR.asD (JR.arg jargs 5))
    let mut l_joint : JV := (<- JR.new "MouseJointDef" #[])
    JR.setField l_joint "bodyA" (<- JR.getField this "fixed")
    JR.setField l_joint "bodyB" (<- JR.getField (<- JR.call this "attach_2" #[l_layer, (<- JR.getField (<- JR.getField l_layer "gdObject") "name")]) "body")
    let _ := (<- JR.call (<- JR.getField l_joint "target") "set_1" #[(<- JR.call this "point_2" #[l_x, l_y])])
    JR.setField l_joint "maxForce" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_force]))
    JR.setField l_joint "frequencyHz" (<- JR.cond (<- JR.gt l_frequency (JV.double 0.0)) (do pure (JR.toF l_frequency)) (do pure (JV.int 1)))
    JR.setField l_joint "dampingRatio" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_damping]))
    return (JR.asI (<- JR.call this "add_1" #[(<- JR.call (<- JR.getField this "world") "createJoint_1" #[l_joint])]))


def m_target_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.getField this "joints") "get_1" #[l_id]) "MouseJoint") then
        let _ := (<- JR.call ((<- JR.call (<- JR.getField this "joints") "get_1" #[l_id])) "setTarget_1" #[(<- JR.call this "point_2" #[l_x, l_y])])
        pure ()
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.call (<- JR.getField this "joints") "containsKey_1" #[l_id]) then
        let mut l_joint : JV := (<- JR.call (<- JR.getField this "joints") "remove_1" #[l_id])
        let _ := (<- JR.call (<- JR.getField this "drives") "remove_1" #[l_joint])
        let _ := (<- JR.call (<- JR.getField this "world") "destroyJoint_1" #[l_joint])
        pure ()
    pure JV.null


def m_pivot_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_limit : JV := (JR.arg jargs 3)
    let mut l_reference : JV := (JR.asD (JR.arg jargs 4))
    let mut l_lower : JV := (JR.asD (JR.arg jargs 5))
    let mut l_upper : JV := (JR.asD (JR.arg jargs 6))
    let mut l_motor : JV := (JR.arg jargs 7)
    let mut l_speed : JV := (JR.asD (JR.arg jargs 8))
    let mut l_torque : JV := (JR.asD (JR.arg jargs 9))
    let mut l_joint : JV := (<- JR.new "RevoluteJointDef" #[])
    let _ := (<- JR.call l_joint "initialize_3" #[(<- JR.getField this "fixed"), (<- JR.getField (<- JR.call this "attach_2" #[l_layer, (<- JR.getField (<- JR.getField l_layer "gdObject") "name")]) "body"), (<- JR.call this "point_2" #[l_x, l_y])])
    JR.setField l_joint "referenceAngle" (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_reference]))
    JR.setField l_joint "enableLimit" l_limit
    JR.setField l_joint "lowerAngle" (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_lower]))
    JR.setField l_joint "upperAngle" (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_upper]))
    JR.setField l_joint "enableMotor" l_motor
    JR.setField l_joint "motorSpeed" (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[l_speed]))
    JR.setField l_joint "maxMotorTorque" (JR.toF l_torque)
    return (JR.asI (<- JR.call this "add_1" #[(<- JR.call (<- JR.getField this "world") "createJoint_1" #[l_joint])]))


def m_reactionForce_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "joints") "containsKey_1" #[l_id])) then
        return (JR.asD (JV.double 0.0))
    let mut l_force : JV := (<- JR.new "Vec2" #[])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "joints") "get_1" #[l_id]) "getReactionForce_2" #[(JV.int 60), l_force])
    return (JR.asD (JR.toD (<- JR.call l_force "length_0" #[])))


def m_body_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.getField (<- JR.call this "attach_2" #[l_layer, (<- JR.getField (<- JR.getField l_layer "gdObject") "name")]) "body")


def m_stationary_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.eq (<- JR.call (<- JR.call this "body_1" #[l_layer]) "getType_0" #[]) (<- JR.getStatic "BodyType" "STATIC"))


def m_stationaryMode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "body_1" #[l_layer]) "setType_1" #[(<- JR.getStatic "BodyType" "STATIC")])
    pure JV.null


def m_fixedRotation_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_fixed : JV := (JR.arg jargs 1)
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    if JR.truth (<- JR.ne (<- JR.call l_body "isFixedRotation_0" #[]) l_fixed) then
        if JR.truth l_fixed then
            let _ := (<- JR.call l_body "setAngularVelocity_1" #[(JV.int 0)])
            pure ()
        let _ := (<- JR.call l_body "setFixedRotation_1" #[l_fixed])
        let _ := (<- JR.call l_body "setAwake_1" #[(JV.bool true)])
        pure ()
    pure JV.null


def m_resizeCircle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_diameter : JV := (JR.asI (JR.arg jargs 1))
    let mut l_entry : JV := (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])
    if JR.truth (<- JR.cor (<- JR.eq l_entry JV.null) (do pure (JR.not (<- JR.getField (<- JR.getField l_entry "config") "circle")))) then
        return JV.null
    let mut l_circle : JV := (<- JR.new "CircleShape" #[])
    let _ := (<- JR.call (<- JR.getField l_circle "m_p") "set_1" #[(<- JR.call this "point_2" #[(<- JR.getField (<- JR.getField l_entry "config") "offsetX"), (<- JR.getField (<- JR.getField l_entry "config") "offsetY")])])
    JR.setField l_circle "m_radius" (JR.toF ((<- JR.div (<- JR.callStatic "Math" "max_2" #[(JV.double 0.1), (<- JR.mul (JR.toD l_diameter) (JV.double 0.5))]) (<- JR.getField this "scale"))))
    JR.setField (<- JR.getField (<- JR.getField l_entry "config") "fixture") "shape" l_circle
    let _ := (<- JR.call (<- JR.getField l_entry "body") "destroyFixture_1" #[(<- JR.call (<- JR.getField l_entry "body") "getFixtureList_0" #[])])
    let _ := (<- JR.call (<- JR.getField l_entry "body") "createFixture_1" #[(<- JR.getField (<- JR.getField l_entry "config") "fixture")])
    let _ := (<- JR.call (<- JR.getField l_entry "body") "setTransform_2" #[(<- JR.call this "center_1" #[(<- JR.getField l_layer "gdObject")]), (<- JR.call (<- JR.getField l_entry "body") "getAngle_0" #[])])
    pure JV.null


def m_velocity_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_velocityX : JV := (JR.arg jargs 1)
    let mut l_v : JV := (<- JR.call (<- JR.call this "body_1" #[l_layer]) "getLinearVelocity_0" #[])
    return (JR.asD (<- JR.mul ((<- JR.cond l_velocityX (do pure (<- JR.getField l_v "x")) (do pure (<- JR.getField l_v "y")))) (<- JR.getField this "scale")))


def m_velocity_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    let _ := (<- JR.call l_body "setLinearVelocity_1" #[(<- JR.call this "point_2" #[l_x, l_y])])
    let _ := (<- JR.call l_body "setAwake_1" #[(JV.bool true)])
    pure JV.null


def m_damping_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asD (<- JR.call (<- JR.call this "body_1" #[l_layer]) "getLinearDamping_0" #[]))


def m_damping_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.call this "body_1" #[l_layer]) "setLinearDamping_1" #[(JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), l_value]))])
    pure JV.null


def m_torque_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.asD (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.call this "body_1" #[l_layer]) "applyTorque_1" #[(JR.toF l_value)])
    pure JV.null


def m_dragging_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (<- JR.cand (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer]) (do pure (<- JR.gt (<- JR.getField (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer]) "dragId") (JV.int 0))))


def m_release_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call this "dragging_1" #[l_layer]) then
        let mut l_entry : JV := (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])
        let _ := (<- JR.call this "remove_1" #[(<- JR.getField l_entry "dragId")])
        JR.setField l_entry "dragId" (JV.int 0)
        pure ()
    pure JV.null


def m_dragButton_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer]) then
        JR.setField (<- JR.getField (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer]) "config") "button" l_name
        pure ()
    pure JV.null


def m_dragSetting_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_property : JV := (JR.arg jargs 1)
    let mut l_value : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer])) then
        return JV.null
    let mut l_config : JV := (<- JR.getField (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer]) "config")
    if JR.truth (<- JR.call (JV.str "SetMaxForce") "equals_1" #[l_property]) then
        JR.setField l_config "force" l_value
        pure ()
    if JR.truth (<- JR.call (JV.str "SetFrequency") "equals_1" #[l_property]) then
        JR.setField l_config "frequency" l_value
        pure ()
    if JR.truth (<- JR.call (JV.str "SetDamping") "equals_1" #[l_property]) then
        JR.setField l_config "damping" l_value
        pure ()
    pure JV.null


def m_mass_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer])) (do pure (JR.not (<- JR.call (<- JR.getField this "templates") "containsKey_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "name")])))) then
        return (JR.asD (JV.double 0.0))
    let mut l_body : JV := (<- JR.call this "body_1" #[l_layer])
    let _ := (<- JR.call l_body "setAwake_1" #[(JV.bool true)])
    return (JR.asD (<- JR.call l_body "getMass_0" #[]))


def m_massCenter_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_horizontal : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer])) (do pure (JR.not (<- JR.call (<- JR.getField this "templates") "containsKey_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "name")])))) then
        return (JR.asD (JR.toD (<- JR.cond l_horizontal (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "CenterX_0" #[])) (do pure (<- JR.call (<- JR.getField l_layer "gdObject") "CenterY_0" #[])))))
    let mut l_center : JV := (<- JR.call (<- JR.call this "body_1" #[l_layer]) "getWorldCenter_0" #[])
    return (JR.asD (<- JR.mul ((<- JR.cond l_horizontal (do pure (<- JR.getField l_center "x")) (do pure (<- JR.getField l_center "y")))) (<- JR.getField this "scale")))


def m_impulseToward_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_magnitude : JV := (JR.asD (JR.arg jargs 1))
    let mut l_x : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y : JV := (JR.asD (JR.arg jargs 3))
    let mut l_px : JV := (JR.asD (JR.arg jargs 4))
    let mut l_py : JV := (JR.asD (JR.arg jargs 5))
    let mut l_position : JV := (<- JR.call (<- JR.call this "body_1" #[l_layer]) "getPosition_0" #[])
    let mut l_angle : JV := (JR.asD (<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub (<- JR.div l_y (JR.toD (<- JR.getField this "scale"))) (<- JR.getField l_position "y")), (<- JR.sub (<- JR.div l_x (JR.toD (<- JR.getField this "scale"))) (<- JR.getField l_position "x"))]))
    let _ := (<- JR.call this "impulseAt_5" #[l_layer, (<- JR.mul l_magnitude (<- JR.callStatic "Math" "cos_1" #[l_angle])), (<- JR.mul l_magnitude (<- JR.callStatic "Math" "sin_1" #[l_angle])), l_px, l_py])
    pure JV.null


def m_impulseAt_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_px : JV := (JR.asD (JR.arg jargs 3))
    let mut l_py : JV := (JR.asD (JR.arg jargs 4))
    let _ := (<- JR.call (<- JR.call this "body_1" #[l_layer]) "applyLinearImpulse_2" #[(<- JR.new "Vec2" #[(JR.toF l_x), (JR.toF l_y)]), (<- JR.call this "point_2" #[l_px, l_py])])
    pure JV.null


def m_forceAt_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asD (JR.arg jargs 1))
    let mut l_y : JV := (JR.asD (JR.arg jargs 2))
    let mut l_px : JV := (JR.asD (JR.arg jargs 3))
    let mut l_py : JV := (JR.asD (JR.arg jargs 4))
    let _ := (<- JR.call (<- JR.call this "body_1" #[l_layer]) "applyForce_2" #[(<- JR.new "Vec2" #[(JR.toF l_x), (JR.toF l_y)]), (<- JR.call this "point_2" #[l_px, l_py])])
    pure JV.null


def m_dynamic_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField (<- JR.call this "attach_2" #[l_layer, (<- JR.getField (<- JR.getField l_layer "gdObject") "name")]) "body") "setType_1" #[(<- JR.getStatic "BodyType" "DYNAMIC")])
    pure JV.null


def m_force_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_strength : JV := (JR.asD (JR.arg jargs 1))
    let mut l_x : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y : JV := (JR.asD (JR.arg jargs 3))
    let mut l_px : JV := (JR.asD (JR.arg jargs 4))
    let mut l_py : JV := (JR.asD (JR.arg jargs 5))
    let mut l_body : JV := (<- JR.getField (<- JR.call this "attach_2" #[l_layer, (<- JR.getField (<- JR.getField l_layer "gdObject") "name")]) "body")
    let mut l_direction : JV := (<- JR.call (<- JR.call this "point_2" #[l_x, l_y]) "sub_1" #[(<- JR.call l_body "getPosition_0" #[])])
    if JR.truth (<- JR.gt (<- JR.call l_direction "normalize_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call l_body "applyForce_2" #[(<- JR.call l_direction "mulLocal_1" #[(JR.toF l_strength)]), (<- JR.call this "point_2" #[l_px, l_py])])
        pure ()
    pure JV.null


def m_touching_3_GDGameLayer_ArrayList_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_others : JV := (JR.arg jargs 1)
    let mut l_started : JV := (JR.arg jargs 2)
    for jeach1 in (<- JR.elements l_others) do
        let mut l_other : JV := jeach1
        if JR.truth (<- JR.call this "touching_3" #[l_layer, l_other, l_started]) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def m_touching_3_GDGameLayer_GDGameLayer_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_other : JV := (JR.arg jargs 1)
    let mut l_started : JV := (JR.arg jargs 2)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_layer])) then
        return (JV.bool false)
    let mut l_entry : JV := (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])
    if JR.truth (JR.not (<- JR.getField l_entry "trackingContacts")) then
        JR.setField l_entry "trackingContacts" (JV.bool true)
        let _ := (<- JR.call (<- JR.getField l_entry "contacts") "sample_1" #[(<- JR.getField l_entry "body")])
        pure ()
    return (<- JR.cand (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_other]) (do pure (<- JR.call (<- JR.getField l_entry "contacts") "touching_2" #[(<- JR.getField (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_other]) "body"), l_started])))


def m_step_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_state : JV := (JR.arg jargs 0)
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "contactQueries") "clear_0" #[])
    let mut l_it : JV := (<- JR.call (<- JR.call (<- JR.getField this "bodies") "keySet_0" #[]) "iterator_0" #[])
    repeat
        if !(JR.truth (<- JR.call l_it "hasNext_0" #[])) then break
        let mut l_layer : JV := (<- JR.call l_it "next_0" #[])
        let mut l_entry : JV := (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])
        if JR.truth (<- JR.cand (<- JR.eq (<- JR.getField l_entry "seen") (<- JR.getField this "frame")) (do pure (JR.not (<- JR.call l_layer "isDestroyed_0" #[])))) then
            let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
            let mut l_moved : JV := (<- JR.cand ((<- JR.cor (<- JR.ne (<- JR.getField l_entry "x") (<- JR.call l_anyType "X_0" #[])) (do pure (<- JR.ne (<- JR.getField l_entry "y") (<- JR.call l_anyType "Y_0" #[]))))) (do pure (<- JR.gt (<- JR.call (<- JR.getField l_state "eventForces") "speed_1" #[l_layer]) (JV.double 0.0))))
            if JR.truth (<- JR.cor l_moved (do pure (<- JR.ne (<- JR.getField l_entry "angle") (<- JR.call l_anyType "Angle_0" #[])))) then
                let mut l_position : JV := (<- JR.cond l_moved (do pure (<- JR.call this "center_1" #[l_anyType])) (do pure (<- JR.call (<- JR.getField l_entry "body") "getPosition_0" #[])))
                let _ := (<- JR.call (<- JR.getField l_entry "body") "setTransform_2" #[l_position, (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call l_anyType "Angle_0" #[])]))])
                let _ := (<- JR.call (<- JR.getField l_entry "body") "setAwake_1" #[(JV.bool true)])
                pure ()
            pure ()
        if JR.truth (<- JR.cor (<- JR.ne (<- JR.getField l_entry "seen") (<- JR.getField this "frame")) (do pure (<- JR.call l_layer "isDestroyed_0" #[]))) then
            let mut l_joints : JV := (<- JR.call (<- JR.call (<- JR.getField this "joints") "values_0" #[]) "iterator_0" #[])
            repeat
                if !(JR.truth (<- JR.call l_joints "hasNext_0" #[])) then break
                let mut l_joint : JV := (<- JR.call l_joints "next_0" #[])
                if JR.truth (<- JR.cor (<- JR.eq (<- JR.call l_joint "getBodyB_0" #[]) (<- JR.getField l_entry "body")) (do pure (<- JR.eq (<- JR.call l_joint "getBodyA_0" #[]) (<- JR.getField l_entry "body")))) then
                    let _ := (<- JR.call (<- JR.getField this "drives") "remove_1" #[l_joint])
                    let _ := (<- JR.call l_joints "remove_0" #[])
                    pure ()
                pure ()
            let _ := (<- JR.call (<- JR.getField this "world") "destroyBody_1" #[(<- JR.getField l_entry "body")])
            let _ := (<- JR.call l_it "remove_0" #[])
            continue
        let mut l_config : JV := (<- JR.getField l_entry "config")
        if JR.truth (JR.not (<- JR.call (<- JR.getField l_config "activationName") "isEmpty_0" #[])) then
            let mut l_active : JV := (<- JR.call l_state "enabled_2" #[l_layer, (<- JR.getField l_config "activationName")])
            if JR.truth (<- JR.ne (<- JR.call (<- JR.getField l_entry "body") "isActive_0" #[]) l_active) then
                if JR.truth l_active then
                    let _ := (<- JR.call (<- JR.getField l_entry "body") "setTransform_2" #[(<- JR.call this "center_1" #[(<- JR.getField l_layer "gdObject")]), (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call (<- JR.getField l_layer "gdObject") "Angle_0" #[])]))])
                    let _ := (<- JR.call (<- JR.getField l_entry "body") "setAwake_1" #[(JV.bool true)])
                    pure ()
                let _ := (<- JR.call (<- JR.getField l_entry "body") "setActive_1" #[l_active])
                pure ()
            if JR.truth (JR.not l_active) then
                if JR.truth (<- JR.gt (<- JR.getField l_entry "dragId") (JV.int 0)) then
                    let _ := (<- JR.call this "remove_1" #[(<- JR.getField l_entry "dragId")])
                    JR.setField l_entry "dragId" (JV.int 0)
                    pure ()
                let _ := (<- JR.call (<- JR.getField l_entry "contacts") "begin_1" #[(<- JR.getField l_entry "body")])
                continue
            pure ()
        if JR.truth (<- JR.getField l_entry "trackingContacts") then
            let _ := (<- JR.call (<- JR.getField this "contactQueries") "add_1" #[l_entry])
            pure ()
        if JR.truth (JR.not (<- JR.getField l_config "draggable")) then
            continue
        if JR.truth (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.getField l_entry "dragId") (JV.int 0)) (do pure (<- JR.getField l_state "touchStarted"))) (do pure (<- JR.call l_state "pointerDown_1" #[(<- JR.getField l_config "button")]))) then
            JR.setField l_entry "dragPointer" (<- JR.call l_state "physicsPress_1" #[l_layer])
            if JR.truth (<- JR.ne (<- JR.getField l_entry "dragPointer") (<- JR.getStatic "GDInstructionState" "NO_PHYSICS_POINTER")) then
                JR.setField l_entry "dragId" (<- JR.call this "mouse_6" #[l_layer, (<- JR.call l_state "physicsPointer_4" #[l_layer, (<- JR.getField l_entry "dragPointer"), (JV.bool true), (JV.bool true)]), (<- JR.call l_state "physicsPointer_4" #[l_layer, (<- JR.getField l_entry "dragPointer"), (JV.bool true), (JV.bool false)]), (<- JR.getField l_config "force"), (<- JR.getField l_config "frequency"), (<- JR.getField l_config "damping")])
                pure ()
            pure ()
        if JR.truth (<- JR.gt (<- JR.getField l_entry "dragId") (JV.int 0)) then
            if JR.truth (<- JR.cand (<- JR.call l_state "pointerDown_1" #[(<- JR.getField l_config "button")]) (do pure (<- JR.call l_state "physicsHeld_1" #[(<- JR.getField l_entry "dragPointer")]))) then
                let _ := (<- JR.call this "target_3" #[(<- JR.getField l_entry "dragId"), (<- JR.call l_state "physicsPointer_4" #[l_layer, (<- JR.getField l_entry "dragPointer"), (JV.bool false), (JV.bool true)]), (<- JR.call l_state "physicsPointer_4" #[l_layer, (<- JR.getField l_entry "dragPointer"), (JV.bool false), (JV.bool false)])])
                pure ()
            else
                let _ := (<- JR.call this "remove_1" #[(<- JR.getField l_entry "dragId")])
                JR.setField l_entry "dragId" (JV.int 0)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.le l_elapsed (JV.long 0)) then
        return JV.null
    if JR.truth (<- JR.eq (<- JR.getField this "rate") (JV.double 0.0)) then
        let _ := (<- JR.call (<- JR.getField this "world") "clearForces_0" #[])
        return JV.null
    let mut l_seconds : JV := (JR.asF (JR.toF ((<- JR.div (<- JR.mul (<- JR.callStatic "Math" "min_2" #[(JV.int 100), l_elapsed]) (<- JR.getField this "rate")) (JV.int 1000)))))
    for jeach2 in (<- JR.elements (<- JR.getField this "contactQueries")) do
        let mut l_entry : JV := jeach2
        let _ := (<- JR.call (<- JR.getField l_entry "contacts") "begin_1" #[(<- JR.getField l_entry "body")])
        pure ()
    let mut l_steps : JV := (JR.asI (<- JR.callStatic "Math" "min_2" #[(JV.int 60), (<- JR.callStatic "Math" "max_2" #[(JV.int 1), (JR.toI (<- JR.callStatic "Math" "ceil_1" #[(<- JR.mul l_seconds (JV.float 60.0))]))])]))
    if true then
        let mut l_frameIndex : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_frameIndex l_steps)) then break
            if JR.truth (JR.not (<- JR.call (<- JR.getField this "drives") "isEmpty_0" #[])) then
                for jeach3 in (<- JR.elements (<- JR.call (<- JR.getField this "drives") "keySet_0" #[])) do
                    let mut l_joint : JV := jeach3
                    let _ := (<- JR.call (<- JR.call (<- JR.getField this "drives") "get_1" #[l_joint]) "step_2" #[l_joint, (<- JR.div l_seconds (JR.toF l_steps))])
                    pure ()
                pure ()
            if JR.truth (<- JR.gt l_seconds (JV.float 0.0)) then
                JR.setField this "inverseStep" (JR.asF (<- JR.div (JR.toF l_steps) l_seconds))
                pure ()
            let _ := (<- JR.call (<- JR.getField this "pool") "step_4" #[(<- JR.getField this "world"), (<- JR.div l_seconds (JR.toF l_steps)), (JV.int 8), (JV.int 4)])
            for jeach4 in (<- JR.elements (<- JR.getField this "contactQueries")) do
                let mut l_entry : JV := jeach4
                let _ := (<- JR.call (<- JR.getField l_entry "contacts") "sample_1" #[(<- JR.getField l_entry "body")])
                pure ()
            l_frameIndex := (JR.inc l_frameIndex)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "world") "clearForces_0" #[])
    for jeach5 in (<- JR.elements (<- JR.call (<- JR.getField this "bodies") "keySet_0" #[])) do
        let mut l_layer : JV := jeach5
        let mut l_entry : JV := (<- JR.call (<- JR.getField this "bodies") "get_1" #[l_layer])
        if JR.truth (<- JR.cor (JR.not (<- JR.call (<- JR.getField l_entry "body") "isActive_0" #[])) (do pure (<- JR.eq (<- JR.call (<- JR.getField l_entry "body") "getType_0" #[]) (<- JR.getStatic "BodyType" "STATIC")))) then
            continue
        let mut l_anyType : JV := (<- JR.getField l_layer "gdObject")
        let mut l_position : JV := (<- JR.call (<- JR.getField l_entry "body") "getPosition_0" #[])
        JR.setField l_entry "x" (<- JR.callStatic "Math" "round_1" #[(<- JR.sub (<- JR.mul (<- JR.getField l_position "x") (<- JR.getField this "scale")) (<- JR.mul (JR.toF (<- JR.getField l_anyType "width")) (JV.float 0.5)))])
        JR.setField l_entry "y" (<- JR.callStatic "Math" "round_1" #[(<- JR.sub (<- JR.mul (<- JR.getField l_position "y") (<- JR.getField this "scale")) (<- JR.mul (JR.toF (<- JR.getField l_anyType "height")) (JV.float 0.5)))])
        JR.setField l_entry "angle" (JR.toS (<- JR.callStatic "Math" "round_1" #[(<- JR.rem (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.call (<- JR.getField l_entry "body") "getAngle_0" #[])]) (JV.double 360.0))]))
        let _ := (<- JR.call l_layer "setPosition_3" #[(<- JR.getField l_entry "x"), (<- JR.getField l_entry "y"), (<- JR.call l_layer "getZP_0" #[])])
        if JR.truth (<- JR.ne (<- JR.getField l_entry "angle") (<- JR.call l_anyType "Angle_0" #[])) then
            let _ := (<- JR.call l_anyType "setAngle_2" #[(<- JR.getField l_entry "angle"), l_layer])
            pure ()
        let _ := (<- JR.call l_layer "updateGDObject_1" #[l_elapsed])
        JR.setField l_entry "angle" (<- JR.call l_anyType "Angle_0" #[])
        pure ()
    for jeach6 in (<- JR.elements (<- JR.call (<- JR.getField this "cameraTargets") "keySet_0" #[])) do
        let mut l_camera : JV := jeach6
        let mut l_target : JV := (<- JR.call (<- JR.getField this "cameraTargets") "get_1" #[l_camera])
        if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "bodies") "containsKey_1" #[l_target]) (do pure (JR.not (<- JR.call l_target "isDestroyed_0" #[])))) then
            let mut l_focus : JV := (<- JR.getField l_target "gdObject")
            let mut l_util : JV := (<- JR.callStatic "GDUtil" "getInstance_0" #[])
            let _ := (<- JR.call l_state "centerWorldView_3" #[l_camera, (<- JR.sub (<- JR.add (<- JR.call l_focus "X_0" #[]) (<- JR.div (<- JR.getField l_focus "width") (JV.int 2))) (<- JR.div (<- JR.call l_util "SceneWindowWidth_0" #[]) (JV.int 2))), (<- JR.sub (<- JR.add (<- JR.call l_focus "Y_0" #[]) (<- JR.div (<- JR.getField l_focus "height") (JV.int 2))) (<- JR.div (<- JR.call l_util "SceneWindowHeight_0" #[]) (JV.int 2)))])
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "cameraTargets") "clear_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPhysicsWorld",
    javaName := "org.allbinary.game.canvas.GDPhysicsWorld",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("pool", JV.null), ("world", JV.null), ("fixed", JV.null), ("bodies", JV.null), ("contactQueries", JV.null), ("joints", JV.null), ("cameraTargets", JV.null), ("templates", JV.null), ("sequence", (JV.int 0)), ("scale", (JV.float 0.0)), ("rate", (JV.double 0.0)), ("frame", (JV.int 0)), ("drives", JV.null), ("inverseStep", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("followCamera_2", #["String", "GDGameLayer"], false, m_followCamera_2), 
        ("timeScale_0", #[], false, m_timeScale_0), 
        ("timeScale_1", #["double"], false, m_timeScale_1), 
        ("gravity_2", #["double", "double"], false, m_gravity_2), 
        ("ready_0", #[], false, m_ready_0), 
        ("restorePlacement_1", #["GDGameLayer"], false, m_restorePlacement_1), 
        ("begin_3", #["double", "double", "double"], false, m_begin_3), 
        ("bind_24", #["BasicArrayList", "String", "String", "String", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "boolean", "boolean", "boolean", "int", "int", "boolean", "String", "double", "double", "double"], false, m_bind_24), 
        ("configureActivation_2", #["String", "String"], false, m_configureActivation_2), 
        ("anchor_4", #["String", "String", "double", "double"], false, m_anchor_4), 
        ("hasAnchor_2", #["GDGameLayer", "String"], false, m_hasAnchor_2), 
        ("anchorValue_3", #["GDGameLayer", "String", "boolean"], false, m_anchorValue_3), 
        ("point_2", #["double", "double"], false, m_point_2), 
        ("center_1", #["GDObject"], false, m_center_1), 
        ("attach_2", #["GDGameLayer", "String"], false, m_attach_2), 
        ("connect_4", #["String", "GDGameLayer", "GDGameLayer", "GDInstruction"], false, m_connect_4), 
        ("gear_1", #["GDInstruction"], false, m_gear_1), 
        ("sleeping_1", #["GDGameLayer"], false, m_sleeping_1), 
        ("firstJointBody_2", #["GDGameLayer", "int"], false, m_firstJointBody_2), 
        ("changeGravityY_1", #["GDInstruction"], false, m_changeGravityY_1), 
        ("jointValue_2", #["String", "int"], false, m_jointValue_2), 
        ("adjustJoint_2", #["String", "GDInstruction"], false, m_adjustJoint_2), 
        ("add_1", #["Joint"], false, m_add_1), 
        ("mouse_6", #["GDGameLayer", "double", "double", "double", "double", "double"], false, m_mouse_6), 
        ("target_3", #["int", "double", "double"], false, m_target_3), 
        ("remove_1", #["int"], false, m_remove_1), 
        ("pivot_10", #["GDGameLayer", "double", "double", "boolean", "double", "double", "double", "boolean", "double", "double"], false, m_pivot_10), 
        ("reactionForce_1", #["int"], false, m_reactionForce_1), 
        ("body_1", #["GDGameLayer"], false, m_body_1), 
        ("stationary_1", #["GDGameLayer"], false, m_stationary_1), 
        ("stationaryMode_1", #["GDGameLayer"], false, m_stationaryMode_1), 
        ("fixedRotation_2", #["GDGameLayer", "boolean"], false, m_fixedRotation_2), 
        ("resizeCircle_2", #["GDGameLayer", "int"], false, m_resizeCircle_2), 
        ("velocity_2", #["GDGameLayer", "boolean"], false, m_velocity_2), 
        ("velocity_3", #["GDGameLayer", "double", "double"], false, m_velocity_3), 
        ("damping_1", #["GDGameLayer"], false, m_damping_1), 
        ("damping_2", #["GDGameLayer", "double"], false, m_damping_2), 
        ("torque_2", #["GDGameLayer", "double"], false, m_torque_2), 
        ("dragging_1", #["GDGameLayer"], false, m_dragging_1), 
        ("release_1", #["GDGameLayer"], false, m_release_1), 
        ("dragButton_2", #["GDGameLayer", "String"], false, m_dragButton_2), 
        ("dragSetting_3", #["GDGameLayer", "String", "double"], false, m_dragSetting_3), 
        ("mass_1", #["GDGameLayer"], false, m_mass_1), 
        ("massCenter_2", #["GDGameLayer", "boolean"], false, m_massCenter_2), 
        ("impulseToward_6", #["GDGameLayer", "double", "double", "double", "double", "double"], false, m_impulseToward_6), 
        ("impulseAt_5", #["GDGameLayer", "double", "double", "double", "double"], false, m_impulseAt_5), 
        ("forceAt_5", #["GDGameLayer", "double", "double", "double", "double"], false, m_forceAt_5), 
        ("dynamic_1", #["GDGameLayer"], false, m_dynamic_1), 
        ("force_6", #["GDGameLayer", "double", "double", "double", "double", "double"], false, m_force_6), 
        ("touching_3", #["GDGameLayer", "ArrayList", "boolean"], false, m_touching_3_GDGameLayer_ArrayList_boolean), 
        ("touching_3", #["GDGameLayer", "GDGameLayer", "boolean"], false, m_touching_3_GDGameLayer_GDGameLayer_boolean), 
        ("step_2", #["GDInstructionState", "long"], false, m_step_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPhysicsWorld


namespace jclass_GDPhysicsWorld_Config

def jfields (this : JV) : JM JV := do
    JR.setField this "activationName" (JV.str "")
    JR.setField this "body" (<- JR.new "BodyDef" #[])
    JR.setField this "fixture" (<- JR.new "FixtureDef" #[])
    JR.setField this "anchors" (<- JR.new "HashMap" #[])
    JR.setField this "button" (JV.str "Left")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDPhysicsWorld_Config",
    javaName := "org.allbinary.game.canvas.GDPhysicsWorld$Config",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("activationName", JV.null), ("body", JV.null), ("fixture", JV.null), ("anchors", JV.null), ("circle", (JV.bool false)), ("width", (JV.double 0.0)), ("height", (JV.double 0.0)), ("offsetX", (JV.double 0.0)), ("offsetY", (JV.double 0.0)), ("draggable", (JV.bool false)), ("button", JV.null), ("force", (JV.double 0.0)), ("frequency", (JV.double 0.0)), ("damping", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPhysicsWorld_Config


namespace jclass_GDPhysicsWorld_Entry

def jfields (this : JV) : JM JV := do
    JR.setField this "dragPointer" (JR.asI (<- JR.getStatic "GDInstructionState" "NO_PHYSICS_POINTER"))
    JR.setField this "contacts" (<- JR.new "GDPhysicsContacts" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_body : JV := (JR.arg jargs 0)
    let mut l_config : JV := (JR.arg jargs 1)
    let mut l_anyType : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "body" l_body
    JR.setField this "config" l_config
    JR.setField this "x" (JR.asI (<- JR.call l_anyType "X_0" #[]))
    JR.setField this "y" (JR.asI (<- JR.call l_anyType "Y_0" #[]))
    JR.setField this "angle" (<- JR.call l_anyType "Angle_0" #[])
    pure this

initialize JR.registerClass {
    name := "GDPhysicsWorld_Entry",
    javaName := "org.allbinary.game.canvas.GDPhysicsWorld$Entry",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("body", JV.null), ("config", JV.null), ("x", (JV.int 0)), ("y", (JV.int 0)), ("angle", (JV.short 0)), ("seen", (JV.int 0)), ("dragId", (JV.int 0)), ("dragPointer", (JV.int 0)), ("trackingContacts", (JV.bool false)), ("contacts", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_3", #["Body", "Config", "GDObject"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPhysicsWorld_Entry


namespace jclass_GDPhysicsWorld_Drive

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_step_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_joint : JV := (JR.arg jargs 0)
    let mut l_dt : JV := (JR.asF (JR.arg jargs 1))
    let mut l_a : JV := (<- JR.call l_joint "getBodyA_0" #[])
    let mut l_b : JV := (<- JR.call l_joint "getBodyB_0" #[])
    let mut l_target : JV := (<- JR.call l_a "getWorldPoint_1" #[(<- JR.getField this "offset")])
    let mut l_error : JV := (<- JR.call l_target "sub_1" #[(<- JR.call l_b "getPosition_0" #[])])
    let mut l_desired : JV := (<- JR.call (<- JR.call (<- JR.call l_error "mulLocal_1" #[(<- JR.div (<- JR.getField this "correction") l_dt)]) "addLocal_1" #[(<- JR.call l_a "getLinearVelocityFromWorldPoint_1" #[l_target])]) "subLocal_1" #[(<- JR.call l_b "getLinearVelocity_0" #[])])
    let mut l_speed : JV := (JR.asF (<- JR.call l_desired "normalize_0" #[]))
    let mut l_arm : JV := (JR.asF (<- JR.callStatic "Vec2" "cross_2" #[(<- JR.call l_target "sub_1" #[(<- JR.call l_a "getWorldCenter_0" #[])]), l_desired]))
    let mut l_inverse : JV := (JR.asF (<- JR.add (<- JR.add (<- JR.getField l_a "m_invMass") (<- JR.getField l_b "m_invMass")) (<- JR.mul (<- JR.mul l_arm l_arm) (<- JR.getField l_a "m_invI"))))
    if JR.truth (<- JR.cand (<- JR.gt l_inverse (JV.float 0.0)) (do pure (<- JR.gt l_speed (JV.float 0.0)))) then
        let mut l_impulse : JV := (<- JR.call l_desired "mulLocal_1" #[(<- JR.callStatic "Math" "min_2" #[(<- JR.mul (<- JR.getField this "force") l_dt), (<- JR.div l_speed l_inverse)])])
        let _ := (<- JR.call l_b "applyLinearImpulse_2" #[l_impulse, (<- JR.call l_b "getWorldCenter_0" #[])])
        let _ := (<- JR.call l_a "applyLinearImpulse_2" #[(<- JR.call l_impulse "negate_0" #[]), l_target])
        pure ()
    let mut l_angularInverse : JV := (JR.asF (<- JR.add (<- JR.getField l_a "m_invI") (<- JR.getField l_b "m_invI")))
    if JR.truth (<- JR.gt l_angularInverse (JV.float 0.0)) then
        let mut l_delta : JV := (JR.asF (<- JR.sub (<- JR.add (<- JR.call l_a "getAngle_0" #[]) (<- JR.getField this "angle")) (<- JR.call l_b "getAngle_0" #[])))
        let mut l_required : JV := (JR.asF (<- JR.div ((<- JR.sub (<- JR.add (<- JR.div (<- JR.mul l_delta (<- JR.getField this "correction")) l_dt) (<- JR.call l_a "getAngularVelocity_0" #[])) (<- JR.call l_b "getAngularVelocity_0" #[]))) l_angularInverse))
        let mut l_impulse : JV := (JR.asF (<- JR.callStatic "Math" "max_2" #[(<- JR.mul (JR.neg (<- JR.getField this "torque")) l_dt), (<- JR.callStatic "Math" "min_2" #[(<- JR.mul (<- JR.getField this "torque") l_dt), l_required])]))
        let _ := (<- JR.call l_b "applyAngularImpulse_1" #[l_impulse])
        let _ := (<- JR.call l_a "applyAngularImpulse_1" #[(JR.neg l_impulse)])
        pure ()
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_data : JV := (JR.arg jargs 0)
    let mut l_scale : JV := (JR.asF (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "offset" (<- JR.new "Vec2" #[(<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 3)])) l_scale), (<- JR.div (JR.toF (<- JR.call l_data "n_1" #[(JV.int 4)])) l_scale)])
    JR.setField this "angle" (JR.toF (<- JR.callStatic "Math" "toRadians_1" #[(<- JR.call l_data "n_1" #[(JV.int 5)])]))
    JR.setField this "force" (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 6)])]))
    JR.setField this "torque" (JR.asF (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.call l_data "n_1" #[(JV.int 7)])])))
    JR.setField this "correction" (JR.asF (<- JR.cond (<- JR.call (<- JR.call l_data "p_1" #[(JV.int 8)]) "isEmpty_0" #[]) (do pure (JV.float 0.3)) (do pure (JR.toF (<- JR.callStatic "Math" "max_2" #[(JV.int 0), (<- JR.callStatic "Math" "min_2" #[(JV.int 1), (<- JR.call l_data "n_1" #[(JV.int 8)])])])))))
    pure this

initialize JR.registerClass {
    name := "GDPhysicsWorld_Drive",
    javaName := "org.allbinary.game.canvas.GDPhysicsWorld$Drive",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("offset", JV.null), ("angle", (JV.float 0.0)), ("force", (JV.float 0.0)), ("torque", (JV.float 0.0)), ("correction", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("step_2", #["Joint", "float"], false, m_step_2), 
        ("jinit_2", #["GDInstruction", "float"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPhysicsWorld_Drive


