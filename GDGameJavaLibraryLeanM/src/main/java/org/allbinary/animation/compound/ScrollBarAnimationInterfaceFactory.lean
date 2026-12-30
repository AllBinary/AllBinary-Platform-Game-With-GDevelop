-- Generated Code Do Not Modify
-- package org.allbinary.animation.compound
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ScrollBarAnimationInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "scaleProperties" (<- JR.getStatic "ScaleProperties" "instance")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.newArray "L" 1 #[l_size])


def m_createAnimation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationInterfaceArray : JV := (JR.arg jargs 0)
    return (<- JR.new "ScrollBarAnimation" #[l_animationInterfaceArray, (<- JR.getField (<- JR.getField this "scaleProperties") "scaleWidth"), (<- JR.getField (<- JR.getField this "scaleProperties") "scaleHeight"), (<- JR.call (<- JR.getInherited this "ScrollBarAnimationInterfaceFactory" "animationBehaviorFactory") "getOrCreateInstance_0" #[])])


def m_setInitialScale_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scaleProperties : JV := (JR.arg jargs 0)
    JR.setField this "scaleProperties" l_scaleProperties
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicAnimationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "CompoundAnimationInterfaceFactory" this #[l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory]
    let _ <- jfields this
    JR.setField this "width" (JR.asI l_width)
    JR.setField this "height" (JR.asI l_height)
    pure this

initialize JR.registerClass {
    name := "ScrollBarAnimationInterfaceFactory",
    javaName := "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory",
    super := "CompoundAnimationInterfaceFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("width", (JV.int 0)), ("height", (JV.int 0)), ("scaleProperties", JV.null)],
    statics := #[],
    methods := #[
        ("createArray_1", #["int"], false, m_createArray_1), 
        ("createAnimation_1", #["AnimationArr"], false, m_createAnimation_1), 
        ("setInitialScale_1", #["ScaleProperties"], false, m_setInitialScale_1), 
        ("jinit_4", #["AnimationInterfaceFactoryInterfaceArr", "int", "int", "AnimationBehaviorFactory"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ScrollBarAnimationInterfaceFactory


