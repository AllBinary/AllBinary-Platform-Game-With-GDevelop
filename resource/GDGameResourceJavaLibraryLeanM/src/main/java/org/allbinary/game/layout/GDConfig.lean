-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDConfig

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDConfig" "instance" (<- JR.new "GDConfig" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDConfig" "instance")


def m_getScale_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]) then
        return (JR.asF (JV.float 0.75))
    else
        return (JR.asF (JV.float 1.0))
    pure JV.null


def m_getScale2_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]) then
        return (JR.asF (JV.float 0.75))
    else
        return (JR.asF (JV.float 2.0))
    pure JV.null


def m_getInverseScale_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]) then
        return (JR.asF (JV.float 1.0))
    else
        return (JR.asF (JV.float 0.75))
    pure JV.null


def m_getScaleHack_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cor (<- JR.getStatic "SWTUtil" "isSWT") (do pure (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]))) then
        return (JR.asI (JV.int 2))
    else
        return (JR.asI (JV.int 3))
    pure JV.null


def m_getFontScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fontSize : JV := (JR.asF (JR.arg jargs 0))
    if JR.truth (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]) then
        return (JR.asF l_fontSize)
    else
        return (JR.asF (<- JR.div l_fontSize (JV.float 2.0)))
    pure JV.null


def m_getGameScale_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidScale : JV := (JR.asF (JR.arg jargs 0))
    let mut l_htmlScale : JV := (JR.asF (JR.arg jargs 1))
    let mut l_j2seScale : JV := (JR.asF (JR.arg jargs 2))
    if JR.truth (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]) then
        return (JR.asF l_androidScale)
    else
        if JR.truth (<- JR.callStatic "J2MEUtil" "isHTML_0" #[]) then
            return (JR.asF l_htmlScale)
        else
            return (JR.asF l_j2seScale)
        pure ()
    pure JV.null


def m_setFingerControls_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fingerControls : JV := (JR.arg jargs 0)
    JR.setField this "fingerControls" l_fingerControls
    pure JV.null


def m_isFingerControls_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "fingerControls")


def m_setExactText_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_exactText : JV := (JR.arg jargs 0)
    JR.setField this "exactText" l_exactText
    pure JV.null


def m_getTextScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layoutScale : JV := (JR.asF (JR.arg jargs 0))
    return (JR.asF (<- JR.cond (<- JR.getField this "exactText") (do pure (JV.float 1.0)) (do pure (<- JR.call this "getScaleThreed_1" #[l_layoutScale]))))


def m_getScaleThreed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layoutScale : JV := (JR.asF (JR.arg jargs 0))
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_openGLFeatureFactory : JV := (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    let mut l_isThreed : JV := (JV.bool false)
    if JR.truth (<- JR.cor (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_2D_AND_3D")]) (do pure (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_3D")]))) then
        l_isThreed := (JV.bool true)
        pure ()
    if JR.truth (<- JR.cand (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]) (do pure l_isThreed)) then
        return (JR.asF l_layoutScale)
    else
        return (JR.asF (JV.float 1.0))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDConfig",
    javaName := "org.allbinary.game.layout.GDConfig",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("fingerControls", (JV.bool false)), ("exactText", (JV.bool false))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getScale_0", #[], false, m_getScale_0), 
        ("getScale2_0", #[], false, m_getScale2_0), 
        ("getInverseScale_0", #[], false, m_getInverseScale_0), 
        ("getScaleHack_0", #[], false, m_getScaleHack_0), 
        ("getFontScale_1", #["float"], false, m_getFontScale_1), 
        ("getGameScale_3", #["float", "float", "float"], false, m_getGameScale_3), 
        ("setFingerControls_1", #["boolean"], false, m_setFingerControls_1), 
        ("isFingerControls_0", #[], false, m_isFingerControls_0), 
        ("setExactText_1", #["boolean"], false, m_setExactText_1), 
        ("getTextScale_1", #["float"], false, m_getTextScale_1), 
        ("getScaleThreed_1", #["float"], false, m_getScaleThreed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDConfig


