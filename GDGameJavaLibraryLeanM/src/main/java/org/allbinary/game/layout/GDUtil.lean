-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "randomFactory" (<- JR.callStatic "MyRandomFactory" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (<- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (<- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "globalsGameTickTimeDelayHelper" (<- JR.new "GameTickTimeDelayHelper" #[(<- JR.callStatic "System" "currentTimeMillis_0" #[])])
    JR.setField this "resizeMode" (JV.str "")
    JR.setField this "currentSceneName" (JV.str "")
    JR.setField this "fStringMaker" (<- JR.new "StringMaker" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDUtil" "instance" (<- JR.new "GDUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDUtil" "instance")


def m_TimeDelta_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asD (<- JR.mul (<- JR.getField (<- JR.getField this "globalsGameTickTimeDelayHelper") "timeDelta") (JV.double 0.001)))


def m_setAdaptResolution_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_enabled : JV := (JR.arg jargs 0)
    let mut l_projectWidth : JV := (JR.asI (JR.arg jargs 1))
    let mut l_projectHeight : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.cand l_enabled (do pure (<- JR.eq (<- JR.getField this "resolutionWidth") (JV.int 0)))) then
        let _ := (<- JR.call this "setResolution_2" #[l_projectWidth, l_projectHeight])
        pure ()
    JR.setField this "adaptResolution" l_enabled
    pure JV.null


def m_setResizeMode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mode : JV := (JR.arg jargs 0)
    JR.setField this "resizeMode" l_mode
    pure JV.null


def m_mouseInsideCanvas_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (<- JR.call this "MouseX_0" #[]))
    let mut l_y : JV := (JR.asI (<- JR.call this "MouseY_0" #[]))
    return (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ge l_x (JV.int 0)) (do pure (<- JR.ge l_y (JV.int 0)))) (do pure (<- JR.lt l_x (<- JR.call this "ScreenWidth_0" #[])))) (do pure (<- JR.lt l_y (<- JR.call (<- JR.getField this "gameTickDisplayInfoSingleton") "getLastHeight_0" #[]))))


def m_setResolution_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    if JR.truth (<- JR.cand (<- JR.gt l_width (JV.int 0)) (do pure (<- JR.gt l_height (JV.int 0)))) then
        JR.setField this "resolutionWidth" (JR.asI l_width)
        JR.setField this "resolutionHeight" (JR.asI l_height)
        pure ()
    pure JV.null


def m_resetResolution_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "adaptResolution" (JV.bool false)
    JR.setField this "resizeMode" (JV.str "")
    JR.setField this "resolutionWidth" (JR.asI (JV.int 0))
    JR.setField this "resolutionHeight" (JR.asI (JV.int 0))
    pure JV.null


def m_ScreenWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "gameTickDisplayInfoSingleton") "getLastWidth_0" #[]))


def m_setCurrentSceneName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "currentSceneName" l_name
    pure JV.null


def m_CurrentSceneName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "currentSceneName")


def m_SceneWindowWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_physical : JV := (JR.asI (<- JR.call (<- JR.getField this "gameTickDisplayInfoSingleton") "getLastWidth_0" #[]))
    let mut l_other : JV := (JR.asI (<- JR.call (<- JR.getField this "gameTickDisplayInfoSingleton") "getLastHeight_0" #[]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.getField this "adaptResolution") (do pure (<- JR.gt (<- JR.getField this "resolutionHeight") (JV.int 0)))) (do pure (<- JR.gt l_physical (JV.int 0)))) (do pure (<- JR.gt l_other (JV.int 0)))) (do pure ((<- JR.cor (<- JR.call (JV.str "adaptWidth") "equals_1" #[(<- JR.getField this "resizeMode")]) (do pure ((<- JR.cand (<- JR.call (JV.str "scaleOuter") "equals_1" #[(<- JR.getField this "resizeMode")]) (do pure (<- JR.gt (<- JR.mul (JR.toJ l_physical) (JR.toJ (<- JR.getField this "resolutionHeight"))) (<- JR.mul (JR.toJ l_other) (JR.toJ (<- JR.getField this "resolutionWidth")))))))))))) then
        return (JR.asI (JR.toI ((<- JR.div (<- JR.mul (JR.toJ (<- JR.getField this "resolutionHeight")) (JR.toJ l_physical)) (JR.toJ l_other)))))
    return (JR.asI (<- JR.cond (<- JR.gt (<- JR.getField this "resolutionWidth") (JV.int 0)) (do pure (<- JR.getField this "resolutionWidth")) (do pure l_physical)))


def m_getWindowHeightScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_designHeight : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (<- JR.call (<- JR.getField this "gameTickDisplayInfoSingleton") "getLastHeight_0" #[]))
    return (JR.asF (<- JR.cond (<- JR.gt l_height (JV.int 0)) (do pure (<- JR.div ((JR.toF l_height)) (JR.toF l_designHeight))) (do pure (JV.float 1.0))))


def m_SceneWindowHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_physical : JV := (JR.asI (<- JR.call (<- JR.getField this "gameTickDisplayInfoSingleton") "getLastHeight_0" #[]))
    let mut l_other : JV := (JR.asI (<- JR.call (<- JR.getField this "gameTickDisplayInfoSingleton") "getLastWidth_0" #[]))
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.getField this "adaptResolution") (do pure (<- JR.gt (<- JR.getField this "resolutionWidth") (JV.int 0)))) (do pure (<- JR.gt l_physical (JV.int 0)))) (do pure (<- JR.gt l_other (JV.int 0)))) (do pure ((<- JR.cor (<- JR.call (JV.str "adaptHeight") "equals_1" #[(<- JR.getField this "resizeMode")]) (do pure ((<- JR.cand (<- JR.call (JV.str "scaleOuter") "equals_1" #[(<- JR.getField this "resizeMode")]) (do pure (<- JR.gt (<- JR.mul (JR.toJ l_physical) (JR.toJ (<- JR.getField this "resolutionWidth"))) (<- JR.mul (JR.toJ l_other) (JR.toJ (<- JR.getField this "resolutionHeight")))))))))))) then
        return (JR.asI (JR.toI ((<- JR.div (<- JR.mul (JR.toJ (<- JR.getField this "resolutionWidth")) (JR.toJ l_physical)) (JR.toJ l_other)))))
    return (JR.asI (<- JR.cond (<- JR.gt (<- JR.getField this "resolutionHeight") (JV.int 0)) (do pure (<- JR.getField this "resolutionHeight")) (do pure l_physical)))


def m_createTint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_argb : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "createInstanceA_2" #[(<- JR.band l_argb (JV.int (JR.wrapI 0xff000000))), (<- JR.band l_argb (JV.int (JR.wrapI 0xffffff)))])


def m_RandomInRange_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a : JV := (JR.asI (JR.arg jargs 0))
    let mut l_b : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.add (<- JR.callStatic "Math" "min_2" #[l_a, l_b]) (<- JR.call this "Random_1" #[(<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_b l_a)])])))


def m_CameraBorderLeft_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.call this "CameraX_2" #[(JV.str ""), (JV.int 0)]) (<- JR.div (<- JR.call this "SceneWindowWidth_0" #[]) (JV.int 2))))


def m_CameraBorderLeft_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call this "CameraBorderLeft_2" #[l_layer, (JV.int 0)]))


def m_CameraBorderTop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call this "CameraBorderTop_2" #[l_layer, (JV.int 0)]))


def m_CameraBorderBottom_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call this "CameraBorderBottom_2" #[l_layer, (JV.int 0)]))


def m_CameraZoom_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asD (<- JR.cond (<- JR.callStatic "GDSceneGlobals" "hasCurrent_0" #[]) (do pure (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "cameraZoom_1" #[l_layer])) (do pure (JV.double 1.0))))


def m_CameraBorderLeft_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.sub (<- JR.call this "CameraX_2" #[l_layer, l_camera]) (<- JR.div (<- JR.call this "SceneWindowWidth_0" #[]) (JV.int 2))))


def m_CameraBorderTop_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.sub (<- JR.call this "CameraY_2" #[l_layer, l_camera]) (<- JR.div (<- JR.call this "SceneWindowHeight_0" #[]) (JV.int 2))))


def m_CameraBorderRight_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.add (<- JR.call this "CameraBorderLeft_2" #[l_layer, l_camera]) (<- JR.call this "SceneWindowWidth_0" #[])))


def m_CameraBorderBottom_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.add (<- JR.call this "CameraBorderTop_2" #[l_layer, l_camera]) (<- JR.call this "SceneWindowHeight_0" #[])))


def m_CameraBorderTop_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.call this "CameraY_2" #[(JV.str ""), (JV.int 0)]) (<- JR.div (<- JR.call this "SceneWindowHeight_0" #[]) (JV.int 2))))


def m_CameraBorderRight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.add (<- JR.call this "CameraBorderLeft_0" #[]) (<- JR.call this "SceneWindowWidth_0" #[])))


def m_CameraBorderRight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (<- JR.call this "SceneWindowWidth_0" #[]))
    return (JR.asI (<- JR.add (<- JR.sub (<- JR.call this "CameraX_2" #[l_layer, (JV.int 0)]) (<- JR.div l_width (JV.int 2))) l_width))


def m_CameraBorderBottom_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.add (<- JR.call this "CameraBorderTop_0" #[]) (<- JR.call this "SceneWindowHeight_0" #[])))


def m_CursorX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.add (<- JR.call this "MouseX_0" #[]) (<- JR.call this "CameraBorderLeft_0" #[])))


def m_CursorY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.add (<- JR.call this "MouseY_0" #[]) (<- JR.call this "CameraBorderTop_0" #[])))


def m_CursorX_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.add (<- JR.call this "MouseX_0" #[]) (<- JR.call this "CameraBorderLeft_2" #[l_layer, l_camera])))


def m_CursorY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.add (<- JR.call this "MouseY_0" #[]) (<- JR.call this "CameraBorderTop_2" #[l_layer, l_camera])))


def m_Random_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_range : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.call (<- JR.getField this "randomFactory") "getAbsoluteNextInt_1" #[(<- JR.add l_range (JV.int 1))]))


def m_DistanceBetweenPositions_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let mut l_otherX : JV := (JR.asD (JR.arg jargs 2))
    let mut l_otherY : JV := (JR.asD (JR.arg jargs 3))
    let mut l_dx : JV := (JR.asD (<- JR.sub l_otherX l_x))
    let mut l_dy : JV := (JR.asD (<- JR.sub l_otherY l_y))
    return (JR.asD (<- JR.callStatic "Math" "sqrt_1" #[(<- JR.add (<- JR.mul l_dx l_dx) (<- JR.mul l_dy l_dy))]))


def m_lerp_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.asI (JR.arg jargs 0))
    let mut l_end : JV := (JR.asI (JR.arg jargs 1))
    let mut l_fraction : JV := (JR.asD (JR.arg jargs 2))
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.add (JR.toD l_start) (<- JR.mul ((<- JR.sub (JR.toD l_end) (JR.toD l_start))) l_fraction))])))


def m_RandomWithStep_3_double_double_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_min : JV := (JR.asD (JR.arg jargs 0))
    let mut l_max : JV := (JR.asD (JR.arg jargs 1))
    let mut l_step : JV := (JR.asD (JR.arg jargs 2))
    if JR.truth (<- JR.cor (<- JR.le l_max l_min) (do pure (<- JR.le l_step (JV.double 0.0)))) then
        return (JR.asD l_min)
    let mut l_intervals : JV := (JR.asD (<- JR.div ((<- JR.sub l_max l_min)) l_step))
    let mut l_choices : JV := (JR.asD (<- JR.add (<- JR.callStatic "Math" "floor_1" #[(<- JR.add l_intervals (<- JR.callStatic "Math" "ulp_1" #[l_intervals]))]) (JV.double 1.0)))
    return (JR.asD (<- JR.callStatic "Math" "min_2" #[l_max, (<- JR.add l_min (<- JR.mul (<- JR.callStatic "Math" "floor_1" #[(<- JR.mul (<- JR.callStatic "Math" "random_0" #[]) l_choices)]) l_step))]))


def m_RandomWithStep_3_int_int_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_min : JV := (JR.asI (JR.arg jargs 0))
    let mut l_max : JV := (JR.asI (JR.arg jargs 1))
    let mut l_step : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.le l_max l_min) then
        return (JR.asI l_min)
    let mut l_stride : JV := (JR.asJ (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_step]))
    let mut l_choices : JV := (JR.asJ (<- JR.add (<- JR.div ((<- JR.sub (JR.toJ l_max) (JR.toJ l_min))) l_stride) (JV.long 1)))
    if JR.truth (<- JR.le l_choices (JR.toJ (<- JR.getStatic "Integer" "MAX_VALUE"))) then
        return (JR.asI (JR.toI ((<- JR.add l_min (<- JR.mul (<- JR.call this "Random_1" #[(<- JR.sub (JR.toI l_choices) (JV.int 1))]) l_stride)))))
    return (JR.asI (JR.toI ((<- JR.add (JR.toJ l_min) (<- JR.mul (JR.toJ ((<- JR.mul (<- JR.callStatic "Math" "random_0" #[]) (JR.toD l_choices)))) l_stride)))))


def m_RandomFloat_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_range : JV := (JR.asD (JR.arg jargs 0))
    if JR.truth (<- JR.le l_range (JV.double 0.0)) then
        return (JR.asF (JV.float 0.0))
    return (JR.asF (<- JR.call this "Random_1" #[l_range]))


def m_Random_1_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_range : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asF (<- JR.div ((JR.toF (<- JR.call (<- JR.getField this "randomFactory") "getAbsoluteNextInt_1" #[(JR.toI ((<- JR.mul l_range (JV.double 1000.0))))]))) (JV.float 1000.0)))


def m_RandomFloatInRange_2_double_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_min : JV := (JR.asD (JR.arg jargs 0))
    let mut l_max : JV := (JR.asD (JR.arg jargs 1))
    let mut l_next : JV := (JR.asD ((<- JR.sub l_max l_min)))
    let mut l_nextF : JV := (JR.asF (<- JR.mul (JR.toF l_next) (JV.float 1000.0)))
    let mut l_nextI : JV := (JR.asI (<- JR.callStatic "Math" "round_1" #[l_nextF]))
    let mut l_random : JV := (JR.asI (<- JR.call (<- JR.getField this "randomFactory") "getAbsoluteNextInt_1" #[l_nextI]))
    let mut l_randomF : JV := (JR.asF (JR.toF l_random))
    let mut l_result : JV := (JR.asF (<- JR.add (JR.toF l_min) ((<- JR.div l_randomF (JV.float 1000.0)))))
    return (JR.asF l_result)


def m_RandomFloatInRange_2_float_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_min : JV := (JR.asF (JR.arg jargs 0))
    let mut l_max : JV := (JR.asF (JR.arg jargs 1))
    let mut l_nextF : JV := (JR.asF (<- JR.mul ((<- JR.sub l_max l_min)) (JV.float 1000.0)))
    let mut l_nextI : JV := (JR.asI (<- JR.callStatic "Math" "round_1" #[l_nextF]))
    let mut l_random : JV := (JR.asI (<- JR.call (<- JR.getField this "randomFactory") "getAbsoluteNextInt_1" #[l_nextI]))
    let mut l_randomF : JV := (JR.asF (JR.toF l_random))
    let mut l_result : JV := (JR.asF (<- JR.add l_min ((<- JR.div l_randomF (JV.float 1000.0)))))
    return (JR.asF l_result)


def m_Variable_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def m_Variable_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    return (JR.asF l_value)


def m_Variable_1_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD l_value)


def m_Variable_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return l_value


def m_VariableString_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    return l_string


def m_VariableString_1_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    return (<- JR.call l_anyType "toString_0" #[])


def m_VariableString_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def m_VariableChildCount_1_StringArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.alen l_array))


def m_VariableChildCount_1_intArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.alen l_array))


def m_GlobalVariable_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return l_value


def m_GlobalVariable_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    return (JR.asF l_value)


def m_GlobalVariable_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    return (JR.asJ l_value)


def m_GlobalVariable_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def m_GlobalVariableString_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.callStatic "Integer" "toString_1" #[l_value])


def m_GlobalVariableString_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.callStatic "Long" "toString_1" #[l_value])


def m_GlobalVariableString_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return l_value


def m_GlobalVariableChildCount_1_StringArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.alen l_array))


def m_GlobalVariableChildCount_1_intArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.alen l_array))


def m_GlobalVariableChildCount_1_longArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.alen l_array))


def m_GlobalVarToJSON_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return l_value


def m_GlobalVarToJSON_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.callStatic "Integer" "toString_1" #[l_value])


def m_GlobalVarToJSON_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.callStatic "Long" "toString_1" #[l_value])


def m_ToJSONType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call l_value "getJSONType_0" #[]))


def m_ToJSON_1_GDStructure (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (<- JR.call l_value "toJSONAsString_0" #[])


def m_ToJSON_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return l_value


def m_ToJSON_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.callStatic "Integer" "toString_1" #[l_value])


def m_ToJSON_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.callStatic "Long" "toString_1" #[l_value])


def m_SceneInstancesCount_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_size)


def m_MouseX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField (<- JR.getField this "gameGlobalsFactory") "point") "getX_0" #[]))


def m_MouseY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField (<- JR.getField this "gameGlobalsFactory") "point") "getY_0" #[]))


def m_MouseX_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    let mut l_zoom : JV := (JR.asD (<- JR.cond (<- JR.callStatic "GDSceneGlobals" "hasCurrent_0" #[]) (do pure (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "cameraZoom_1" #[l_layer])) (do pure (JV.double 1.0))))
    let mut l_offset : JV := (JR.asI (<- JR.sub (<- JR.call this "MouseX_0" #[]) (<- JR.div (<- JR.call this "SceneWindowWidth_0" #[]) (JV.int 2))))
    return (JR.asI (<- JR.add (<- JR.call this "CameraX_2" #[l_layer, l_camera]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toD l_offset) l_zoom)]))))


def m_MouseY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    let mut l_zoom : JV := (JR.asD (<- JR.cond (<- JR.callStatic "GDSceneGlobals" "hasCurrent_0" #[]) (do pure (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "cameraZoom_1" #[l_layer])) (do pure (JV.double 1.0))))
    let mut l_offset : JV := (JR.asI (<- JR.sub (<- JR.call this "MouseY_0" #[]) (<- JR.div (<- JR.call this "SceneWindowHeight_0" #[]) (JV.int 2))))
    return (JR.asI (<- JR.add (<- JR.call this "CameraY_2" #[l_layer, l_camera]) (JR.toI (<- JR.callStatic "Math" "round_1" #[(<- JR.div (JR.toD l_offset) l_zoom)]))))


def m_CameraCenterX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "CameraX_2" #[(JV.str ""), (JV.int 0)]))


def m_CameraCenterY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "CameraY_2" #[(JV.str ""), (JV.int 0)]))


def m_CameraCenterX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call this "CameraX_2" #[l_layer, (JV.int 0)]))


def m_CameraCenterY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call this "CameraY_2" #[l_layer, (JV.int 0)]))


def m_CameraCenterX_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.call this "CameraX_2" #[l_layer, l_camera]))


def m_CameraCenterY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.call this "CameraY_2" #[l_layer, l_camera]))


def m_CameraX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "CameraX_2" #[(JV.str ""), (JV.int 0)]))


def m_CameraX_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.add ((<- JR.cond (<- JR.callStatic "GDSceneGlobals" "hasCurrent_0" #[]) (do pure (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "cameraLeft_1" #[l_layer])) (do pure (JV.int 0)))) (<- JR.div (<- JR.call this "SceneWindowWidth_0" #[]) (JV.int 2))))


def m_CameraY_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.add ((<- JR.cond (<- JR.callStatic "GDSceneGlobals" "hasCurrent_0" #[]) (do pure (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "cameraTop_1" #[l_layer])) (do pure (JV.int 0)))) (<- JR.div (<- JR.call this "SceneWindowHeight_0" #[]) (JV.int 2))))


def m_CameraWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "CameraWidth_2" #[(JV.str ""), (JV.int 0)]))


def m_CameraHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call this "CameraHeight_2" #[(JV.str ""), (JV.int 0)]))


def m_CameraWidth_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.call this "SceneWindowWidth_0" #[]))


def m_CameraHeight_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_camera : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.call this "SceneWindowHeight_0" #[]))


def m_TimerElapsedTime_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeDelayHelper : JV := (JR.arg jargs 0)
    return (JR.asJ (<- JR.div (<- JR.call l_timeDelayHelper "getElapsed_1" #[(<- JR.getField (<- JR.getField this "globalsGameTickTimeDelayHelper") "lastStartTime")]) (JV.int 1000)))


def m_GetArgumentAsNumber_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def m_trunc_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asI (JR.toI l_value))


def m_floor_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def m_floor_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    return (JR.asF (JR.toF l_value))


def m_floor_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    return (JR.asF (JR.toF (<- JR.callStatic "Math" "floor_1" #[(JR.toD l_value)])))


def m_floor_1_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "floor_1" #[l_value])))


def m_mod_2_double_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    let mut l_mod : JV := (JR.asD (JR.arg jargs 1))
    return (JR.asF (JR.toF ((<- JR.rem l_value l_mod))))


def m_mod_2_int_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_mod : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.rem l_value l_mod))


def m_XFromAngleAndDistance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_degrees : JV := (JR.asD (JR.arg jargs 0))
    let mut l_distance : JV := (JR.asD (JR.arg jargs 1))
    return (JR.asD (<- JR.mul l_distance (<- JR.callStatic "Math" "cos_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_degrees])])))


def m_YFromAngleAndDistance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_degrees : JV := (JR.asD (JR.arg jargs 0))
    let mut l_distance : JV := (JR.asD (JR.arg jargs 1))
    return (JR.asD (<- JR.mul l_distance (<- JR.callStatic "Math" "sin_1" #[(<- JR.callStatic "Math" "toRadians_1" #[l_degrees])])))


def m_AngleDifference_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_first : JV := (JR.asD (JR.arg jargs 0))
    let mut l_second : JV := (JR.asD (JR.arg jargs 1))
    return (JR.asD (<- JR.callStatic "Math" "IEEEremainder_2" #[(<- JR.sub l_first l_second), (JV.double 360.0)]))


def m_AngleBetweenPositions_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x1 : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y1 : JV := (JR.asD (JR.arg jargs 1))
    let mut l_x2 : JV := (JR.asD (JR.arg jargs 2))
    let mut l_y2 : JV := (JR.asD (JR.arg jargs 3))
    return (JR.asD (<- JR.callStatic "Math" "toDegrees_1" #[(<- JR.callStatic "Math" "atan2_2" #[(<- JR.sub l_y2 l_y1), (<- JR.sub l_x2 l_x1)])]))


def m_clamp_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_minimum : JV := (JR.asI (JR.arg jargs 1))
    let mut l_maximum : JV := (JR.asI (JR.arg jargs 2))
    return (JR.asI (<- JR.callStatic "Math" "min_2" #[l_maximum, (<- JR.callStatic "Math" "max_2" #[l_minimum, l_value])]))


def m_round_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def m_round_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    return (JR.asJ l_value)


def m_round_1_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asJ (<- JR.callStatic "Math" "round_1" #[l_value]))


def m_round_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    return (JR.asF (JR.toF (<- JR.callStatic "Math" "round_1" #[l_value])))


def m_abs_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.callStatic "Math" "abs_1" #[l_value]))


def m_abs_1_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD (<- JR.callStatic "Math" "abs_1" #[l_value]))


def m_abs_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    return (JR.asF (<- JR.callStatic "Math" "abs_1" #[l_value]))


def m_log2_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asD (<- JR.callStatic "Math" "log_1" #[(JR.toD l_value)]))


def m_sqrt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD (<- JR.callStatic "Math" "sqrt_1" #[l_value]))


def m_sin_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD (<- JR.callStatic "Math" "sin_1" #[l_angle]))


def m_cos_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angle : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD (<- JR.callStatic "Math" "cos_1" #[l_angle]))


def m_min_2_double_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_first : JV := (JR.asD (JR.arg jargs 0))
    let mut l_second : JV := (JR.asD (JR.arg jargs 1))
    return (JR.asD (<- JR.callStatic "Math" "min_2" #[l_first, l_second]))


def m_max_2_double_double (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_first : JV := (JR.asD (JR.arg jargs 0))
    let mut l_second : JV := (JR.asD (JR.arg jargs 1))
    return (JR.asD (<- JR.callStatic "Math" "max_2" #[l_first, l_second]))


def m_min_2_int_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_min : JV := (JR.asI (JR.arg jargs 0))
    let mut l_max : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.callStatic "Math" "min_2" #[l_min, l_max]))


def m_max_2_int_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_min : JV := (JR.asI (JR.arg jargs 0))
    let mut l_max : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (<- JR.callStatic "Math" "max_2" #[l_min, l_max]))


def m_ceil_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asI (JR.toI (<- JR.callStatic "Math" "ceil_1" #[l_value])))


def m_ToRad_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_angdeg : JV := (JR.asD (JR.arg jargs 0))
    return (JR.asD l_angdeg)


def m_Time_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_field : JV := (JR.arg jargs 0)
    let mut l_now : JV := (<- JR.new "Date" #[])
    let jsw0 : JV := l_field
    let mut jfall0 := false
    repeat
        if jfall0 || JR.caseOf jsw0 #[(JV.str "timestamp")] then
            jfall0 := true
            return (JR.asJ (<- JR.call l_now "getTime_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "hour")] then
            jfall0 := true
            return (JR.asJ (<- JR.call l_now "getHours_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "min")] then
            jfall0 := true
            return (JR.asJ (<- JR.call l_now "getMinutes_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "sec")] then
            jfall0 := true
            return (JR.asJ (<- JR.call l_now "getSeconds_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "mday")] then
            jfall0 := true
            return (JR.asJ (<- JR.call l_now "getDate_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "mon")] then
            jfall0 := true
            return (JR.asJ (<- JR.call l_now "getMonth_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "year")] then
            jfall0 := true
            return (JR.asJ (<- JR.call l_now "getYear_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "wday")] then
            jfall0 := true
            return (JR.asJ (<- JR.call l_now "getDay_0" #[]))
        if jfall0 || JR.caseOf jsw0 #[(JV.str "yday")] then
            jfall0 := true
            return (JR.asJ (<- JR.div ((<- JR.sub (<- JR.call l_now "getTime_0" #[]) (<- JR.call (<- JR.new "Date" #[(<- JR.call l_now "getYear_0" #[]), (JV.int 0), (JV.int 0)]) "getTime_0" #[]))) (JV.long 86400000)))
        if jfall0 || !(JR.caseOf jsw0 #[(JV.str "timestamp"), (JV.str "hour"), (JV.str "min"), (JV.str "sec"), (JV.str "mday"), (JV.str "mon"), (JV.str "year"), (JV.str "wday"), (JV.str "yday")]) then
            jfall0 := true
            return (JR.asJ (JV.long 0))
        break
    pure JV.null


def m_TimeFromStart_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.div (<- JR.call (<- JR.getField this "globalsGameTickTimeDelayHelper") "getTimeFromStart_0" #[]) (JV.int 100)))


def m_NewLine_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "commonSeps") "NEW_LINE")


def m_LastTouchId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_LastEndedTouchId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_StartedTouchCount_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "startedTouches_0" #[]))


def m_StartedTouchId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "startedId_1" #[l_index]))


def m_TouchX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_touchId : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "touchCoordinate_2" #[l_touchId, (JV.bool true)]))


def m_TouchY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_touchId : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "touchCoordinate_2" #[l_touchId, (JV.bool false)]))


def m_TouchX_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_touchId : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_unknown : JV := (JR.asI (JR.arg jargs 2))
    return (JR.asI (<- JR.add (<- JR.call this "TouchX_1" #[l_touchId]) (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "cameraLeft_1" #[l_name])))


def m_TouchY_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_touchId : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_unknown : JV := (JR.asI (JR.arg jargs 2))
    return (JR.asI (<- JR.add (<- JR.call this "TouchY_1" #[l_touchId]) (<- JR.call (<- JR.getField (<- JR.callStatic "GDSceneGlobals" "current_0" #[]) "instructions") "cameraTop_1" #[l_name])))


def m_ToNumber_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    return (JR.asF (<- JR.callStatic "Float" "parseFloat_1" #[l_string]))


def m_StrLength_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call l_string "length_0" #[]))


def m_StrFind_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    return (JR.asI (<- JR.call l_string "indexOf_1" #[l_key]))


def m_StrReplaceAll_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    let mut l_find : JV := (JR.arg jargs 1)
    let mut l_replace : JV := (JR.arg jargs 2)
    return (<- JR.call l_string "replace_2" #[l_find, l_replace])


def m_SubStr_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    let mut l_startIndex : JV := (JR.asI (JR.arg jargs 1))
    let mut l_endIndex : JV := (JR.asI (JR.arg jargs 2))
    return (<- JR.call l_string "substring_2" #[l_startIndex, l_endIndex])


def m_ToString_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return l_value


def m_ToString_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.gt (<- JR.call this "abs_1" #[l_value]) (JV.int 499)) then
        return (<- JR.callStatic "Integer" "toString_1" #[l_value])
    else
        return (<- JR.call (<- JR.getField this "smallIntegerSingletonFactory") "getString_1" #[l_value])
    pure JV.null


def m_ToString_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.callStatic "Long" "toString_1" #[l_value])


def m_LargeNumberToString_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.callStatic "Long" "toString_1" #[l_value])


def m_LargeNumberToString_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    return (<- JR.callStatic "Long" "toString_1" #[(JR.toJ l_value)])


def m_ToString_1_float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asF (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "fStringMaker") "delete_2" #[(JV.int 0), (<- JR.call (<- JR.getField this "fStringMaker") "length_0" #[])])
    return (<- JR.call (<- JR.call (<- JR.getField this "fStringMaker") "appendfloat_1" #[l_value]) "toString_0" #[])


def m_ToNotString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDUtil",
    javaName := "org.allbinary.game.layout.GDUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonSeps", JV.null), ("smallIntegerSingletonFactory", JV.null), ("randomFactory", JV.null), ("gameGlobalsFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("globalsGameTickTimeDelayHelper", JV.null), ("adaptResolution", (JV.bool false)), ("resizeMode", JV.null), ("resolutionWidth", (JV.int 0)), ("resolutionHeight", (JV.int 0)), ("currentSceneName", JV.null), ("fStringMaker", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("TimeDelta_0", #[], false, m_TimeDelta_0), 
        ("setAdaptResolution_3", #["boolean", "int", "int"], false, m_setAdaptResolution_3), 
        ("setResizeMode_1", #["String"], false, m_setResizeMode_1), 
        ("mouseInsideCanvas_0", #[], false, m_mouseInsideCanvas_0), 
        ("setResolution_2", #["int", "int"], false, m_setResolution_2), 
        ("resetResolution_0", #[], false, m_resetResolution_0), 
        ("ScreenWidth_0", #[], false, m_ScreenWidth_0), 
        ("setCurrentSceneName_1", #["String"], false, m_setCurrentSceneName_1), 
        ("CurrentSceneName_0", #[], false, m_CurrentSceneName_0), 
        ("SceneWindowWidth_0", #[], false, m_SceneWindowWidth_0), 
        ("getWindowHeightScale_1", #["int"], false, m_getWindowHeightScale_1), 
        ("SceneWindowHeight_0", #[], false, m_SceneWindowHeight_0), 
        ("createTint_1", #["int"], false, m_createTint_1), 
        ("RandomInRange_2", #["int", "int"], false, m_RandomInRange_2), 
        ("CameraBorderLeft_0", #[], false, m_CameraBorderLeft_0), 
        ("CameraBorderLeft_1", #["String"], false, m_CameraBorderLeft_1), 
        ("CameraBorderTop_1", #["String"], false, m_CameraBorderTop_1), 
        ("CameraBorderBottom_1", #["String"], false, m_CameraBorderBottom_1), 
        ("CameraZoom_2", #["String", "int"], false, m_CameraZoom_2), 
        ("CameraBorderLeft_2", #["String", "int"], false, m_CameraBorderLeft_2), 
        ("CameraBorderTop_2", #["String", "int"], false, m_CameraBorderTop_2), 
        ("CameraBorderRight_2", #["String", "int"], false, m_CameraBorderRight_2), 
        ("CameraBorderBottom_2", #["String", "int"], false, m_CameraBorderBottom_2), 
        ("CameraBorderTop_0", #[], false, m_CameraBorderTop_0), 
        ("CameraBorderRight_0", #[], false, m_CameraBorderRight_0), 
        ("CameraBorderRight_1", #["String"], false, m_CameraBorderRight_1), 
        ("CameraBorderBottom_0", #[], false, m_CameraBorderBottom_0), 
        ("CursorX_0", #[], false, m_CursorX_0), 
        ("CursorY_0", #[], false, m_CursorY_0), 
        ("CursorX_2", #["String", "int"], false, m_CursorX_2), 
        ("CursorY_2", #["String", "int"], false, m_CursorY_2), 
        ("Random_1", #["int"], false, m_Random_1_int), 
        ("DistanceBetweenPositions_4", #["double", "double", "double", "double"], false, m_DistanceBetweenPositions_4), 
        ("lerp_3", #["int", "int", "double"], false, m_lerp_3), 
        ("RandomWithStep_3", #["double", "double", "double"], false, m_RandomWithStep_3_double_double_double), 
        ("RandomWithStep_3", #["int", "int", "int"], false, m_RandomWithStep_3_int_int_int), 
        ("RandomFloat_1", #["double"], false, m_RandomFloat_1), 
        ("Random_1", #["double"], false, m_Random_1_double), 
        ("RandomFloatInRange_2", #["double", "double"], false, m_RandomFloatInRange_2_double_double), 
        ("RandomFloatInRange_2", #["float", "float"], false, m_RandomFloatInRange_2_float_float), 
        ("Variable_1", #["int"], false, m_Variable_1_int), 
        ("Variable_1", #["float"], false, m_Variable_1_float), 
        ("Variable_1", #["double"], false, m_Variable_1_double), 
        ("Variable_1", #["String"], false, m_Variable_1_String), 
        ("VariableString_1", #["String"], false, m_VariableString_1_String), 
        ("VariableString_1", #["Any"], false, m_VariableString_1_Any), 
        ("VariableString_1", #["int"], false, m_VariableString_1_int), 
        ("VariableChildCount_1", #["StringArr"], false, m_VariableChildCount_1_StringArr), 
        ("VariableChildCount_1", #["intArr"], false, m_VariableChildCount_1_intArr), 
        ("GlobalVariable_1", #["String"], false, m_GlobalVariable_1_String), 
        ("GlobalVariable_1", #["float"], false, m_GlobalVariable_1_float), 
        ("GlobalVariable_1", #["long"], false, m_GlobalVariable_1_long), 
        ("GlobalVariable_1", #["int"], false, m_GlobalVariable_1_int), 
        ("GlobalVariableString_1", #["int"], false, m_GlobalVariableString_1_int), 
        ("GlobalVariableString_1", #["long"], false, m_GlobalVariableString_1_long), 
        ("GlobalVariableString_1", #["String"], false, m_GlobalVariableString_1_String), 
        ("GlobalVariableChildCount_1", #["StringArr"], false, m_GlobalVariableChildCount_1_StringArr), 
        ("GlobalVariableChildCount_1", #["intArr"], false, m_GlobalVariableChildCount_1_intArr), 
        ("GlobalVariableChildCount_1", #["longArr"], false, m_GlobalVariableChildCount_1_longArr), 
        ("GlobalVarToJSON_1", #["String"], false, m_GlobalVarToJSON_1_String), 
        ("GlobalVarToJSON_1", #["int"], false, m_GlobalVarToJSON_1_int), 
        ("GlobalVarToJSON_1", #["long"], false, m_GlobalVarToJSON_1_long), 
        ("ToJSONType_1", #["GDStructure"], false, m_ToJSONType_1), 
        ("ToJSON_1", #["GDStructure"], false, m_ToJSON_1_GDStructure), 
        ("ToJSON_1", #["String"], false, m_ToJSON_1_String), 
        ("ToJSON_1", #["int"], false, m_ToJSON_1_int), 
        ("ToJSON_1", #["long"], false, m_ToJSON_1_long), 
        ("SceneInstancesCount_1", #["int"], false, m_SceneInstancesCount_1), 
        ("MouseX_0", #[], false, m_MouseX_0), 
        ("MouseY_0", #[], false, m_MouseY_0), 
        ("MouseX_2", #["String", "int"], false, m_MouseX_2), 
        ("MouseY_2", #["String", "int"], false, m_MouseY_2), 
        ("CameraCenterX_0", #[], false, m_CameraCenterX_0), 
        ("CameraCenterY_0", #[], false, m_CameraCenterY_0), 
        ("CameraCenterX_1", #["String"], false, m_CameraCenterX_1), 
        ("CameraCenterY_1", #["String"], false, m_CameraCenterY_1), 
        ("CameraCenterX_2", #["String", "int"], false, m_CameraCenterX_2), 
        ("CameraCenterY_2", #["String", "int"], false, m_CameraCenterY_2), 
        ("CameraX_0", #[], false, m_CameraX_0), 
        ("CameraX_2", #["String", "int"], false, m_CameraX_2), 
        ("CameraY_2", #["String", "int"], false, m_CameraY_2), 
        ("CameraWidth_0", #[], false, m_CameraWidth_0), 
        ("CameraHeight_0", #[], false, m_CameraHeight_0), 
        ("CameraWidth_2", #["String", "int"], false, m_CameraWidth_2), 
        ("CameraHeight_2", #["String", "int"], false, m_CameraHeight_2), 
        ("TimerElapsedTime_1", #["TimeDelayHelper"], false, m_TimerElapsedTime_1), 
        ("GetArgumentAsNumber_1", #["int"], false, m_GetArgumentAsNumber_1), 
        ("trunc_1", #["double"], false, m_trunc_1), 
        ("floor_1", #["int"], false, m_floor_1_int), 
        ("floor_1", #["long"], false, m_floor_1_long), 
        ("floor_1", #["float"], false, m_floor_1_float), 
        ("floor_1", #["double"], false, m_floor_1_double), 
        ("mod_2", #["double", "double"], false, m_mod_2_double_double), 
        ("mod_2", #["int", "int"], false, m_mod_2_int_int), 
        ("XFromAngleAndDistance_2", #["double", "double"], false, m_XFromAngleAndDistance_2), 
        ("YFromAngleAndDistance_2", #["double", "double"], false, m_YFromAngleAndDistance_2), 
        ("AngleDifference_2", #["double", "double"], false, m_AngleDifference_2), 
        ("AngleBetweenPositions_4", #["double", "double", "double", "double"], false, m_AngleBetweenPositions_4), 
        ("clamp_3", #["int", "int", "int"], false, m_clamp_3), 
        ("round_1", #["int"], false, m_round_1_int), 
        ("round_1", #["long"], false, m_round_1_long), 
        ("round_1", #["double"], false, m_round_1_double), 
        ("round_1", #["float"], false, m_round_1_float), 
        ("abs_1", #["int"], false, m_abs_1_int), 
        ("abs_1", #["double"], false, m_abs_1_double), 
        ("abs_1", #["float"], false, m_abs_1_float), 
        ("log2_1", #["int"], false, m_log2_1), 
        ("sqrt_1", #["double"], false, m_sqrt_1), 
        ("sin_1", #["double"], false, m_sin_1), 
        ("cos_1", #["double"], false, m_cos_1), 
        ("min_2", #["double", "double"], false, m_min_2_double_double), 
        ("max_2", #["double", "double"], false, m_max_2_double_double), 
        ("min_2", #["int", "int"], false, m_min_2_int_int), 
        ("max_2", #["int", "int"], false, m_max_2_int_int), 
        ("ceil_1", #["double"], false, m_ceil_1), 
        ("ToRad_1", #["double"], false, m_ToRad_1), 
        ("Time_1", #["String"], false, m_Time_1), 
        ("TimeFromStart_0", #[], false, m_TimeFromStart_0), 
        ("NewLine_0", #[], false, m_NewLine_0), 
        ("LastTouchId_0", #[], false, m_LastTouchId_0), 
        ("LastEndedTouchId_0", #[], false, m_LastEndedTouchId_0), 
        ("StartedTouchCount_0", #[], false, m_StartedTouchCount_0), 
        ("StartedTouchId_1", #["int"], false, m_StartedTouchId_1), 
        ("TouchX_1", #["int"], false, m_TouchX_1), 
        ("TouchY_1", #["int"], false, m_TouchY_1), 
        ("TouchX_3", #["int", "String", "int"], false, m_TouchX_3), 
        ("TouchY_3", #["int", "String", "int"], false, m_TouchY_3), 
        ("ToNumber_1", #["String"], false, m_ToNumber_1), 
        ("StrLength_1", #["String"], false, m_StrLength_1), 
        ("StrFind_2", #["String", "String"], false, m_StrFind_2), 
        ("StrReplaceAll_3", #["String", "String", "String"], false, m_StrReplaceAll_3), 
        ("SubStr_3", #["String", "int", "int"], false, m_SubStr_3), 
        ("ToString_1", #["String"], false, m_ToString_1_String), 
        ("ToString_1", #["int"], false, m_ToString_1_int), 
        ("ToString_1", #["long"], false, m_ToString_1_long), 
        ("LargeNumberToString_1", #["long"], false, m_LargeNumberToString_1_long), 
        ("LargeNumberToString_1", #["float"], false, m_LargeNumberToString_1_float), 
        ("ToString_1", #["float"], false, m_ToString_1_float), 
        ("ToNotString_1", #["int"], false, m_ToNotString_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDUtil


