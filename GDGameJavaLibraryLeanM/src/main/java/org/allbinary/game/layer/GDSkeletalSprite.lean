-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSkeletalSprite

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDSkeletalSprite" "EMPTY" (<- JR.new "GDSkeletalSprite" #[])
    JR.setStatic "GDSkeletalSprite" "FACTORIES" (<- JR.new "HashMap" #[])
    pure JV.null


def m_offsetX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toF l_width) (<- JR.getField this "horizontalAnchor"))]))


def m_offsetY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_height : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.callStatic "Math" "round_1" #[(<- JR.mul (JR.toF l_height) (<- JR.getField this "verticalAnchor"))]))


def m_scaledMillis_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_elapsed : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_speed : JV := (JR.asF (JR.arg jargs 1))
    if JR.truth (<- JR.cor (<- JR.le l_elapsed (JV.long 0)) (do pure (<- JR.eq l_speed (JV.float 0.0)))) then
        return (JR.asJ (JV.long 0))
    let mut l_scaled : JV := (JR.asD (<- JR.add (<- JR.getField this "fractionalMillis") (<- JR.mul l_elapsed (<- JR.callStatic "Math" "abs_1" #[(JR.toD l_speed)]))))
    let mut l_whole : JV := (JR.asJ (JR.toJ l_scaled))
    JR.setField this "fractionalMillis" (JR.asD (<- JR.sub l_scaled (JR.toD l_whole)))
    return (JR.asJ l_whole)


def m_register_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_factory : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getStatic "GDSkeletalSprite" "FACTORIES") "put_2" #[l_key, l_factory])
    pure JV.null


def m_update_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let mut l_millis : JV := (JR.asJ (JR.arg jargs 2))
    if JR.truth (<- JR.eq (<- JR.getField l_layer "skeleton") (<- JR.getStatic "GDSkeletalSprite" "EMPTY")) then
        let mut l_factory : JV := (<- JR.call (<- JR.getStatic "GDSkeletalSprite" "FACTORIES") "get_1" #[l_key])
        if JR.truth (<- JR.eq l_factory JV.null) then
            throw (<- JR.new "IllegalStateException" #[(<- JR.concat (JV.str "Missing skeletal sprite factory ") l_key)])
        let mut l_width : JV := (JR.asI (<- JR.getField (<- JR.getField l_layer "gdObject") "width"))
        let mut l_height : JV := (JR.asI (<- JR.getField (<- JR.getField l_layer "gdObject") "height"))
        if JR.truth (<- JR.cor (<- JR.le l_width (JV.int 0)) (do pure (<- JR.le l_height (JV.int 0)))) then
            return JV.null
        JR.setField l_layer "skeleton" (<- JR.call l_factory "create_2" #[l_width, l_height])
        pure ()
    let mut l_clip : JV := (<- JR.call (<- JR.getField l_layer "gdObject") "getAnimationFromIndex_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "animation")])
    let _ := (<- JR.call (<- JR.getField l_layer "skeleton") "setMixDuration_1" #[(<- JR.getField (<- JR.getField l_layer "gdObject") "animationMixingDuration")])
    let mut l_pixels : JV := (<- JR.call (<- JR.getField l_layer "skeleton") "advance_2" #[l_clip, (<- JR.cond (<- JR.getField l_layer "animationPaused") (do pure (JV.int 0)) (do pure (<- JR.call (<- JR.getField l_layer "skeleton") "scaledMillis_2" #[l_millis, (<- JR.getField (<- JR.getField l_layer "gdObject") "timeScale")])))])
    if JR.truth (<- JR.ne (<- JR.alen l_pixels) (JV.int 0)) then
        if JR.truth (<- JR.eq (<- JR.alen (<- JR.getField l_layer "worldImage")) (JV.int 0)) then
            let mut l_first : JV := (<- JR.callStatic "J_javax_microedition_lcdui_Image" "createRGBImage_4" #[l_pixels, (<- JR.getField (<- JR.getField l_layer "gdObject") "width"), (<- JR.getField (<- JR.getField l_layer "gdObject") "height"), (JV.bool true)])
            JR.setField l_layer "worldImage" (<- JR.arrayOf "L" #[(<- JR.new "GDWorldImage" #[l_first])])
            pure ()
        let _ := (<- JR.call (<- JR.aget (<- JR.getField l_layer "worldImage") (JV.int 0)) "setFrame_1" #[l_pixels])
        pure ()
    pure JV.null


def m_setMixDuration_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_seconds : JV := (JR.asF (JR.arg jargs 0))
    pure JV.null


def m_advance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clip : JV := (JR.arg jargs 0)
    let mut l_millis : JV := (JR.asJ (JR.arg jargs 1))
    return (<- JR.newArray "I" 1 #[(JV.int 0)])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSkeletalSprite",
    javaName := "org.allbinary.game.layer.GDSkeletalSprite",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("fractionalMillis", (JV.double 0.0)), ("horizontalAnchor", (JV.float 0.0)), ("verticalAnchor", (JV.float 0.0))],
    statics := #[("EMPTY", JV.null), ("FACTORIES", JV.null)],
    methods := #[
        ("offsetX_1", #["int"], false, m_offsetX_1), 
        ("offsetY_1", #["int"], false, m_offsetY_1), 
        ("scaledMillis_2", #["long", "float"], false, m_scaledMillis_2), 
        ("register_2", #["String", "Factory"], true, m_register_2), 
        ("update_3", #["GDGameLayer", "String", "long"], true, m_update_3), 
        ("setMixDuration_1", #["float"], false, m_setMixDuration_1), 
        ("advance_2", #["String", "long"], false, m_advance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSkeletalSprite


namespace jclass_GDSkeletalSprite_Factory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_create_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    return (<- JR.getStatic "GDSkeletalSprite" "EMPTY")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSkeletalSprite_Factory",
    javaName := "org.allbinary.game.layer.GDSkeletalSprite$Factory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("create_2", #["int", "int"], false, m_create_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSkeletalSprite_Factory


namespace jclass_GDSkeletalSprite_Texture

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_asset : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_source : JV := (<- JR.callStatic "GDWorldImage" "load_1" #[l_asset])
    JR.setField this "width" (JR.asI (<- JR.call l_source "getWidth_0" #[]))
    JR.setField this "height" (JR.asI (<- JR.call l_source "getHeight_0" #[]))
    JR.setField this "pixels" (<- JR.newArray "I" 1 #[(<- JR.mul (<- JR.getField this "width") (<- JR.getField this "height"))])
    let _ := (<- JR.call l_source "getRGB_7" #[(<- JR.getField this "pixels"), (JV.int 0), (<- JR.getField this "width"), (JV.int 0), (JV.int 0), (<- JR.getField this "width"), (<- JR.getField this "height")])
    pure this

initialize JR.registerClass {
    name := "GDSkeletalSprite_Texture",
    javaName := "org.allbinary.game.layer.GDSkeletalSprite$Texture",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("width", (JV.int 0)), ("height", (JV.int 0)), ("pixels", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSkeletalSprite_Texture


