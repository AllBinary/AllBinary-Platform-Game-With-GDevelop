-- Generated Code Do Not Modify
-- package org.allbinary.game.configuration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameGameFeatures

def jfields (this : JV) : JM JV := do
    JR.setField this "GRAPHICS_OPTIONS" (JV.str "Graphics Options")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sensorFeatureFactory : JV := (<- JR.callStatic "SensorFeatureFactory" "getInstance_0" #[])
    let mut l_gameFeatureFactory : JV := (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[])
    let mut l_gameConfigurationSingleton : JV := (<- JR.callStatic "GameConfigurationSingleton" "getInstance_0" #[])
    let mut l_gameConfigurationCentral : JV := (<- JR.callStatic "GameConfigurationCentral" "getInstance_0" #[])
    let _ := (<- JR.call l_gameConfigurationSingleton "add_1" #[(<- JR.getField l_gameConfigurationCentral "VIBRATION")])
    let _ := (<- JR.call l_gameConfigurationSingleton "add_1" #[(<- JR.getField l_gameConfigurationCentral "ORIENTATION")])
    let _ := (<- JR.call l_gameConfigurationSingleton "add_1" #[(<- JR.getField l_gameConfigurationCentral "SPEED")])
    let mut l_multipleList : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_multipleList "add_1" #[(<- JR.getField l_gameFeatureFactory "SOUND")])
    let _ := (<- JR.call l_multipleList "add_1" #[(<- JR.getField l_gameFeatureFactory "SCREEN_SHAKE")])
    let _ := (<- JR.call (<- JR.callStatic "GameFeatureChoiceGroups" "getMultipleInstance_0" #[]) "add_2" #[(<- JR.getField this "GRAPHICS_OPTIONS"), l_multipleList])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameGameFeatures",
    javaName := "org.allbinary.game.configuration.GDGameGameFeatures",
    super := "Object",
    interfaces := #["InitInterface"],
    isInterface := false,
    fields := #[("GRAPHICS_OPTIONS", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameGameFeatures


