-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDFlagLayerInterfaceFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "index" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDFlagLayerInterfaceFactory" "instance" (<- JR.new "GDFlagLayerInterfaceFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDFlagLayerInterfaceFactory" "instance")


def m_getNextInstance_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashtable : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    let mut l_gameLayerList : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_gameLayerDestroyedList : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_behaviorList : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_groupInterface : JV := (<- JR.arrayOf "L" #[])
    let mut l_animationInterfaceFactoryInterfaceArray : JV := (<- JR.arrayOf "L" #[(<- JR.callStatic "NullRotationAnimationFactory" "getFactoryInstance_0" #[])])
    let mut l_proceduralAnimationInterfaceFactoryInterfaceArray : JV := (<- JR.arrayOf "L" #[(<- JR.callStatic "NullRotationAnimationFactory" "getFactoryInstance_0" #[])])
    let mut l_layerInfo : JV := (<- JR.getStatic "RectangleFactory" "SINGLETON")
    let mut l_rectangleArrayOfArrays : JV := (<- JR.getStatic "RectangleFactory" "ARRAY_OF_ARRAYS")
    let mut l_gameLayerFactory : JV := (<- JR.new "GDGameLayerFactory" #[l_gameLayerList, l_gameLayerDestroyedList, l_groupInterface, l_behaviorList, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, (<- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[]), (JV.bool false)])
    let mut l_gdObject : JV := (<- JR.new "GDObject" #[(JV.int 0), (JV.int 0), (<- JR.getStatic "GDFlagLayerInterfaceFactory" "NAME"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let _ := (<- JR.call l_gdObject "set_4" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), l_x, l_y, l_z])
    let mut l_layer : JV := (<- JR.call l_gameLayerFactory "create_6" #[(JV.int (-1)), (<- JR.getStatic "GDFlagLayerInterfaceFactory" "NAME"), l_gdObject, (JV.float 0.0), (JV.float 0.0), (<- JR.new "GDConditionWithGroupActions" #[])])
    let _ := (<- JR.call l_layer "setAllBinaryGameLayerManager_1" #[(<- JR.call l_hashtable "get_1" #[(<- JR.getStatic "AllBinaryGameLayerManager" "ID")])])
    return l_layer


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDFlagLayerInterfaceFactory",
    javaName := "org.allbinary.game.layer.GDFlagLayerInterfaceFactory",
    super := "Object",
    interfaces := #["LayerInterfaceFactoryInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("index", (JV.int 0))],
    statics := #[("instance", JV.null), ("NAME", (JV.str "GDFlagLayerInterfaceFactory"))],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getNextInstance_4", #["ABHashtable", "int", "int", "int"], false, m_getNextInstance_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDFlagLayerInterfaceFactory


