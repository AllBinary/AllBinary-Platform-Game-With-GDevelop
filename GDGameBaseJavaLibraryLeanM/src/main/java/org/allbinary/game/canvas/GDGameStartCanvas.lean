-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameStartCanvas

def jfields (this : JV) : JM JV := do
    JR.setField this "WAIT" (JR.asI ((<- JR.shr ((<- JR.mul (<- JR.call (<- JR.callStatic "GameSpeed" "getInstance_0" #[]) "getDelay_0" #[]) (JV.int 3))) (JV.int 1))))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initPostPaint_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "GDGameStartCanvas" "setBasicGameDemoPaintable_1" #[(<- JR.new "GDGameMenuPaintable" #[(<- JR.new "FormPaintable" #[(<- JR.callInherited this "GDGameStartCanvas" "getMenuForm_0" #[])])])])
    let _ := (<- JR.callInherited this "GDGameStartCanvas" "setSpecialAnimationInterface_1" #[(<- JR.callStatic "GD0SpecialAnimation" "getInstance_0" #[])])
    let _ := (<- JR.callInherited this "GDGameStartCanvas" "setDefaultPaintableInterface_1" #[(<- JR.call (<- JR.callStatic "ColorFillPaintableFactory" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED"), (JV.bool false)])])
    pure JV.null


def m_getNextRandom_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "******************Demo Next Random Is Always 1"), this, (JV.str "getNextRandom")])
    return (JR.asI (JV.int 1))


def m_createGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_randomValue : JV := (JR.asI (JR.arg jargs 0))
    let mut l_gameInfo : JV := (<- JR.new "GameInfo" #[(<- JR.getField (<- JR.callStatic "GameTypeFactory" "getInstance_0" #[]) "BOT"), (<- JR.getStatic "GameMode" "SERVER"), (<- JR.getField (<- JR.callStatic "PlayerTypesFactory" "getInstance_0" #[]) "PLAYER_TYPE_ONE"), (<- JR.getStatic "GDGameLayerManager" "MAX_LEVEL"), l_randomValue])
    let mut l_basicColorFactory : JV := (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    return (<- JR.new "GDGameLayerManager" #[(<- JR.getField l_basicColorFactory "NULL_COLOR"), (<- JR.getField l_basicColorFactory "NULL_COLOR"), l_gameInfo])


def m_createRunnable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_randomValue : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.new "GDGameGameCanvas" #[(<- JR.getInherited this "GDGameStartCanvas" "abeClientInformation"), (<- JR.getStatic "NullCommandListener" "NULL_COMMAND_LISTENER"), (<- JR.call this "createGameLayerManager_1" #[(<- JR.call this "getNextRandom_0" #[])])])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_commandListener : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "DemoCanvas" this #[l_abeClientInformation, l_commandListener, (<- JR.new "BasicHighScoresFactory" #[l_abeClientInformation, (<- JR.callStatic "GDGameSoftwareInfo" "getInstance_0" #[])]), (<- JR.callStatic "NullPaintable" "getInstance_0" #[]), (<- JR.callStatic "NullInitUpdatePaintable" "getInstance_0" #[]), (<- JR.new "GDGameStaticInitializerFactory" #[]), (JV.bool false)]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "GDGameStartCanvas" "setWait_1" #[(<- JR.getField this "WAIT")])
    let _ := (<- JR.callStatic "GD0SpecialAnimation" "getInstance_2" #[this, (<- JR.callStatic "AllBinaryGameLayerManager" "getNullInstance_0" #[])])
    pure this

initialize JR.registerClass {
    name := "GDGameStartCanvas",
    javaName := "org.allbinary.game.canvas.GDGameStartCanvas",
    super := "DemoCanvas",
    interfaces := #[],
    isInterface := false,
    fields := #[("WAIT", (JV.int 0))],
    statics := #[],
    methods := #[
        ("initPostPaint_0", #[], false, m_initPostPaint_0), 
        ("getNextRandom_0", #[], false, m_getNextRandom_0), 
        ("createGameLayerManager_1", #["int"], false, m_createGameLayerManager_1), 
        ("createRunnable_1", #["int"], false, m_createRunnable_1), 
        ("jinit_2", #["AbeClientInformationInterface", "CommandListener"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameStartCanvas


