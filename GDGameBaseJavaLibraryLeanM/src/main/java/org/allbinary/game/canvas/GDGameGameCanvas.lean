-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameGameCanvas

def jfields (this : JV) : JM JV := do
    JR.setField this "WAIT" (JR.asI (<- JR.call (<- JR.callStatic "GameSpeed" "getInstance_0" #[]) "getDelay_0" #[]))
    JR.setField this "portion" (JR.asI (JV.int 4))
    JR.setField this "gamePerformanceInitUpdatePaintable" (<- JR.new "GamePerformanceInitUpdatePaintable" #[])
    JR.setField this "gyroOrientationSensor" (<- JR.callStatic "GyroSensorFactory" "getInstance_0" #[])
    JR.setField this "accelerometerOrientationSensor" (<- JR.callStatic "AccelerometerSensorFactory" "getInstance_0" #[])
    JR.setField this "playerTimeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 2000)])
    JR.setField this "primaryPlayerQueue" (<- JR.callStatic "PrimaryPlayerQueueFactory" "getInstance_0" #[])
    JR.setField this "secondaryPlayerQueue" (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[])
    JR.setField this "features" (<- JR.callStatic "Features" "getInstance_0" #[])
    JR.setField this "soundGameFeature" (<- JR.getField (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[]) "SOUND")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initSpecialPaint_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "AllBinaryGameCanvas" this "initSpecialPaint_0" #[])
    pure ()
    let _ := (<- JR.callInherited this "GDGameGameCanvas" "setStartIntermissionPaintable_1" #[(<- JR.newWith "GDGameGameCanvas_GDStartIntermissionPaintable" this #[] #[this])])
    pure JV.null


def m_mediaInit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "GDGameGameCanvas" "commonStrings") "START"), this, (JV.str "mediaInit")])
    let _ := (<- JR.callStatic "AllBinaryMediaManager" "init_1" #[(<- JR.callStatic "GDGameSoundsFactory" "getInstance_0" #[])])
    pure JV.null


def m_updateTouch_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameInfo : JV := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "gameLayerManager") "getGameInfo_0" #[])
    if JR.truth (<- JR.ne (<- JR.call l_gameInfo "getGameType_0" #[]) (<- JR.getField (<- JR.callStatic "GameTypeFactory" "getInstance_0" #[]) "BOT")) then
        let mut l_nextTouchInputFactory : JV := (<- JR.callStatic "GDGameTouchButtonsBuilder" "getInstance_1" #[(<- JR.callInherited this "GDGameGameCanvas" "getSensorGameUpdateProcessor_0" #[])])
        if JR.truth (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "TouchFeatureFactory" "getInstance_0" #[]) "AUTO_HIDE_SHOW_SCREEN_BUTTONS")]) then
            if JR.truth (<- JR.ge (<- JR.sub (<- JR.call l_gameInfo "getCurrentLevel_0" #[]) (<- JR.callInherited this "GDGameGameCanvas" "getStartLevel_0" #[])) (JV.int 1)) then
                l_nextTouchInputFactory := (<- JR.callStatic "GDGameNeededTouchButtonsBuilder" "getInstance_1" #[(<- JR.callInherited this "GDGameGameCanvas" "getSensorGameUpdateProcessor_0" #[])])
                pure ()
            pure ()
        let _ := (<- JR.callInherited this "GDGameGameCanvas" "updateCurrentTouchInputFactory_1" #[l_nextTouchInputFactory])
        pure ()
    pure JV.null


def m_initConfigurable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    try
        let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
        if JR.truth (<- JR.call (<- JR.callStatic "ChangedGameFeatureListener" "getInstance_0" #[]) "isChanged_0" #[]) then
            let _ := (<- JR.callSuper "AllBinaryGameCanvas" this "initConfigurable_1" #[l_abeClientInformation])
            let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[(<- JR.getField this "portion"), (JV.str "Group Manager")])
            let _ := (<- JR.call (<- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[]) "init_1" #[(JV.int 3)])
            let _ := (<- JR.callStatic "AllBinaryVibration" "init_0" #[])
            let _ := (<- JR.call (<- JR.callStatic "ChangedGameFeatureListener" "getInstance_0" #[]) "setChanged_1" #[(JV.bool false)])
            if JR.truth (JR.not (<- JR.callInherited this "GDGameGameCanvas" "isRunning_0" #[])) then
                return JV.null
            pure ()
        else
            let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[(JV.int 4), (JV.str "Skipping Configurable")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameGameCanvas" "commonStrings") "EXCEPTION"), this, (JV.str "initConfigurable"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_threadInit_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_portion : JV := (JR.asI (JV.int 60))
        let _ := (<- JR.callSuper "AllBinaryGameCanvas" this "initApp_1" #[(<- JR.getField this "abeClientInformation")])
        if JR.truth (JR.not (<- JR.callInherited this "GDGameGameCanvas" "isRunning_0" #[])) then
            return JV.null
        if JR.truth (JR.not (<- JR.callInherited this "GDGameGameCanvas" "isInitialized_0" #[])) then
            if JR.truth (JR.not (<- JR.callInherited this "GDGameGameCanvas" "isRunning_0" #[])) then
                return JV.null
            let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
            let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[(<- JR.getField this "portion"), (JV.str "Main Processors")])
            let _ := (<- JR.callInherited this "GDGameGameCanvas" "setWait_1" #[(<- JR.getField this "WAIT")])
            let _ := (<- JR.callInherited this "GDGameGameCanvas" "loadState_0" #[])
            let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
            let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
            let mut l_gameFeatureFactory : JV := (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[])
            if JR.truth (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_gameFeatureFactory "ARTIFICIAL_INTELLEGENCE_PROCESSOR")]) then
                let _ := (<- JR.call l_list "add_1" #[(<- JR.new "OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" #[])])
                pure ()
            if JR.truth (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_gameFeatureFactory "GAME_INPUT_LAYER_PROCESSOR")]) then
                let _ := (<- JR.call l_list "add_1" #[(<- JR.new "OptimizedGameInputLayerProcessorForCollidableLayer" #[])])
                pure ()
            if JR.truth (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_gameFeatureFactory "COLLIDABLE_INTERFACE_LAYER_PROCESSOR")]) then
                let _ := (<- JR.call l_list "add_1" #[(<- JR.new "OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" #[])])
                pure ()
            if JR.truth (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_gameFeatureFactory "TICKABLE_LAYER_PROCESSOR")]) then
                let _ := (<- JR.call l_list "add_1" #[(<- JR.new "OptimizedTickableLayerProcessor" #[])])
                pure ()
            let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "gameLayerManager") "setLayerProcessorList_1" #[l_list])
            let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[(<- JR.getField this "portion"), (JV.str "Initializing Game")])
            pure ()
        let _ := (<- JR.call this "buildGameInit_1" #[(JV.bool false)])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameGameCanvas" "commonStrings") "EXCEPTION"), this, (JV.str "_init"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_buildGameInit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isProgress : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "GDGameGameCanvas" "loadResources_1" #[(<- JR.call (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "gameLayerManager") "getGameInfo_0" #[]) "getCurrentLevel_0" #[])])
    let mut l_progressCanvas : JV := (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
    let mut l_portion : JV := (JR.asI (JV.int 30))
    if JR.truth (<- JR.cand l_isProgress (do pure (<- JR.callInherited this "GDGameGameCanvas" "isMainCanvas_0" #[]))) then
        let _ := (<- JR.call l_progressCanvas "start_0" #[])
        let _ := (<- JR.call (<- JR.callInherited this "GDGameGameCanvas" "getCustomCommandListener_0" #[]) "commandAction_2" #[(<- JR.getField (<- JR.callStatic "MyCommandsFactory" "getInstance_0" #[]) "SET_DISPLAYABLE"), l_progressCanvas])
        l_portion := (JR.asI (JV.int 4))
        pure ()
    let _ := (<- JR.call (<- JR.callStatic "PrimaryPlayerQueueFactory" "getInstance_0" #[]) "clear_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "clear_0" #[])
    let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "gameLayerManager") "cleanup_0" #[])
    if JR.truth (JR.not (<- JR.callInherited this "GDGameGameCanvas" "isRunning_0" #[])) then
        return JV.null
    let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[(<- JR.getField this "portion"), (JV.str "Building Game Level")])
    let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[(<- JR.getField this "portion"), (JV.str "Set Background")])
    if JR.truth (JR.not (<- JR.callInherited this "GDGameGameCanvas" "isRunning_0" #[])) then
        return JV.null
    let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "gameLayerManager") "append_1" #[(<- JR.new "PlayerGameInputGameLayer" #[(JV.int 0)])])
    let _ := (<- JR.call l_progressCanvas "addNormalPortion_2" #[(<- JR.getField this "portion"), (JV.str "Ending Custom Build")])
    if JR.truth (<- JR.ne (<- JR.call (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "gameLayerManager") "getGameInfo_0" #[]) "getGameType_0" #[]) (<- JR.getField (<- JR.callStatic "GameTypeFactory" "getInstance_0" #[]) "BOT")) then
        pure ()
    let _ := (<- JR.callSuper "AllBinaryGameCanvas" this "buildGame_1" #[(<- JR.getField this "portion")])
    let _ := (<- JR.call (<- JR.callInherited this "GDGameGameCanvas" "getStartIntermissionInterface_0" #[]) "setEnabled_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.callInherited this "GDGameGameCanvas" "getEndLevelIntermissionInterface_0" #[]) "setEnabled_1" #[(JV.bool false)])
    let _ := (<- JR.call this "setGameState_1" #[(<- JR.getField (<- JR.getInherited this "GDGameGameCanvas" "gameStateFactory") "PLAYING_GAME_STATE")])
    pure JV.null


def m_setGameState_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameState : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AllBinaryGameCanvas" this "setGameState_1" #[l_gameState])
    let mut l_intermissionFactory : JV := (<- JR.callStatic "IntermissionFactory" "getInstance_0" #[])
    if JR.truth (<- JR.eq (<- JR.callInherited this "GDGameGameCanvas" "getGameState_0" #[]) (<- JR.getField (<- JR.getInherited this "GDGameGameCanvas" "gameStateFactory") "PLAYING_GAME_STATE")) then
        let _ := (<- JR.callInherited this "GDGameGameCanvas" "setMainStateProcessor_1" #[(<- JR.callInherited this "GDGameGameCanvas" "getProcessGameProcessor_0" #[])])
        pure ()
    else
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.callInherited this "GDGameGameCanvas" "getGameState_0" #[]) (<- JR.getField l_intermissionFactory "WAIT_LEVEL_INTERMISSION_GAME_STATE")) (do pure (<- JR.eq (<- JR.callInherited this "GDGameGameCanvas" "getGameState_0" #[]) (<- JR.getField l_intermissionFactory "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")))) (do pure (<- JR.eq (<- JR.callInherited this "GDGameGameCanvas" "getGameState_0" #[]) (<- JR.getField l_intermissionFactory "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")))) then
            pure ()
        else
            let _ := (<- JR.callInherited this "GDGameGameCanvas" "setMainStateProcessor_1" #[(<- JR.callInherited this "GDGameGameCanvas" "getProcessGameProcessor_0" #[])])
            pure ()
    pure JV.null


def m_draw_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callInherited this "GDGameGameCanvas" "clear_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "basicSetColorUtil") "setBasicColorP_2" #[l_graphics, (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "gameLayerManager") "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "gameLayerManager") "paint_3" #[l_graphics, (JV.int 0), (JV.int 0)])
    let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "nonBotPaintable") "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "gameSpecificPaintable") "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getField this "gamePerformanceInitUpdatePaintable") "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "touchPaintable") "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getInherited this "GDGameGameCanvas" "screenCapture") "saveFrame_0" #[])
    let mut l_halfHeight : JV := (JR.asI (<- JR.call (<- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[]) "getLastHalfHeight_0" #[]))
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.call (<- JR.getField this "gyroOrientationSensor") "toString_0" #[]), (JV.int 0), (<- JR.add (<- JR.add l_halfHeight (JV.int 30)) (JV.int 60)), (JV.int 0)])
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.call (<- JR.getField this "accelerometerOrientationSensor") "toString_0" #[]), (JV.int 0), (<- JR.add (<- JR.add l_halfHeight (JV.int 30)) (JV.int 75)), (JV.int 0)])
    let _ := (<- JR.call (<- JR.callInherited this "GDGameGameCanvas" "getTouchPaintableP_0" #[]) "paint_1" #[l_graphics])
    pure JV.null


def m_processGame_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "playerTimeDelayHelper") "isTimeTNT_0" #[]) then
        if JR.truth (<- JR.call (<- JR.getField this "features") "isFeature_1" #[(<- JR.getField this "soundGameFeature")]) then
            pure ()
        pure ()
    let _ := (<- JR.callSuper "AllBinaryGameCanvas" this "processGame_0" #[])
    let _ := (<- JR.call (<- JR.getField this "gamePerformanceInitUpdatePaintable") "update_0" #[])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_commandListener : JV := (JR.arg jargs 1)
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "AllBinaryGameCanvas" this #[l_commandListener, l_allBinaryGameLayerManager, (<- JR.new "BasicHighScoresFactory" #[l_abeClientInformation, (<- JR.callStatic "GDGameSoftwareInfo" "getInstance_0" #[])]), (<- JR.new "GDGameStaticInitializerFactory" #[]), (JV.bool false)]
    let _ <- jfields this
    JR.setField this "abeClientInformation" l_abeClientInformation
    pure this

initialize JR.registerClass {
    name := "GDGameGameCanvas",
    javaName := "org.allbinary.game.canvas.GDGameGameCanvas",
    super := "AllBinaryGameCanvas",
    interfaces := #[],
    isInterface := false,
    fields := #[("WAIT", (JV.int 0)), ("portion", (JV.int 0)), ("abeClientInformation", JV.null), ("gamePerformanceInitUpdatePaintable", JV.null), ("gyroOrientationSensor", JV.null), ("accelerometerOrientationSensor", JV.null), ("playerTimeDelayHelper", JV.null), ("primaryPlayerQueue", JV.null), ("secondaryPlayerQueue", JV.null), ("features", JV.null), ("soundGameFeature", JV.null)],
    statics := #[],
    methods := #[
        ("initSpecialPaint_0", #[], false, m_initSpecialPaint_0), 
        ("mediaInit_0", #[], false, m_mediaInit_0), 
        ("updateTouch_0", #[], false, m_updateTouch_0), 
        ("initConfigurable_1", #["AbeClientInformationInterface"], false, m_initConfigurable_1), 
        ("threadInit_0", #[], false, m_threadInit_0), 
        ("buildGameInit_1", #["boolean"], false, m_buildGameInit_1), 
        ("setGameState_1", #["GameState"], false, m_setGameState_1), 
        ("draw_1", #["Graphics"], false, m_draw_1), 
        ("processGame_0", #[], false, m_processGame_0), 
        ("jinit_3", #["AbeClientInformationInterface", "CommandListener", "AllBinaryGameLayerManager"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameGameCanvas


namespace jclass_GDGameGameCanvas_GDStartIntermissionPaintable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_combatGameCanvas : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "StartIntermissionPaintable" this #[l_combatGameCanvas, (<- JR.arrayOf "L" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED"), (<- JR.callStatic "J_javax_microedition_lcdui_Font" "getDefaultFont_0" #[])]
    let _ <- jfields this
    JR.setInherited this "GDGameGameCanvas_GDStartIntermissionPaintable" "lineYOffsetArray" (<- JR.arrayOf "I" #[(JV.int 0)])
    pure this

initialize JR.registerClass {
    name := "GDGameGameCanvas_GDStartIntermissionPaintable",
    javaName := "org.allbinary.game.canvas.GDGameGameCanvas$1GDStartIntermissionPaintable",
    super := "StartIntermissionPaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["AllBinaryGameCanvas"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameGameCanvas_GDStartIntermissionPaintable


