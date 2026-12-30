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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.midlet
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGamePhase1CanvasRunnable

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "START_RUNNABLE"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "RUN")])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "commandAction_2" #[(&lt;- JR.getField (&lt;- JR.callStatic "MyCommandsFactory" "getInstance_0" #[]) "SET_DISPLAYABLE"), (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "stopGameCanvasRunnableInterface_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "setGameCanvasRunnableInterface_1" #[(&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "createGDGamePhase1CanvasRunnableInterface_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "getGameCanvasRunnableInterface_0" #[]) "setLoadStateHashtable_1" #[(&lt;- JR.getField this "hashtable")])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "startGameCanvasRunnableInterface_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "DemoGameMidletEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(&lt;- JR.getField this "startGameMidletEvent")])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "END_RUNNABLE"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "RUN")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_demoGameMidlet : JV := (JR.arg jargs 0)
    let mut l_hashtable : JV := (JR.arg jargs 1)
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    JR.setField this "demoGameMidlet" l_demoGameMidlet
    JR.setField this "hashtable" l_hashtable
    JR.setField this "startGameMidletEvent" (&lt;- JR.new "DemoGameMidletEvent" #[this, (&lt;- JR.getField (&lt;- JR.callStatic "DemoGameMidletStateFactory" "getInstance_0" #[]) "START_GAME")])
    pure this

initialize JR.registerClass {
    name := "GDGamePhase1CanvasRunnable",
    javaName := "org.allbinary.game.midlet.GDGamePhase1CanvasRunnable",
    super := "Object",
    interfaces := #["Runnable"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("demoGameMidlet", JV.null), ("hashtable", JV.null), ("startGameMidletEvent", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_2", #["DemoGameMidlet", "ABHashtable"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGamePhase1CanvasRunnable


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.midlet
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameTitleCanvasRunnable

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "START_RUNNABLE"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "RUN")])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "commandAction_2" #[(&lt;- JR.getField (&lt;- JR.callStatic "MyCommandsFactory" "getInstance_0" #[]) "SET_DISPLAYABLE"), (&lt;- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "stopGameCanvasRunnableInterface_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "setGameCanvasRunnableInterface_1" #[(&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "createGDGameTitleCanvasRunnableInterface_0" #[])])
        let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "getGameCanvasRunnableInterface_0" #[]) "setLoadStateHashtable_1" #[(&lt;- JR.getField this "hashtable")])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "demoGameMidlet") "startGameCanvasRunnableInterface_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "DemoGameMidletEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(&lt;- JR.getField this "startGameMidletEvent")])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "END_RUNNABLE"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "RUN")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_demoGameMidlet : JV := (JR.arg jargs 0)
    let mut l_hashtable : JV := (JR.arg jargs 1)
    let _ &lt;- JR.superInit "Object" this #[]
    let _ &lt;- jfields this
    JR.setField this "demoGameMidlet" l_demoGameMidlet
    JR.setField this "hashtable" l_hashtable
    JR.setField this "startGameMidletEvent" (&lt;- JR.new "DemoGameMidletEvent" #[this, (&lt;- JR.getField (&lt;- JR.callStatic "DemoGameMidletStateFactory" "getInstance_0" #[]) "START_GAME")])
    pure this

initialize JR.registerClass {
    name := "GDGameTitleCanvasRunnable",
    javaName := "org.allbinary.game.midlet.GDGameTitleCanvasRunnable",
    super := "Object",
    interfaces := #["Runnable"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("demoGameMidlet", JV.null), ("hashtable", JV.null), ("startGameMidletEvent", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_2", #["DemoGameMidlet", "ABHashtable"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameTitleCanvasRunnable


</xsl:text>
</xsl:template>
</xsl:stylesheet>
