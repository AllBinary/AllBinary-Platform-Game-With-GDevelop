-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullGDGameLayerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY" (<- JR.new "NullGDGameLayerFactory" #[])
    pure JV.null


def m_create_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDGameLayerFactory" this #[(<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[]), (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[]), (<- JR.getField (<- JR.callStatic "GroupFactory" "getInstance_0" #[]) "NULL_GROUP_ARRAY"), (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getImmutableInstance_0" #[]), (<- JR.arrayOf "L" #[(<- JR.callStatic "NullRotationAnimationFactory" "getFactoryInstance_0" #[])]), (<- JR.arrayOf "L" #[(<- JR.callStatic "NullRotationAnimationFactory" "getFactoryInstance_0" #[])]), (<- JR.getStatic "RectangleFactory" "SINGLETON"), (<- JR.getStatic "RectangleFactory" "ARRAY_OF_ARRAYS"), (<- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[]), (JV.bool false)]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullGDGameLayerFactory",
    javaName := "org.allbinary.game.layer.NullGDGameLayerFactory",
    super := "GDGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_GD_GAME_LAYER_FACTORY", JV.null)],
    methods := #[
        ("create_1", #["GDObject"], false, m_create_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullGDGameLayerFactory


