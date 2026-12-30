-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameLayerFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_create_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layoutIndex : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_gdObject : JV := (JR.arg jargs 2)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 3))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 4))
    let mut l_collidableBehavior : JV := (JR.arg jargs 5)
    if JR.truth (JR.not (<- JR.call l_name "startsWith_1" #[(<- JR.getField l_gdObject "name")])) then
        let mut l_animationName : JV := (<- JR.cond (<- JR.gt (<- JR.alen (<- JR.getField this "animationInterfaceFactoryInterfaceArray")) (JV.int 0)) (do pure (<- JR.call (<- JR.aget (<- JR.getField this "animationInterfaceFactoryInterfaceArray") (JV.int 0)) "toString_0" #[])) (do pure (JV.str "empty")))
        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[l_name]) "append_1" #[(JV.str " GDObject name: ")]) "append_1" #[(<- JR.getField l_gdObject "name")]) "append_1" #[(JV.str " animationInterfaceFactoryInterfaceArray size: ")]) "appendint_1" #[(<- JR.alen (<- JR.getField this "animationInterfaceFactoryInterfaceArray"))]) "append_1" #[(JV.str " animationInterfaceFactoryInterfaceArray[0]: ")]) "append_1" #[l_animationName]) "toString_0" #[]), this, (JV.str "create"), (<- JR.new "Exception" #[])])
        pure ()
    let mut l_rectangle : JV := (<- JR.new "J_org_allbinary_graphics_Rectangle" #[(<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO"), (JR.toI ((<- JR.mul (<- JR.call (<- JR.getField this "layerInfo") "getWidth_0" #[]) l_scaleX))), (JR.toI ((<- JR.mul (<- JR.call (<- JR.getField this "layerInfo") "getHeight_0" #[]) l_scaleY)))])
    let _ := (<- JR.call l_gdObject "updateScale_2" #[l_scaleX, l_scaleY])
    let mut l_gameLayer : JV := (<- JR.new "GDGameLayer" #[(<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)]), (<- JR.getField this "gameLayerList"), (<- JR.getField this "gameLayerDestroyedList"), (<- JR.getField this "behaviorList"), (<- JR.new "VelocityProperties" #[(JV.int 9600), (JV.int 9600)]), (<- JR.getStatic "RemoteInfo" "REMOTE_INFO"), (<- JR.getField this "groupInterface"), l_name, (<- JR.getField this "animationInterfaceFactoryInterfaceArray"), (<- JR.getField this "proceduralAnimationInterfaceFactoryInterfaceArray"), l_rectangle, (<- JR.getField this "rectangleArrayOfArrays"), (<- JR.callStatic "ViewPosition" "getInstanceD_0" #[]), l_gdObject, (<- JR.call (<- JR.getField this "animationBehaviorFactory") "create_0" #[]), (<- JR.getField this "resetAnimationBehavior")])
    return l_gameLayer


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerList : JV := (JR.arg jargs 0)
    let mut l_gameLayerDestroyedList : JV := (JR.arg jargs 1)
    let mut l_groupInterface : JV := (JR.arg jargs 2)
    let mut l_behaviorList : JV := (JR.arg jargs 3)
    let mut l_animationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 4)
    let mut l_proceduralAnimationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 5)
    let mut l_layerInfo : JV := (JR.arg jargs 6)
    let mut l_rectangleArrayOfArrays : JV := (JR.arg jargs 7)
    let mut l_animationBehaviorFactory : JV := (JR.arg jargs 8)
    let mut l_resetAnimationBehavior : JV := (JR.arg jargs 9)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "groupInterface" l_groupInterface
    JR.setField this "behaviorList" l_behaviorList
    JR.setField this "animationInterfaceFactoryInterfaceArray" l_animationInterfaceFactoryInterfaceArray
    JR.setField this "proceduralAnimationInterfaceFactoryInterfaceArray" l_proceduralAnimationInterfaceFactoryInterfaceArray
    JR.setField this "layerInfo" l_layerInfo
    JR.setField this "rectangleArrayOfArrays" l_rectangleArrayOfArrays
    JR.setField this "animationBehaviorFactory" l_animationBehaviorFactory
    JR.setField this "gameLayerList" l_gameLayerList
    JR.setField this "gameLayerDestroyedList" l_gameLayerDestroyedList
    JR.setField this "resetAnimationBehavior" l_resetAnimationBehavior
    pure this

initialize JR.registerClass {
    name := "GDGameLayerFactory",
    javaName := "org.allbinary.game.layer.GDGameLayerFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("behaviorList", JV.null), ("groupInterface", JV.null), ("animationInterfaceFactoryInterfaceArray", JV.null), ("proceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("layerInfo", JV.null), ("rectangleArrayOfArrays", JV.null), ("animationBehaviorFactory", JV.null), ("gameLayerList", JV.null), ("gameLayerDestroyedList", JV.null), ("resetAnimationBehavior", (JV.bool false))],
    statics := #[],
    methods := #[
        ("create_6", #["int", "String", "GDObject", "float", "float", "GDConditionWithGroupActions"], false, m_create_6), 
        ("jinit_10", #["BasicArrayList", "BasicArrayList", "GroupArr", "BasicArrayList", "AnimationInterfaceFactoryInterfaceArr", "BasicAnimationInterfaceFactoryInterfaceArr", "J_org_allbinary_graphics_Rectangle", "RectangleArrArr", "GDAnimationBehaviorBaseFactory", "boolean"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameLayerFactory


