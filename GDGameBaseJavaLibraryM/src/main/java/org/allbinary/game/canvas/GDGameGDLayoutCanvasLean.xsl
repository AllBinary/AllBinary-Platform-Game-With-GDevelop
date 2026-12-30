<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGamePhase1Canvas

def jfields (this : JV) : JM JV := do
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "imageCache" (&lt;- JR.callStatic "ImageCacheFactory" "getInstance_0" #[])
    JR.setField this "GD_LAYOUT_COLOR" (JV.str "GDLayout1Color")
    JR.setField this "WAIT" (JR.asI (&lt;- JR.call (&lt;- JR.callStatic "GameSpeed" "getInstance_0" #[]) "getDelay_0" #[]))
    JR.setField this "portion" (JR.asI (JV.int 4))
    JR.setField this "gdResources" (&lt;- JR.callStatic "GDResources" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "stringBuilder" (&lt;- JR.new "StringMaker" #[])
    JR.setField this "specialAnimation" (&lt;- JR.callStatic "SpecialAnimation" "getInstance_0" #[])
    JR.setField this "tileLayerPaintable" (&lt;- JR.callStatic "NullPaintable" "getInstance_0" #[])
    JR.setField this "gdGameInputProcessor" (&lt;- JR.new "GDGameInputProcessor" #[])
    JR.setField this "downKeyEventHandler" (&lt;- JR.callStatic "DownKeyEventHandler" "getInstance_0" #[])
    JR.setField this "upKeyEventHandler" (&lt;- JR.callStatic "UpKeyEventHandler" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "initGameProcessor" (&lt;- JR.new "InitGameProcessor" #[this])
    JR.setField this "gamePerformanceInitUpdatePaintable" (&lt;- JR.new "GamePerformanceInitUpdatePaintable" #[])
    JR.setField this "gyroOrientationSensor" (&lt;- JR.callStatic "GyroSensorFactory" "getInstance_0" #[])
    JR.setField this "accelerometerOrientationSensor" (&lt;- JR.callStatic "AccelerometerSensorFactory" "getInstance_0" #[])
    JR.setField this "playerTimeDelayHelper" (&lt;- JR.new "TimeDelayHelper" #[(JV.int 2000)])
    JR.setField this "primaryPlayerQueue" (&lt;- JR.callStatic "PrimaryPlayerQueueFactory" "getInstance_0" #[])
    JR.setField this "secondaryPlayerQueue" (&lt;- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[])
    JR.setField this "features" (&lt;- JR.callStatic "Features" "getInstance_0" #[])
    JR.setField this "soundGameFeature" (&lt;- JR.getField (&lt;- JR.callStatic "GameFeatureFactory" "getInstance_0" #[]) "SOUND")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInGameMenuBehavior_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.callStatic "BaseMenuBehavior" "getInstance_0" #[])


def m_setProcessGameProcessorInit_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.call (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[]) "isInGame_0" #[]) then
        let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "setProcessGameProcessor_1" #[(&lt;- JR.new "GameProcessor" #[this])])
        if JR.truth (&lt;- JR.eq (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getMainStateProcessor_0" #[]) (&lt;- JR.getField this "initGameProcessor")) then
            if JR.truth (&lt;- JR.eq (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getGameState_0" #[]) (&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameStateFactory") "PLAYING_GAME_STATE")) then
                let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "setMainStateProcessor_1" #[(&lt;- JR.callInherited this "GDGamePhase1Canvas" "getProcessGameProcessor_0" #[])])
                pure ()
            pure ()
        pure ()
    else
        let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "setProcessGameProcessor_1" #[(&lt;- JR.getField this "initGameProcessor")])
        pure ()
    pure JV.null


def m_setPlayingGameState_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "setWait_1" #[(&lt;- JR.getField this "WAIT")])
    let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "setGameSpecificPaintableP_1" #[(&lt;- JR.newWith "GDGamePhase1Canvas_jAnon1" this #[] #[])])
    pure JV.null


def m_open_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "open_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "open_0" #[])
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "close_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "close_0" #[])
    pure JV.null


def m_initSpecialPaint_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "initSpecialPaint_0" #[])
    JR.setField (&lt;- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "enabled" (JV.bool false)
    let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "setStartIntermissionPaintable_1" #[(&lt;- JR.callStatic "NullInitUpdatePaintable" "getInstance_0" #[])])
    pure JV.null


def m_mediaInit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "commonStrings") "START"), this, (JV.str "mediaInit")])
    let _ := (&lt;- JR.callStatic "AllBinaryMediaManager" "init_1" #[(&lt;- JR.callStatic "GDGameSoundsFactory" "getInstance_0" #[])])
    pure JV.null


def m_updateTouch_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameInfo : JV := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager") "getGameInfo_0" #[])
    pure JV.null


def m_initConfigurable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    try
        let mut l_progressCanvas : JV := (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
        if JR.truth (&lt;- JR.call (&lt;- JR.callStatic "ChangedGameFeatureListener" "getInstance_0" #[]) "isChanged_0" #[]) then
            let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "initConfigurable_1" #[l_abeClientInformation])
            let _ := (&lt;- JR.callStatic "AllBinaryVibration" "init_0" #[])
            let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "initConfigurablePortion_1" #[(&lt;- JR.getField this "portion")])
            let _ := (&lt;- JR.call (&lt;- JR.callStatic "ChangedGameFeatureListener" "getInstance_0" #[]) "setChanged_1" #[(JV.bool false)])
            if JR.truth (JR.not (&lt;- JR.callInherited this "GDGamePhase1Canvas" "isRunning_0" #[])) then
                return JV.null
            pure ()
        else
            let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(JV.int 4), (JV.str "Skipping Configurable")])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "commonStrings") "EXCEPTION"), this, (JV.str "initConfigurable"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_threadInit_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_portion : JV := (JR.asI (JV.int 60))
        let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "initApp_1" #[(&lt;- JR.getField this "abeClientInformation")])
        if JR.truth (JR.not (&lt;- JR.callInherited this "GDGamePhase1Canvas" "isRunning_0" #[])) then
            return JV.null
        if JR.truth (JR.not (&lt;- JR.callInherited this "GDGamePhase1Canvas" "isInitialized_0" #[])) then
            if JR.truth (JR.not (&lt;- JR.callInherited this "GDGamePhase1Canvas" "isRunning_0" #[])) then
                return JV.null
            let mut l_progressCanvas : JV := (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
            let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Main Processors")])
            let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "setWait_1" #[(&lt;- JR.getField this "WAIT")])
            let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "loadState_0" #[])
            let mut l_list : JV := (&lt;- JR.new "BasicArrayListD" #[])
            let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
            let mut l_gameFeatureFactory : JV := (&lt;- JR.callStatic "GameFeatureFactory" "getInstance_0" #[])
            if JR.truth (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_gameFeatureFactory "ARTIFICIAL_INTELLEGENCE_PROCESSOR")]) then
                let _ := (&lt;- JR.call l_list "add_1" #[(&lt;- JR.new "OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" #[])])
                pure ()
            if JR.truth (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_gameFeatureFactory "GAME_INPUT_LAYER_PROCESSOR")]) then
                let _ := (&lt;- JR.call l_list "add_1" #[(&lt;- JR.new "OptimizedGameInputLayerProcessorForCollidableLayer" #[])])
                pure ()
            if JR.truth (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_gameFeatureFactory "TICKABLE_LAYER_PROCESSOR")]) then
                let _ := (&lt;- JR.call l_list "add_1" #[(&lt;- JR.new "OptimizedTickableLayerProcessor" #[])])
                pure ()
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager") "setLayerProcessorList_1" #[l_list])
            let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Initializing Game")])
            pure ()
        let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "addPlayerGameInput_1" #[(&lt;- JR.call (&lt;- JR.getField this "gdGameInputProcessor") "getPlayerGameInput_0" #[])])
        let _ := (&lt;- JR.call this "buildGame_1" #[(JV.bool false)])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "FullScreenUtil" "getInstance_0" #[]) "initOnRun_2" #[this, (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getCustomCommandListener_0" #[])])
        pure ()
    catch jex1 =&gt;
        if (&lt;- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "commonStrings") "EXCEPTION"), this, (JV.str "_init"), l_e])
            pure ()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        else
            throw jex1
    pure JV.null


def m_buildGame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isProgress : JV := (JR.arg jargs 0)
    JR.setField this "specialAnimation" (&lt;- JR.callStatic "GD0SpecialAnimation" "getInstance_2" #[this, (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager")])
    let _ := (&lt;- JR.call this "setPlayingGameState_0" #[])
    let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "loadResources_1" #[(&lt;- JR.call (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager") "getGameInfo_0" #[]) "getCurrentLevel_0" #[])])
    let mut l_progressCanvas : JV := (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
    let mut l_portion : JV := (JR.asI (JV.int 30))
    if JR.truth (&lt;- JR.cand l_isProgress (do pure (&lt;- JR.callInherited this "GDGamePhase1Canvas" "isMainCanvas_0" #[]))) then
        let _ := (&lt;- JR.call l_progressCanvas "start_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getCustomCommandListener_0" #[]) "commandAction_2" #[(&lt;- JR.getField (&lt;- JR.callStatic "MyCommandsFactory" "getInstance_0" #[]) "SET_DISPLAYABLE"), l_progressCanvas])
        l_portion := (JR.asI (JV.int 4))
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "PrimaryPlayerQueueFactory" "getInstance_0" #[]) "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "clear_0" #[])
    if JR.truth (JR.not (&lt;- JR.callInherited this "GDGamePhase1Canvas" "isRunning_0" #[])) then
        return JV.null
    let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Building Game Level")])
    let mut l_layerManager : JV := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getLayerManager_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.new "GDGamePhase1LevelBuilder" #[l_layerManager]) "build_0" #[])
    let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Set Background")])
    if JR.truth (JR.not (&lt;- JR.callInherited this "GDGamePhase1Canvas" "isRunning_0" #[])) then
        return JV.null
    let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Ending Custom Build")])
    if JR.truth (&lt;- JR.ne (&lt;- JR.call (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager") "getGameInfo_0" #[]) "getGameType_0" #[]) (&lt;- JR.getField (&lt;- JR.callStatic "GameTypeFactory" "getInstance_0" #[]) "BOT")) then
        pure ()
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "buildGame_1" #[(&lt;- JR.getField this "portion")])
    let _ := (&lt;- JR.call (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getStartIntermissionInterface_0" #[]) "setEnabled_1" #[(JV.bool true)])
    let _ := (&lt;- JR.call (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getEndLevelIntermissionInterface_0" #[]) "setEnabled_1" #[(JV.bool false)])
    let _ := (&lt;- JR.call this "setGameState_1" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameStateFactory") "PLAYING_GAME_STATE")])
    pure JV.null


def m_setGameState_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameState : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "setGameState_1" #[l_gameState])
    let mut l_intermissionFactory : JV := (&lt;- JR.callStatic "IntermissionFactory" "getInstance_0" #[])
    if JR.truth (&lt;- JR.eq (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getGameState_0" #[]) (&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameStateFactory") "PLAYING_GAME_STATE")) then
        let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "setMainStateProcessor_1" #[(&lt;- JR.callInherited this "GDGamePhase1Canvas" "getProcessGameProcessor_0" #[])])
        pure ()
    else
        if JR.truth (&lt;- JR.cor (&lt;- JR.cor (&lt;- JR.eq (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getGameState_0" #[]) (&lt;- JR.getField l_intermissionFactory "WAIT_LEVEL_INTERMISSION_GAME_STATE")) (do pure (&lt;- JR.eq (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getGameState_0" #[]) (&lt;- JR.getField l_intermissionFactory "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")))) (do pure (&lt;- JR.eq (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getGameState_0" #[]) (&lt;- JR.getField l_intermissionFactory "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")))) then
            pure ()
        else
            let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "setMainStateProcessor_1" #[(&lt;- JR.callInherited this "GDGamePhase1Canvas" "getProcessGameProcessor_0" #[])])
            pure ()
    pure JV.null


def m_draw_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "clear_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "basicSetColorUtil") "setBasicColorP_2" #[l_graphics, (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager") "getForegroundBasicColor_0" #[])])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "tileLayerPaintable") "paint_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager") "paint_3" #[l_graphics, (JV.int 0), (JV.int 0)])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "nonBotPaintable") "paint_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameSpecificPaintable") "paint_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "touchPaintable") "paint_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "screenCapture") "saveFrame_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.callInherited this "GDGamePhase1Canvas" "getTouchPaintableP_0" #[]) "paint_1" #[l_graphics])
    pure JV.null


def m_processGame_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "playerTimeDelayHelper") "isTimeTNT_0" #[]) then
        if JR.truth (&lt;- JR.call (&lt;- JR.getField this "features") "isFeature_1" #[(&lt;- JR.getField this "soundGameFeature")]) then
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "processGame_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gamePerformanceInitUpdatePaintable") "update_0" #[])
    pure JV.null


def m_processPlayingGame_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "reset_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "musicManager") "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdGameInputProcessor") "process_2" #[(&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager"), (&lt;- JR.getField this "specialAnimation")])
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "processPlayingGame_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "log_2" #[(&lt;- JR.getField this "stringBuilder"), this])
    pure JV.null


def m_nextSong_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextSongSound : JV := (JR.arg jargs 0)
    let mut l_leftVolume : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rightVolume : JV := (JR.asI (JR.arg jargs 2))
    let _ := (&lt;- JR.call (&lt;- JR.getField this "musicManager") "nextSong_3" #[l_nextSongSound, l_leftVolume, l_rightVolume])
    pure JV.null


def m_endGameThread_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "endGameThread_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "musicManager") "stop_0" #[])
    pure JV.null


def m_addCommands_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameCommandFactory : JV := (&lt;- JR.callStatic "GDGameCommandFactory" "getInstance_0" #[])
    let mut l_gameCommandsFactory : JV := (&lt;- JR.callStatic "GameCommandsFactory" "getInstance_0" #[])
    let mut l_myCommandsFactory : JV := (&lt;- JR.callStatic "MyCommandsFactory" "getInstance_0" #[])
    if JR.truth (&lt;- JR.ne (&lt;- JR.callStatic "DebugFactory" "getInstance_0" #[]) (&lt;- JR.callStatic "NoDebug" "getInstance_0" #[])) then
        let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "addCommand_1" #[(&lt;- JR.getField l_gameCommandsFactory "START_TRACE")])
        pure ()
    let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "addCommand_1" #[(&lt;- JR.getField l_gameCommandsFactory "RESTART_COMMAND")])
    let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "addCommand_1" #[(&lt;- JR.getField l_myCommandsFactory "PAUSE_COMMAND")])
    let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "addCommand_1" #[(&lt;- JR.getField l_gameCommandsFactory "QUIT_COMMAND")])
    pure JV.null


def m_handleRawKey_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    let mut l_deviceId : JV := (JR.asI (JR.arg jargs 1))
    let mut l_repeated : JV := (JR.arg jargs 2)
    pure JV.null


def m_addKeyInputListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_playerGameInput : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "addKeyInputListener_1" #[l_playerGameInput])
    let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.getField this "downKeyEventHandler") "getInstanceForPlayer_1" #[(&lt;- JR.call l_playerGameInput "getPlayerInputId_0" #[])]) "addListenerSingleThreaded_1" #[l_playerGameInput])
    let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.getField this "upKeyEventHandler") "getInstanceForPlayer_1" #[(&lt;- JR.call l_playerGameInput "getPlayerInputId_0" #[])]) "addListenerSingleThreaded_1" #[l_playerGameInput])
    pure JV.null


def m_removeAllGameKeyInputListenersOnBuild_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_removeKeyInputListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_playerGameInput : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "removeKeyInputListener_1" #[l_playerGameInput])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "downKeyEventHandler") "removeListener_1" #[l_playerGameInput])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "upKeyEventHandler") "removeListener_1" #[l_playerGameInput])
    pure JV.null


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "setRunning_1" #[l_running])
    try
        let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        if JR.truth (&lt;- JR.cand ((&lt;- JR.cor (&lt;- JR.call l_features "isDefault_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")]) (do pure (&lt;- JR.callStatic "J2MEUtil" "isHTML_0" #[])))) (do pure (JR.not l_running))) then
            let mut l_currentDisplayableFactory : JV := (&lt;- JR.callStatic "CurrentDisplayableFactory" "getInstance_0" #[])
            let _ := (&lt;- JR.call l_currentDisplayableFactory "clearRunnable_0" #[])
            let _ := (&lt;- JR.call this "end_0" #[])
            pure ()
        pure ()
    catch jex2 =&gt;
        if (&lt;- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getInherited this "GDGamePhase1Canvas" "SET_RUNNING"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_end2_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_end_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "end_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "musicManager") "stop_0" #[])
        let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "cleanupManager_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "reset_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[]) "reset_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "commonStrings") "END")])
        pure ()
    catch jex3 =&gt;
        if (&lt;- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGamePhase1Canvas" "commonStrings") "END"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_commandListener : JV := (JR.arg jargs 1)
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "CombatGameCanvas" this #[l_commandListener, l_allBinaryGameLayerManager, (&lt;- JR.callStatic "NoHighScoresFactory" "getInstance_0" #[]), (&lt;- JR.new "GDGameStaticInitializerFactory" #[]), (JV.bool false)]
    let _ &lt;- jfields this
    JR.setField (&lt;- JR.getField this "gdResources") "currentLayoutRequiredTotal" (JR.asI (JV.int 0))
    JR.setField this "abeClientInformation" l_abeClientInformation
    JR.setField this "musicManager" (&lt;- JR.callStatic "MusicManagerFactory" "createMusicManager_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GD0GameMusicFactory" "getInstance_0" #[]) "soundList")])
    let _ := (&lt;- JR.callInherited this "GDGamePhase1Canvas" "cleanupGame_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "LayerManagerEventHandler" "getInstance_0" #[]) "addListener_1" #[(&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])])
    let mut l_backgroundBasicColor : JV := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[(&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 99), (JV.int 99), (JV.int 99)])])
    let mut l_foregroundBasicColor : JV := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[(&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (&lt;- JR.sub (JV.int 255) (&lt;- JR.getField l_backgroundBasicColor "red")), (&lt;- JR.sub (JV.int 255) (&lt;- JR.getField l_backgroundBasicColor "green")), (&lt;- JR.sub (JV.int 255) (&lt;- JR.getField l_backgroundBasicColor "blue"))])])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager") "setBackgroundBasicColor_1" #[l_backgroundBasicColor])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGamePhase1Canvas" "gameLayerManager") "setForegroundBasicColor_1" #[l_foregroundBasicColor])
    pure this

initialize JR.registerClass {
    name := "GDGamePhase1Canvas",
    javaName := "org.allbinary.game.canvas.GDGamePhase1Canvas",
    super := "CombatGameCanvas",
    interfaces := #[],
    isInterface := false,
    fields := #[("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("imageCache", JV.null), ("GD_LAYOUT_COLOR", JV.null), ("WAIT", (JV.int 0)), ("portion", (JV.int 0)), ("gdResources", JV.null), ("gdNodeStatsFactory", JV.null), ("stringBuilder", JV.null), ("specialAnimation", JV.null), ("tileLayerPaintable", JV.null), ("gdGameInputProcessor", JV.null), ("downKeyEventHandler", JV.null), ("upKeyEventHandler", JV.null), ("smallIntegerSingletonFactory", JV.null), ("musicManager", JV.null), ("abeClientInformation", JV.null), ("initGameProcessor", JV.null), ("gamePerformanceInitUpdatePaintable", JV.null), ("gyroOrientationSensor", JV.null), ("accelerometerOrientationSensor", JV.null), ("playerTimeDelayHelper", JV.null), ("primaryPlayerQueue", JV.null), ("secondaryPlayerQueue", JV.null), ("features", JV.null), ("soundGameFeature", JV.null)],
    statics := #[],
    methods := #[
        ("getInGameMenuBehavior_0", #[], false, m_getInGameMenuBehavior_0), 
        ("setProcessGameProcessorInit_0", #[], false, m_setProcessGameProcessorInit_0), 
        ("setPlayingGameState_0", #[], false, m_setPlayingGameState_0), 
        ("open_0", #[], false, m_open_0), 
        ("close_0", #[], false, m_close_0), 
        ("initSpecialPaint_0", #[], false, m_initSpecialPaint_0), 
        ("mediaInit_0", #[], false, m_mediaInit_0), 
        ("updateTouch_0", #[], false, m_updateTouch_0), 
        ("initConfigurable_1", #["AbeClientInformationInterface"], false, m_initConfigurable_1), 
        ("threadInit_0", #[], false, m_threadInit_0), 
        ("buildGame_1", #["boolean"], false, m_buildGame_1), 
        ("setGameState_1", #["GameState"], false, m_setGameState_1), 
        ("draw_1", #["Graphics"], false, m_draw_1), 
        ("processGame_0", #[], false, m_processGame_0), 
        ("processPlayingGame_0", #[], false, m_processPlayingGame_0), 
        ("nextSong_3", #["Sound", "int", "int"], false, m_nextSong_3), 
        ("endGameThread_0", #[], false, m_endGameThread_0), 
        ("addCommands_0", #[], false, m_addCommands_0), 
        ("handleRawKey_3", #["int", "int", "boolean"], false, m_handleRawKey_3), 
        ("addKeyInputListener_1", #["PlayerGameInput"], false, m_addKeyInputListener_1), 
        ("removeAllGameKeyInputListenersOnBuild_0", #[], false, m_removeAllGameKeyInputListenersOnBuild_0), 
        ("removeKeyInputListener_1", #["PlayerGameInput"], false, m_removeKeyInputListener_1), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("end2_0", #[], false, m_end2_0), 
        ("end_0", #[], false, m_end_0), 
        ("jinit_3", #["AbeClientInformationInterface", "CommandListener", "AllBinaryGameLayerManager"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGamePhase1Canvas


namespace jclass_GDGamePhase1Canvas_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "specialAnimation" (&lt;- JR.callStatic "GD0SpecialAnimation" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "paintXY_3" #[l_graphics, (JV.int 0), (JV.int 0)])
    pure JV.null


def m_paintThreed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "paintThreedXYZ_4" #[l_graphics, (JV.int 0), (JV.int 0), (JV.int 0)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Paintable" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGamePhase1Canvas_jAnon1",
    javaName := "org.allbinary.game.canvas.GDGamePhase1Canvas$1",
    super := "Paintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("specialAnimation", JV.null)],
    statics := #[],
    methods := #[
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("paintThreed_1", #["Graphics"], false, m_paintThreed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGamePhase1Canvas_jAnon1


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameTitleCanvas

def jfields (this : JV) : JM JV := do
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "imageCache" (&lt;- JR.callStatic "ImageCacheFactory" "getInstance_0" #[])
    JR.setField this "GD_LAYOUT_COLOR" (JV.str "GDLayout2Color")
    JR.setField this "WAIT" (JR.asI (&lt;- JR.call (&lt;- JR.callStatic "GameSpeed" "getInstance_0" #[]) "getDelay_0" #[]))
    JR.setField this "portion" (JR.asI (JV.int 4))
    JR.setField this "gdResources" (&lt;- JR.callStatic "GDResources" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "stringBuilder" (&lt;- JR.new "StringMaker" #[])
    JR.setField this "specialAnimation" (&lt;- JR.callStatic "SpecialAnimation" "getInstance_0" #[])
    JR.setField this "tileLayerPaintable" (&lt;- JR.callStatic "NullPaintable" "getInstance_0" #[])
    JR.setField this "gdGameInputProcessor" (&lt;- JR.new "GDGameInputProcessor" #[])
    JR.setField this "downKeyEventHandler" (&lt;- JR.callStatic "DownKeyEventHandler" "getInstance_0" #[])
    JR.setField this "upKeyEventHandler" (&lt;- JR.callStatic "UpKeyEventHandler" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "initGameProcessor" (&lt;- JR.new "InitGameProcessor" #[this])
    JR.setField this "gamePerformanceInitUpdatePaintable" (&lt;- JR.new "GamePerformanceInitUpdatePaintable" #[])
    JR.setField this "gyroOrientationSensor" (&lt;- JR.callStatic "GyroSensorFactory" "getInstance_0" #[])
    JR.setField this "accelerometerOrientationSensor" (&lt;- JR.callStatic "AccelerometerSensorFactory" "getInstance_0" #[])
    JR.setField this "playerTimeDelayHelper" (&lt;- JR.new "TimeDelayHelper" #[(JV.int 2000)])
    JR.setField this "primaryPlayerQueue" (&lt;- JR.callStatic "PrimaryPlayerQueueFactory" "getInstance_0" #[])
    JR.setField this "secondaryPlayerQueue" (&lt;- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[])
    JR.setField this "features" (&lt;- JR.callStatic "Features" "getInstance_0" #[])
    JR.setField this "soundGameFeature" (&lt;- JR.getField (&lt;- JR.callStatic "GameFeatureFactory" "getInstance_0" #[]) "SOUND")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInGameMenuBehavior_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.callStatic "BaseMenuBehavior" "getInstance_0" #[])


def m_setProcessGameProcessorInit_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.call (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[]) "isInGame_0" #[]) then
        let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "setProcessGameProcessor_1" #[(&lt;- JR.new "GameProcessor" #[this])])
        if JR.truth (&lt;- JR.eq (&lt;- JR.callInherited this "GDGameTitleCanvas" "getMainStateProcessor_0" #[]) (&lt;- JR.getField this "initGameProcessor")) then
            if JR.truth (&lt;- JR.eq (&lt;- JR.callInherited this "GDGameTitleCanvas" "getGameState_0" #[]) (&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameStateFactory") "PLAYING_GAME_STATE")) then
                let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "setMainStateProcessor_1" #[(&lt;- JR.callInherited this "GDGameTitleCanvas" "getProcessGameProcessor_0" #[])])
                pure ()
            pure ()
        pure ()
    else
        let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "setProcessGameProcessor_1" #[(&lt;- JR.getField this "initGameProcessor")])
        pure ()
    pure JV.null


def m_setPlayingGameState_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "setWait_1" #[(&lt;- JR.getField this "WAIT")])
    let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "setGameSpecificPaintableP_1" #[(&lt;- JR.newWith "GDGameTitleCanvas_jAnon1" this #[] #[])])
    pure JV.null


def m_open_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "open_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "open_0" #[])
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "close_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "close_0" #[])
    pure JV.null


def m_initSpecialPaint_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "initSpecialPaint_0" #[])
    JR.setField (&lt;- JR.callStatic "GameNotificationEventHandler" "getInstance_0" #[]) "enabled" (JV.bool false)
    let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "setStartIntermissionPaintable_1" #[(&lt;- JR.callStatic "NullInitUpdatePaintable" "getInstance_0" #[])])
    pure JV.null


def m_mediaInit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "commonStrings") "START"), this, (JV.str "mediaInit")])
    let _ := (&lt;- JR.callStatic "AllBinaryMediaManager" "init_1" #[(&lt;- JR.callStatic "GDGameSoundsFactory" "getInstance_0" #[])])
    pure JV.null


def m_updateTouch_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameInfo : JV := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager") "getGameInfo_0" #[])
    pure JV.null


def m_initConfigurable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    try
        let mut l_progressCanvas : JV := (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
        if JR.truth (&lt;- JR.call (&lt;- JR.callStatic "ChangedGameFeatureListener" "getInstance_0" #[]) "isChanged_0" #[]) then
            let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "initConfigurable_1" #[l_abeClientInformation])
            let _ := (&lt;- JR.callStatic "AllBinaryVibration" "init_0" #[])
            let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "initConfigurablePortion_1" #[(&lt;- JR.getField this "portion")])
            let _ := (&lt;- JR.call (&lt;- JR.callStatic "ChangedGameFeatureListener" "getInstance_0" #[]) "setChanged_1" #[(JV.bool false)])
            if JR.truth (JR.not (&lt;- JR.callInherited this "GDGameTitleCanvas" "isRunning_0" #[])) then
                return JV.null
            pure ()
        else
            let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(JV.int 4), (JV.str "Skipping Configurable")])
            pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "commonStrings") "EXCEPTION"), this, (JV.str "initConfigurable"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_threadInit_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_portion : JV := (JR.asI (JV.int 60))
        let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "initApp_1" #[(&lt;- JR.getField this "abeClientInformation")])
        if JR.truth (JR.not (&lt;- JR.callInherited this "GDGameTitleCanvas" "isRunning_0" #[])) then
            return JV.null
        if JR.truth (JR.not (&lt;- JR.callInherited this "GDGameTitleCanvas" "isInitialized_0" #[])) then
            if JR.truth (JR.not (&lt;- JR.callInherited this "GDGameTitleCanvas" "isRunning_0" #[])) then
                return JV.null
            let mut l_progressCanvas : JV := (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
            let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Main Processors")])
            let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "setWait_1" #[(&lt;- JR.getField this "WAIT")])
            let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "loadState_0" #[])
            let mut l_list : JV := (&lt;- JR.new "BasicArrayListD" #[])
            let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
            let mut l_gameFeatureFactory : JV := (&lt;- JR.callStatic "GameFeatureFactory" "getInstance_0" #[])
            if JR.truth (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_gameFeatureFactory "ARTIFICIAL_INTELLEGENCE_PROCESSOR")]) then
                let _ := (&lt;- JR.call l_list "add_1" #[(&lt;- JR.new "OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" #[])])
                pure ()
            if JR.truth (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_gameFeatureFactory "GAME_INPUT_LAYER_PROCESSOR")]) then
                let _ := (&lt;- JR.call l_list "add_1" #[(&lt;- JR.new "OptimizedGameInputLayerProcessorForCollidableLayer" #[])])
                pure ()
            if JR.truth (&lt;- JR.call l_features "isFeature_1" #[(&lt;- JR.getField l_gameFeatureFactory "TICKABLE_LAYER_PROCESSOR")]) then
                let _ := (&lt;- JR.call l_list "add_1" #[(&lt;- JR.new "OptimizedTickableLayerProcessor" #[])])
                pure ()
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager") "setLayerProcessorList_1" #[l_list])
            let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Initializing Game")])
            pure ()
        let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "addPlayerGameInput_1" #[(&lt;- JR.call (&lt;- JR.getField this "gdGameInputProcessor") "getPlayerGameInput_0" #[])])
        let _ := (&lt;- JR.call this "buildGame_1" #[(JV.bool false)])
        pure ()
    catch jex1 =&gt;
        if (&lt;- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "commonStrings") "EXCEPTION"), this, (JV.str "_init"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_buildGame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isProgress : JV := (JR.arg jargs 0)
    JR.setField this "specialAnimation" (&lt;- JR.callStatic "GD1SpecialAnimation" "getInstance_2" #[this, (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    let _ := (&lt;- JR.call this "setPlayingGameState_0" #[])
    let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "loadResources_1" #[(&lt;- JR.call (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager") "getGameInfo_0" #[]) "getCurrentLevel_0" #[])])
    let mut l_progressCanvas : JV := (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])
    let mut l_portion : JV := (JR.asI (JV.int 30))
    if JR.truth (&lt;- JR.cand l_isProgress (do pure (&lt;- JR.callInherited this "GDGameTitleCanvas" "isMainCanvas_0" #[]))) then
        let _ := (&lt;- JR.call l_progressCanvas "start_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.callInherited this "GDGameTitleCanvas" "getCustomCommandListener_0" #[]) "commandAction_2" #[(&lt;- JR.getField (&lt;- JR.callStatic "MyCommandsFactory" "getInstance_0" #[]) "SET_DISPLAYABLE"), l_progressCanvas])
        l_portion := (JR.asI (JV.int 4))
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "PrimaryPlayerQueueFactory" "getInstance_0" #[]) "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "clear_0" #[])
    if JR.truth (JR.not (&lt;- JR.callInherited this "GDGameTitleCanvas" "isRunning_0" #[])) then
        return JV.null
    let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Building Game Level")])
    let mut l_layerManager : JV := (&lt;- JR.callInherited this "GDGameTitleCanvas" "getLayerManager_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.new "GDGameTitleLevelBuilder" #[l_layerManager]) "build_0" #[])
    let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Set Background")])
    if JR.truth (JR.not (&lt;- JR.callInherited this "GDGameTitleCanvas" "isRunning_0" #[])) then
        return JV.null
    let _ := (&lt;- JR.call l_progressCanvas "addNormalPortion_2" #[(&lt;- JR.getField this "portion"), (JV.str "Ending Custom Build")])
    if JR.truth (&lt;- JR.ne (&lt;- JR.call (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager") "getGameInfo_0" #[]) "getGameType_0" #[]) (&lt;- JR.getField (&lt;- JR.callStatic "GameTypeFactory" "getInstance_0" #[]) "BOT")) then
        pure ()
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "buildGame_1" #[(&lt;- JR.getField this "portion")])
    let _ := (&lt;- JR.call (&lt;- JR.callInherited this "GDGameTitleCanvas" "getStartIntermissionInterface_0" #[]) "setEnabled_1" #[(JV.bool true)])
    let _ := (&lt;- JR.call (&lt;- JR.callInherited this "GDGameTitleCanvas" "getEndLevelIntermissionInterface_0" #[]) "setEnabled_1" #[(JV.bool false)])
    let _ := (&lt;- JR.call this "setGameState_1" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameStateFactory") "PLAYING_GAME_STATE")])
    pure JV.null


def m_setGameState_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameState : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "setGameState_1" #[l_gameState])
    let mut l_intermissionFactory : JV := (&lt;- JR.callStatic "IntermissionFactory" "getInstance_0" #[])
    if JR.truth (&lt;- JR.eq (&lt;- JR.callInherited this "GDGameTitleCanvas" "getGameState_0" #[]) (&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameStateFactory") "PLAYING_GAME_STATE")) then
        let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "setMainStateProcessor_1" #[(&lt;- JR.callInherited this "GDGameTitleCanvas" "getProcessGameProcessor_0" #[])])
        pure ()
    else
        if JR.truth (&lt;- JR.cor (&lt;- JR.cor (&lt;- JR.eq (&lt;- JR.callInherited this "GDGameTitleCanvas" "getGameState_0" #[]) (&lt;- JR.getField l_intermissionFactory "WAIT_LEVEL_INTERMISSION_GAME_STATE")) (do pure (&lt;- JR.eq (&lt;- JR.callInherited this "GDGameTitleCanvas" "getGameState_0" #[]) (&lt;- JR.getField l_intermissionFactory "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")))) (do pure (&lt;- JR.eq (&lt;- JR.callInherited this "GDGameTitleCanvas" "getGameState_0" #[]) (&lt;- JR.getField l_intermissionFactory "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")))) then
            pure ()
        else
            let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "setMainStateProcessor_1" #[(&lt;- JR.callInherited this "GDGameTitleCanvas" "getProcessGameProcessor_0" #[])])
            pure ()
    pure JV.null


def m_draw_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "clear_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "basicSetColorUtil") "setBasicColorP_2" #[l_graphics, (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager") "getForegroundBasicColor_0" #[])])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "tileLayerPaintable") "paint_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager") "paint_3" #[l_graphics, (JV.int 0), (JV.int 0)])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "nonBotPaintable") "paint_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameSpecificPaintable") "paint_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "touchPaintable") "paint_1" #[l_graphics])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "screenCapture") "saveFrame_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.callInherited this "GDGameTitleCanvas" "getTouchPaintableP_0" #[]) "paint_1" #[l_graphics])
    pure JV.null


def m_processGame_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.call (&lt;- JR.getField this "playerTimeDelayHelper") "isTimeTNT_0" #[]) then
        if JR.truth (&lt;- JR.call (&lt;- JR.getField this "features") "isFeature_1" #[(&lt;- JR.getField this "soundGameFeature")]) then
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "processGame_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gamePerformanceInitUpdatePaintable") "update_0" #[])
    pure JV.null


def m_processPlayingGame_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "reset_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "musicManager") "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdGameInputProcessor") "process_2" #[(&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager"), (&lt;- JR.getField this "specialAnimation")])
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "processPlayingGame_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "log_2" #[(&lt;- JR.getField this "stringBuilder"), this])
    pure JV.null


def m_nextSong_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextSongSound : JV := (JR.arg jargs 0)
    let mut l_leftVolume : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rightVolume : JV := (JR.asI (JR.arg jargs 2))
    let _ := (&lt;- JR.call (&lt;- JR.getField this "musicManager") "nextSong_3" #[l_nextSongSound, l_leftVolume, l_rightVolume])
    pure JV.null


def m_endGameThread_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "endGameThread_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "musicManager") "stop_0" #[])
    pure JV.null


def m_addCommands_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdGameCommandFactory : JV := (&lt;- JR.callStatic "GDGameCommandFactory" "getInstance_0" #[])
    let mut l_gameCommandsFactory : JV := (&lt;- JR.callStatic "GameCommandsFactory" "getInstance_0" #[])
    let mut l_myCommandsFactory : JV := (&lt;- JR.callStatic "MyCommandsFactory" "getInstance_0" #[])
    if JR.truth (&lt;- JR.ne (&lt;- JR.callStatic "DebugFactory" "getInstance_0" #[]) (&lt;- JR.callStatic "NoDebug" "getInstance_0" #[])) then
        let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "addCommand_1" #[(&lt;- JR.getField l_gameCommandsFactory "START_TRACE")])
        pure ()
    let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "addCommand_1" #[(&lt;- JR.getField l_gameCommandsFactory "RESTART_COMMAND")])
    let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "addCommand_1" #[(&lt;- JR.getField l_myCommandsFactory "PAUSE_COMMAND")])
    let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "addCommand_1" #[(&lt;- JR.getField l_gameCommandsFactory "QUIT_COMMAND")])
    pure JV.null


def m_handleRawKey_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    let mut l_deviceId : JV := (JR.asI (JR.arg jargs 1))
    let mut l_repeated : JV := (JR.arg jargs 2)
    pure JV.null


def m_addKeyInputListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_playerGameInput : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "addKeyInputListener_1" #[l_playerGameInput])
    let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.getField this "downKeyEventHandler") "getInstanceForPlayer_1" #[(&lt;- JR.call l_playerGameInput "getPlayerInputId_0" #[])]) "addListenerSingleThreaded_1" #[l_playerGameInput])
    let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.getField this "upKeyEventHandler") "getInstanceForPlayer_1" #[(&lt;- JR.call l_playerGameInput "getPlayerInputId_0" #[])]) "addListenerSingleThreaded_1" #[l_playerGameInput])
    pure JV.null


def m_removeKeyInputListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_playerGameInput : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "removeKeyInputListener_1" #[l_playerGameInput])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "downKeyEventHandler") "removeListener_1" #[l_playerGameInput])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "upKeyEventHandler") "removeListener_1" #[l_playerGameInput])
    pure JV.null


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "setRunning_1" #[l_running])
    try
        let mut l_features : JV := (&lt;- JR.callStatic "Features" "getInstance_0" #[])
        if JR.truth (&lt;- JR.cand ((&lt;- JR.cor (&lt;- JR.call l_features "isDefault_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")]) (do pure (&lt;- JR.callStatic "J2MEUtil" "isHTML_0" #[])))) (do pure (JR.not l_running))) then
            let mut l_currentDisplayableFactory : JV := (&lt;- JR.callStatic "CurrentDisplayableFactory" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            let _ := (&lt;- JR.call l_currentDisplayableFactory "clearRunnable_0" #[])
            let _ := (&lt;- JR.call this "end_0" #[])
            pure ()
        pure ()
    catch jex2 =&gt;
        if (&lt;- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getInherited this "GDGameTitleCanvas" "SET_RUNNING"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_end2_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_end_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.callSuper "CombatGameCanvas" this "end_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "musicManager") "stop_0" #[])
        let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "cleanupManager_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "reset_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[]) "reset_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "commonStrings") "END")])
        pure ()
    catch jex3 =&gt;
        if (&lt;- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GDGameTitleCanvas" "commonStrings") "END"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_commandListener : JV := (JR.arg jargs 1)
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 2)
    let _ &lt;- JR.superInit "CombatGameCanvas" this #[l_commandListener, l_allBinaryGameLayerManager, (&lt;- JR.callStatic "NoHighScoresFactory" "getInstance_0" #[]), (&lt;- JR.new "GDGameStaticInitializerFactory" #[]), (JV.bool false)]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getField this "imageCache") "initProgress_0" #[])
    let mut l_resourceStringArray : JV := (&lt;- JR.getField (&lt;- JR.getField this "gdResources") "resourceStringArray")
    JR.setField (&lt;- JR.getField this "gdResources") "currentLayoutRequiredTotal" (JR.asI (&lt;- JR.alen l_resourceStringArray))
    JR.setField this "abeClientInformation" l_abeClientInformation
    JR.setField this "musicManager" (&lt;- JR.callStatic "MusicManagerFactory" "createMusicManager_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GD1GameMusicFactory" "getInstance_0" #[]) "soundList")])
    let _ := (&lt;- JR.callInherited this "GDGameTitleCanvas" "cleanupGame_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "LayerManagerEventHandler" "getInstance_0" #[]) "addListener_1" #[(&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])])
    let mut l_backgroundBasicColor : JV := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[(&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 209), (JV.int 209), (JV.int 209)])])
    let mut l_foregroundBasicColor : JV := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[(&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (&lt;- JR.sub (JV.int 255) (&lt;- JR.getField l_backgroundBasicColor "red")), (&lt;- JR.sub (JV.int 255) (&lt;- JR.getField l_backgroundBasicColor "green")), (&lt;- JR.sub (JV.int 255) (&lt;- JR.getField l_backgroundBasicColor "blue"))])])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager") "setBackgroundBasicColor_1" #[l_backgroundBasicColor])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameTitleCanvas" "gameLayerManager") "setForegroundBasicColor_1" #[l_foregroundBasicColor])
    pure this

initialize JR.registerClass {
    name := "GDGameTitleCanvas",
    javaName := "org.allbinary.game.canvas.GDGameTitleCanvas",
    super := "CombatGameCanvas",
    interfaces := #[],
    isInterface := false,
    fields := #[("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("imageCache", JV.null), ("GD_LAYOUT_COLOR", JV.null), ("WAIT", (JV.int 0)), ("portion", (JV.int 0)), ("gdResources", JV.null), ("gdNodeStatsFactory", JV.null), ("stringBuilder", JV.null), ("specialAnimation", JV.null), ("tileLayerPaintable", JV.null), ("gdGameInputProcessor", JV.null), ("downKeyEventHandler", JV.null), ("upKeyEventHandler", JV.null), ("smallIntegerSingletonFactory", JV.null), ("musicManager", JV.null), ("abeClientInformation", JV.null), ("initGameProcessor", JV.null), ("gamePerformanceInitUpdatePaintable", JV.null), ("gyroOrientationSensor", JV.null), ("accelerometerOrientationSensor", JV.null), ("playerTimeDelayHelper", JV.null), ("primaryPlayerQueue", JV.null), ("secondaryPlayerQueue", JV.null), ("features", JV.null), ("soundGameFeature", JV.null)],
    statics := #[],
    methods := #[
        ("getInGameMenuBehavior_0", #[], false, m_getInGameMenuBehavior_0), 
        ("setProcessGameProcessorInit_0", #[], false, m_setProcessGameProcessorInit_0), 
        ("setPlayingGameState_0", #[], false, m_setPlayingGameState_0), 
        ("open_0", #[], false, m_open_0), 
        ("close_0", #[], false, m_close_0), 
        ("initSpecialPaint_0", #[], false, m_initSpecialPaint_0), 
        ("mediaInit_0", #[], false, m_mediaInit_0), 
        ("updateTouch_0", #[], false, m_updateTouch_0), 
        ("initConfigurable_1", #["AbeClientInformationInterface"], false, m_initConfigurable_1), 
        ("threadInit_0", #[], false, m_threadInit_0), 
        ("buildGame_1", #["boolean"], false, m_buildGame_1), 
        ("setGameState_1", #["GameState"], false, m_setGameState_1), 
        ("draw_1", #["Graphics"], false, m_draw_1), 
        ("processGame_0", #[], false, m_processGame_0), 
        ("processPlayingGame_0", #[], false, m_processPlayingGame_0), 
        ("nextSong_3", #["Sound", "int", "int"], false, m_nextSong_3), 
        ("endGameThread_0", #[], false, m_endGameThread_0), 
        ("addCommands_0", #[], false, m_addCommands_0), 
        ("handleRawKey_3", #["int", "int", "boolean"], false, m_handleRawKey_3), 
        ("addKeyInputListener_1", #["PlayerGameInput"], false, m_addKeyInputListener_1), 
        ("removeKeyInputListener_1", #["PlayerGameInput"], false, m_removeKeyInputListener_1), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("end2_0", #[], false, m_end2_0), 
        ("end_0", #[], false, m_end_0), 
        ("jinit_3", #["AbeClientInformationInterface", "CommandListener", "AllBinaryGameLayerManager"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameTitleCanvas


namespace jclass_GDGameTitleCanvas_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "specialAnimation" (&lt;- JR.callStatic "GD1SpecialAnimation" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "paintXY_3" #[l_graphics, (JV.int 0), (JV.int 0)])
    pure JV.null


def m_paintThreed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.getField this "specialAnimation") "paintThreedXYZ_4" #[l_graphics, (JV.int 0), (JV.int 0), (JV.int 0)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "Paintable" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameTitleCanvas_jAnon1",
    javaName := "org.allbinary.game.canvas.GDGameTitleCanvas$1",
    super := "Paintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("specialAnimation", JV.null)],
    statics := #[],
    methods := #[
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("paintThreed_1", #["Graphics"], false, m_paintThreed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameTitleCanvas_jAnon1


</xsl:text>
</xsl:template>
</xsl:stylesheet>
