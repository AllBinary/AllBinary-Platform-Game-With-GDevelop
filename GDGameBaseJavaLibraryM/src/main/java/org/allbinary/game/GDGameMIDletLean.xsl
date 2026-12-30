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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameMIDlet

def jfields (this : JV) : JM JV := do
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getHelpPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.callStatic "GDGameInputMappingHelpPaintable" "getInstance_0" #[])


def m_createDemoGameCanvasRunnableInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.call this "createGDGamePhase1CanvasRunnableInterface_0" #[])


def m_createGDGamePhase1CanvasRunnableInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.new "GDGamePhase1Canvas" #[(&lt;- JR.getInherited this "GDGameMIDlet" "abeClientInformation"), this, (&lt;- JR.call this "createGameLayerManager_0" #[])])


def m_createGDGamePhase1CanvasRunnableInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    return (&lt;- JR.new "GDGamePhase1Canvas" #[(&lt;- JR.getInherited this "GDGameMIDlet" "abeClientInformation"), this, l_allBinaryGameLayerManager])


def m_setGDGamePhase1CanvasRunnableInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameMIDlet" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameMIDlet" "commonStrings") "START"), this, (JV.str "setGDGamePhase1Canvas")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[]) "start_0" #[])
    let mut l_hashtable : JV := (&lt;- JR.callInherited this "GDGameMIDlet" "getStartStateHashtable_0" #[])
    let _ := (&lt;- JR.callInherited this "GDGameMIDlet" "setStartStateHashtable_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "StdUtil" "getInstance_0" #[]) "NULL_TABLE")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "PrimaryThreadPool" "getInstance_0" #[]) "runTask_1" #[(&lt;- JR.new "GDGamePhase1CanvasRunnable" #[this, l_hashtable])])
    pure JV.null


def m_createGameCanvasRunnable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    return (&lt;- JR.call this "createGDGameTitleCanvasRunnableInterface_1" #[l_allBinaryGameLayerManager])


def m_createGDGameTitleCanvasRunnableInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.new "GDGameTitleCanvas" #[(&lt;- JR.getInherited this "GDGameMIDlet" "abeClientInformation"), this, (&lt;- JR.call this "createGameLayerManager_0" #[])])


def m_createGDGameTitleCanvasRunnableInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    return (&lt;- JR.new "GDGameTitleCanvas" #[(&lt;- JR.getInherited this "GDGameMIDlet" "abeClientInformation"), this, l_allBinaryGameLayerManager])


def m_setGDGameTitleCanvasRunnableInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameMIDlet" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameMIDlet" "commonStrings") "START"), this, (JV.str "setGDGameTitleCanvas")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[]) "start_0" #[])
    let mut l_hashtable : JV := (&lt;- JR.callInherited this "GDGameMIDlet" "getStartStateHashtable_0" #[])
    let _ := (&lt;- JR.callInherited this "GDGameMIDlet" "setStartStateHashtable_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "StdUtil" "getInstance_0" #[]) "NULL_TABLE")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "PrimaryThreadPool" "getInstance_0" #[]) "runTask_1" #[(&lt;- JR.new "GDGameTitleCanvasRunnable" #[this, l_hashtable])])
    pure JV.null


def m_createHighScoresCanvas_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (&lt;- JR.call this "createGameLayerManager_0" #[])
    return (&lt;- JR.new "HighScoresCanvas" #[this, l_layerManager, (&lt;- JR.call l_layerManager "getGameInfo_0" #[]), (&lt;- JR.new "HighScoresPaintable" #[]), (&lt;- JR.callStatic "NoHighScoresFactory" "getInstance_0" #[]), (&lt;- JR.new "HighScoresCanvasNoInputProcessorFactory" #[])])


def m_getHighestLevel_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "******************Demo Level Limited To: 6"), this, (JV.str "getMaxLevel")])
    return (JR.asI (&lt;- JR.call (&lt;- JR.callStatic "LicenseLevelUtil" "getInstance_0" #[]) "getMaxLevel_2" #[(&lt;- JR.getStatic "GDGameLayerManager" "MAX_LEVEL"), (JV.int 6)]))


def m_createGameLayerManager_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameInfo : JV := (&lt;- JR.new "GameInfo" #[(&lt;- JR.getField (&lt;- JR.callStatic "GameTypeFactory" "getInstance_0" #[]) "SINGLE_PLAYER"), (&lt;- JR.getStatic "GameMode" "SERVER"), (&lt;- JR.getField (&lt;- JR.callStatic "PlayerTypesFactory" "getInstance_0" #[]) "PLAYER_TYPE_ONE"), (&lt;- JR.call this "getHighestLevel_0" #[]), (JV.int 1)])
    let mut l_basicColorFactory : JV := (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    let mut l_backgroundBasicColor : JV := (&lt;- JR.getField l_basicColorFactory "BLACK")
    let mut l_foregroundBasicColor : JV := (&lt;- JR.getField l_basicColorFactory "WHITE")
    return (&lt;- JR.new "GDGameLayerManager" #[l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo])


def m_mediaShutdown_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameMIDlet" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameMIDlet" "commonStrings") "START"), this, (JV.str "mediaShutdown - postStopGameCanvasRunnableInterface")])
    let _ := (&lt;- JR.callStatic "AllBinaryMediaManagerShutdown" "shutdown_1" #[(&lt;- JR.callStatic "EarlySoundsFactory" "getInstance_0" #[])])
    let _ := (&lt;- JR.callStatic "AllBinaryMediaManagerShutdown" "shutdown_1" #[(&lt;- JR.callStatic "GDGameSoundsFactory" "getInstance_0" #[])])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameMIDlet" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameMIDlet" "commonStrings") "END"), this, (JV.str "mediaShutdown - postStopGameCanvasRunnableInterface")])
    pure JV.null


def m_setDisplay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newDisplay : JV := (JR.arg jargs 0)
    JR.setField (&lt;- JR.getField this "gameGlobalsFactory") "newDisplaybleTime" (&lt;- JR.callStatic "System" "currentTimeMillis_0" #[])
    let _ := (&lt;- JR.callSuper "SpecialDemoGameMidlet" this "setDisplay_1" #[l_newDisplay])
    pure JV.null


def m_startGameCanvasRunnableInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField (&lt;- JR.getField this "gameGlobalsFactory") "newCanvas" (JV.bool true)
    let _ := (&lt;- JR.callSuper "SpecialDemoGameMidlet" this "startGameCanvasRunnableInterface_0" #[])
    pure JV.null


def m_commandAction_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_command : JV := (JR.arg jargs 0)
    let mut l_displayable2 : JV := (JR.arg jargs 1)
    try
        let mut l_gdGameCommandFactory : JV := (&lt;- JR.callStatic "GDGameCommandFactory" "getInstance_0" #[])
        let mut l_displayable : JV := (&lt;- JR.callInherited this "GDGameMIDlet" "getCurrentDisplayable_0" #[])
        if JR.truth (&lt;- JR.instanceOf l_displayable "RunnableCanvas") then
            let mut l_runnableCanvas : JV := l_displayable
            let _ := (&lt;- JR.call l_runnableCanvas "end2_0" #[])
            pure ()
        if JR.truth (&lt;- JR.call l_command "equals_1" #[(&lt;- JR.getField l_gdGameCommandFactory "PHASE1_GD_LAYOUT")]) then
            if JR.truth (&lt;- JR.call (&lt;- JR.getInherited this "GDGameMIDlet" "gameStartTimeHelper") "isTimeTNT_0" #[]) then
                let _ := (&lt;- JR.call this "setGDGamePhase1CanvasRunnableInterface_0" #[])
                pure ()
            else
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameMIDlet" "logUtil") "putF_3" #[(JV.str "Starting Game Too Often"), this, (&lt;- JR.getField (&lt;- JR.callStatic "MidletStrings" "getInstance_0" #[]) "COMMAND_ACTION")])
                pure ()
            pure ()
        else
            if JR.truth (&lt;- JR.call l_command "equals_1" #[(&lt;- JR.getField l_gdGameCommandFactory "TITLE_GD_LAYOUT")]) then
                if JR.truth (&lt;- JR.call (&lt;- JR.getInherited this "GDGameMIDlet" "gameStartTimeHelper") "isTimeTNT_0" #[]) then
                    let _ := (&lt;- JR.call this "setGDGameTitleCanvasRunnableInterface_0" #[])
                    pure ()
                else
                    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameMIDlet" "logUtil") "putF_3" #[(JV.str "Starting Game Too Often"), this, (&lt;- JR.getField (&lt;- JR.callStatic "MidletStrings" "getInstance_0" #[]) "COMMAND_ACTION")])
                    pure ()
                pure ()
            else
                let _ := (&lt;- JR.callSuper "SpecialDemoGameMidlet" this "commandAction_2" #[l_command, l_displayable2])
                pure ()
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GDGameMIDlet" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GDGameMIDlet" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.callStatic "MidletStrings" "getInstance_0" #[]) "COMMAND_ACTION"), l_e])
            if JR.truth (&lt;- JR.ne l_command (&lt;- JR.getField (&lt;- JR.callStatic "GameCommandsFactory" "getInstance_0" #[]) "EXIT_COMMAND")) then
                let _ := (&lt;- JR.callInherited this "GDGameMIDlet" "exitProgress_1" #[(JV.bool false)])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clientInformationFactory : JV := (JR.arg jargs 0)
    let _ &lt;- JR.superInit "SpecialDemoGameMidlet" this #[l_clientInformationFactory, (&lt;- JR.getField (&lt;- JR.callStatic "LicenseLoadingTypeFactory" "getIntance_0" #[]) "OTHER"), (&lt;- JR.new "LicensedDemoSetupFactory" #[]), (&lt;- JR.new "LicenseCheckRunnableFactory" #[])]
    let _ &lt;- jfields this
    let mut l_SIZE : JV := (JR.asI (JV.int 26))
    let mut l_groupNames : JV := (&lt;- JR.newArray "L" 1 #[l_SIZE])
    let mut l_GROUP_ : JV := (JV.str "Group ")
    let mut l_stringBuilder : JV := (&lt;- JR.new "StringMaker" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_SIZE)) then break
            let _ := (&lt;- JR.call l_stringBuilder "delete_2" #[(JV.int 0), (&lt;- JR.call l_stringBuilder "length_0" #[])])
            JR.aset l_groupNames l_index (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_stringBuilder "append_1" #[l_GROUP_]) "appendint_1" #[l_index]) "toString_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GroupFactory" "getInstance_0" #[]) "init_2" #[(JR.toS l_SIZE), l_groupNames])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[]) "init_1" #[l_SIZE])
    let mut l_openGLESImageExclusionUtil : JV := (&lt;- JR.callStatic "OpenGLESImageExclusionUtil" "getInstance_0" #[])
    pure this

initialize JR.registerClass {
    name := "GDGameMIDlet",
    javaName := "org.allbinary.game.GDGameMIDlet",
    super := "SpecialDemoGameMidlet",
    interfaces := #[],
    isInterface := false,
    fields := #[("gameTickTimeDelayHelper", JV.null), ("gameGlobalsFactory", JV.null)],
    statics := #[],
    methods := #[
        ("getHelpPaintable_0", #[], false, m_getHelpPaintable_0), 
        ("createDemoGameCanvasRunnableInterface_0", #[], false, m_createDemoGameCanvasRunnableInterface_0), 
        ("createGDGamePhase1CanvasRunnableInterface_0", #[], false, m_createGDGamePhase1CanvasRunnableInterface_0), 
        ("createGDGamePhase1CanvasRunnableInterface_1", #["AllBinaryGameLayerManager"], false, m_createGDGamePhase1CanvasRunnableInterface_1), 
        ("setGDGamePhase1CanvasRunnableInterface_0", #[], false, m_setGDGamePhase1CanvasRunnableInterface_0), 
        ("createGameCanvasRunnable_1", #["AllBinaryGameLayerManager"], false, m_createGameCanvasRunnable_1), 
        ("createGDGameTitleCanvasRunnableInterface_0", #[], false, m_createGDGameTitleCanvasRunnableInterface_0), 
        ("createGDGameTitleCanvasRunnableInterface_1", #["AllBinaryGameLayerManager"], false, m_createGDGameTitleCanvasRunnableInterface_1), 
        ("setGDGameTitleCanvasRunnableInterface_0", #[], false, m_setGDGameTitleCanvasRunnableInterface_0), 
        ("createHighScoresCanvas_0", #[], false, m_createHighScoresCanvas_0), 
        ("getHighestLevel_0", #[], false, m_getHighestLevel_0), 
        ("createGameLayerManager_0", #[], false, m_createGameLayerManager_0), 
        ("mediaShutdown_0", #[], false, m_mediaShutdown_0), 
        ("setDisplay_1", #["Displayable"], false, m_setDisplay_1), 
        ("startGameCanvasRunnableInterface_0", #[], false, m_startGameCanvasRunnableInterface_0), 
        ("commandAction_2", #["Command", "Displayable"], false, m_commandAction_2), 
        ("jinit_1", #["ClientInformationFactory"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameMIDlet


</xsl:text>
</xsl:template>
</xsl:stylesheet>
