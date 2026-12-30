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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationConditionGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "EMPTY_STRING" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "touchScreenFactory" (&lt;- JR.callStatic "TouchScreenFactory" "getInstance_0" #[])
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (&lt;- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "groupLayerManagerListener" (&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdNodes" (&lt;- JR.call (&lt;- JR.callStatic "GDNodeUtil" "getInstance_0" #[]) "getOrCreateInstance_1" #[(JV.int 0)])
    JR.setField this "objectStrings" (&lt;- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "gdBehaviorUtil" (&lt;- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationConditionGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationConditionGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationConditionGDNodes" "instance" (&lt;- JR.new "GD0SpecialAnimationConditionGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationConditionGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon1" this #[] #[(JV.int </xsl:text><xsl:value-of select="$node17119"/><xsl:text>)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>") l_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
        let mut l_NODE_17961 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon2" this #[] #[(JV.int 17961)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17961")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17961")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17961") l_NODE_17961
        let mut l_NODE_17981 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon3" this #[] #[(JV.int 17981)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17981")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "17981")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_17981") l_NODE_17981
        let mut l_NODE_18246 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon4" this #[] #[(JV.int 18246)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18246")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18246")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18246") l_NODE_18246
        let mut l_NODE_18306 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon5" this #[] #[(JV.int 18306)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18306")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18306")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18306") l_NODE_18306
        let mut l_NODE_18380 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon6" this #[] #[(JV.int 18380)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18380")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18380")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18380") l_NODE_18380
        let mut l_NODE_18461 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon7" this #[] #[(JV.int 18461)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18461")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18461")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18461") l_NODE_18461
        let mut l_NODE_18463 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon8" this #[] #[(JV.int 18463)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18463")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18463")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18463") l_NODE_18463
        let mut l_NODE_18481 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon9" this #[] #[(JV.int 18481)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18481")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18481")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18481") l_NODE_18481
        let mut l_NODE_18615 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon10" this #[] #[(JV.int 18615)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18615")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18615")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18615") l_NODE_18615
        let mut l_NODE_18617 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon11" this #[] #[(JV.int 18617)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18617")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18617")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18617") l_NODE_18617
        let mut l_NODE_18635 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon12" this #[] #[(JV.int 18635)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18635")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18635")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18635") l_NODE_18635
        let mut l_NODE_18775 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon13" this #[] #[(JV.int 18775)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18775")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18775")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18775") l_NODE_18775
        let mut l_NODE_18777 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon14" this #[] #[(JV.int 18777)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18777")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18777")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18777") l_NODE_18777
        let mut l_NODE_18795 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon15" this #[] #[(JV.int 18795)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18795")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18795")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18795") l_NODE_18795
        let mut l_NODE_18975 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon16" this #[] #[(JV.int 18975)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18975")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "18975")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18975") l_NODE_18975
        let mut l_NODE_19034 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon17" this #[] #[(JV.int 19034)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19034")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19034")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19034") l_NODE_19034
        let mut l_NODE_19077 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon18" this #[] #[(JV.int 19077)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19077")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19077")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19077") l_NODE_19077
        let mut l_NODE_19171 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon19" this #[] #[(JV.int 19171)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19171")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19171")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19171") l_NODE_19171
        let mut l_NODE_19241 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon20" this #[] #[(JV.int 19241)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19241")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19241")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19241") l_NODE_19241
        let mut l_NODE_19301 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon21" this #[] #[(JV.int 19301)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19301")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19301")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19301") l_NODE_19301
        let mut l_NODE_19361 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon22" this #[] #[(JV.int 19361)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19361")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19361")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19361") l_NODE_19361
        let mut l_NODE_19421 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon23" this #[] #[(JV.int 19421)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19421")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19421")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19421") l_NODE_19421
        let mut l_NODE_19481 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon24" this #[] #[(JV.int 19481)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19481")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19481")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19481") l_NODE_19481
        let mut l_NODE_19564 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon25" this #[] #[(JV.int 19564)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19564")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19564")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19564") l_NODE_19564
        let mut l_NODE_19657 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon26" this #[] #[(JV.int 19657)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19657")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19657")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19657") l_NODE_19657
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdNodes") "runnableList") "add_1" #[(&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19657"))])
        let mut l_NODE_19681 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon28" this #[] #[(JV.int 19681)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19681")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19681")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19681") l_NODE_19681
        let mut l_NODE_19724 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon29" this #[] #[(JV.int 19724)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19724")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19724")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19724") l_NODE_19724
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdNodes") "runnableList") "add_1" #[(&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19724"))])
        let mut l_NODE_19748 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon31" this #[] #[(JV.int 19748)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19748")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19748")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19748") l_NODE_19748
        let mut l_NODE_19791 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon32" this #[] #[(JV.int 19791)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19791")) JV.null) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19791")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19791") l_NODE_19791
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdNodes") "runnableList") "add_1" #[(&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19791"))])
        let mut l_NODE_19815 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon34" this #[] #[(JV.int 19815)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19815")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19815")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19815") l_NODE_19815
        let mut l_NODE_19911 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon35" this #[] #[(JV.int 19911)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19911")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19911")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19911") l_NODE_19911
        let mut l_NODE_19930 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon38" this #[] #[(JV.int 19930)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19930")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19930")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19930") l_NODE_19930
        let mut l_NODE_19973 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon39" this #[] #[(JV.int 19973)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19973")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19973")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19973") l_NODE_19973
        let mut l_NODE_19992 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon42" this #[] #[(JV.int 19992)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19992")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "19992")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19992") l_NODE_19992
        let mut l_NODE_20035 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon43" this #[] #[(JV.int 20035)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20035")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20035")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20035") l_NODE_20035
        let mut l_NODE_20054 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon46" this #[] #[(JV.int 20054)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20054")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20054")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20054") l_NODE_20054
        let mut l_NODE_20149 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon47" this #[] #[(JV.int 20149)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20149")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20149")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20149") l_NODE_20149
        let mut l_NODE_20263 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon48" this #[] #[(JV.int 20263)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20263")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20263")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20263") l_NODE_20263
        let mut l_NODE_20359 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon49" this #[] #[(JV.int 20359)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20359")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20359")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20359") l_NODE_20359
        let mut l_NODE_20460 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon50" this #[] #[(JV.int 20460)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20460")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20460")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20460") l_NODE_20460
        let mut l_NODE_20548 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon51" this #[] #[(JV.int 20548)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20548")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20548")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20548") l_NODE_20548
        let mut l_NODE_20608 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon52" this #[] #[(JV.int 20608)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20608")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20608")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20608") l_NODE_20608
        let mut l_NODE_20727 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon53" this #[] #[(JV.int 20727)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20727")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20727")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20727") l_NODE_20727
        let mut l_NODE_20749 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon54" this #[] #[(JV.int 20749)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20749")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20749")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20749") l_NODE_20749
        let mut l_NODE_20833 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon55" this #[] #[(JV.int 20833)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20833")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20833")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20833") l_NODE_20833
        let mut l_NODE_20882 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon56" this #[] #[(JV.int 20882)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20882")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "20882")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20882") l_NODE_20882
        let mut l_NODE_21019 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon57" this #[] #[(JV.int 21019)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21019")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21019")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21019") l_NODE_21019
        let mut l_NODE_21177 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon58" this #[] #[(JV.int 21177)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21177")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21177")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21177") l_NODE_21177
        let mut l_NODE_21179 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon59" this #[] #[(JV.int 21179)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21179")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21179")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21179") l_NODE_21179
        let mut l_NODE_21198 : JV := (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon60" this #[] #[(JV.int 21198)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21198")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "21198")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21198") l_NODE_21198
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("nullUtil", JV.null), ("arrayUtil", JV.null), ("stringUtil", JV.null), ("EMPTY_STRING", JV.null), ("touchScreenFactory", JV.null), ("touchMotionGestureFactory", JV.null), ("rectangleCollisionUtil", JV.null), ("smallIntegerSingletonFactory", JV.null), ("groupLayerManagerListener", JV.null), ("gameGlobalsFactory", JV.null), ("gdNodes", JV.null), ("objectStrings", JV.null), ("gdNodeStatsFactory", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("gdBehaviorUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null), ("resources", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>" (JV.str "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.getField (&lt;- JR.getField this "gameGlobalsFactory") "newCanvas") then
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon1" "logUtil") "putF_3" #[(&lt;- JR.getField this "CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon1" "commonStrings") "PROCESS")])
        return (JV.bool true)
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex1 =&gt;
        if (&lt;- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon1" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon1" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon1" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex1
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon1",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$1",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameGlobalsFactory", JV.null), ("CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon1


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon2

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_17961" (JV.str "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "invader1Count") (JV.int 9)) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "invader1Count") (JV.int 9)) then
            return (JV.bool true)
        pure ()
    catch jex2 =&gt;
        if (&lt;- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon2" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon2" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_17961")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon2" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex2
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon2",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$2",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_17961", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon2


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon3

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_17981" (JV.str "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "invader1Count") (JV.int 9)) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "invader1Count") (JV.int 9)) then
            return (JV.bool true)
        pure ()
    catch jex3 =&gt;
        if (&lt;- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon3" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon3" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_17981")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon3" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex3
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon3",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$3",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_17981", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon3


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon4

def jfields (this : JV) : JM JV := do
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18246" (JV.str "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "controlsTimeoutTime") (JV.long (-1))) then
        l_result := (JV.bool true)
        pure ()
    else
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processIndexStats_1" #[l_index])
    return (&lt;- JR.call this "process_0" #[])


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex4 =&gt;
        if (&lt;- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon4" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon4" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18246")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon4" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex4
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon4",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$4",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18246", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon4


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon5

def jfields (this : JV) : JM JV := do
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18306" (JV.str "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,")
    pure JV.null
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>
def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "controlsTimeoutTime") (&lt;- JR.sub (&lt;- JR.getField (&lt;- JR.getField this "gameTickTimeDelayHelper") "startTime") (JV.int 3000))) then
        l_result := (JV.bool true)
        pure ()
    else
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processIndexStats_1" #[l_index])
    return (&lt;- JR.call this "process_0" #[])


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex5 =&gt;
        if (&lt;- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon5" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon5" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18306")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon5" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex5
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon5",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$5",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18306", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon5


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon6

def jfields (this : JV) : JM JV := do
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_18375" (JV.str "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=")
    JR.setField this "CONDITION_AS_STRING_18380" (JV.str "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    JR.setField (&lt;- JR.getField (&lt;- JR.getField this "globals") "InvaderTimerTimeDelayHelper") "delay" (JR.toI ((&lt;- JR.div (&lt;- JR.mul (JV.int 1000) (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "delayNominator")])) (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "GlobalVariable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "defaultDenominator")]))))
    if JR.truth (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "InvaderTimerTimeDelayHelper") "isTime_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameTickTimeDelayHelper") "startTime")]) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex6 =&gt;
        if (&lt;- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon6" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon6" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18380")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon6" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex6
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon6",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$6",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("resources", JV.null), ("EVENT_AS_STRING_18375", JV.null), ("CONDITION_AS_STRING_18380", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon6


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon7

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18461" (JV.str "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool true)
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18463")) "process_0" #[])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18481")) "process_0" #[])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processSub_0" #[])
        pure ()
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let mut l_result : JV := (JV.bool true)
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18463")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        l_result := (JV.bool false)
        pure ()
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18481")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processMotionSub_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return l_result


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_result : JV := (JV.bool true)
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18463")) "processGD_1" #[l_gameLayerArray])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18481")) "processGD_1" #[l_gameLayerArray])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processArraySub_1" #[l_gameLayerArray])
        pure ()
    return l_result


def m_processSub_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18506")) "processCreate_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18528")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18506")) "processEnd_0" #[])
    pure JV.null


def m_processMotionSub_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18506")) "processCreate_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18528")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18506")) "processEnd_0" #[])
    pure JV.null


def m_processArraySub_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18506")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18528")) "processGD_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18506")) "processEnd_0" #[])
    pure JV.null


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon7",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$7",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18461", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processSub_0", #[], false, m_processSub_0), 
        ("processMotionSub_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotionSub_2), 
        ("processArraySub_1", #["GDGameLayerArr"], false, m_processArraySub_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon7


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon8

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18463" (JV.str "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "bombCount") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BOMB_MAX")])) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_Invader1GDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 4))
        let mut l_Invader1 : JV := (&lt;- JR.getField l_Invader1GDGameLayer "gdObject")
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "bombCount") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BOMB_MAX")])) then
            return (JV.bool true)
        pure ()
    catch jex7 =&gt;
        if (&lt;- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon8" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon8" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18463")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon8" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex7
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon8",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$8",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18463", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon8


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon9

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    JR.setField this "CONDITION_AS_STRING_18481" (JV.str "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "randomValue") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "bombFrequency")])) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_Invader1GDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 4))
        let mut l_Invader1 : JV := (&lt;- JR.getField l_Invader1GDGameLayer "gdObject")
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "randomValue") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "bombFrequency")])) then
            return (JV.bool true)
        pure ()
    catch jex8 =&gt;
        if (&lt;- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon9" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon9" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18481")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon9" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex8
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon9",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$9",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18481", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon9


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon10

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18615" (JV.str "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool true)
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18617")) "process_0" #[])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18635")) "process_0" #[])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processSub_0" #[])
        pure ()
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let mut l_result : JV := (JV.bool true)
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18617")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18635")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processMotionSub_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return l_result


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_result : JV := (JV.bool true)
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18617")) "processGD_1" #[l_gameLayerArray])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18635")) "processGD_1" #[l_gameLayerArray])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processArraySub_1" #[l_gameLayerArray])
        pure ()
    return l_result


def m_processSub_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18660")) "processCreate_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18682")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18660")) "processEnd_0" #[])
    pure JV.null


def m_processMotionSub_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18660")) "processCreate_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18682")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18660")) "processEnd_0" #[])
    pure JV.null


def m_processArraySub_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18660")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18682")) "processGD_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18660")) "processEnd_0" #[])
    pure JV.null


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon10",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$10",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18615", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processSub_0", #[], false, m_processSub_0), 
        ("processMotionSub_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotionSub_2), 
        ("processArraySub_1", #["GDGameLayerArr"], false, m_processArraySub_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon10


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon11

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18617" (JV.str "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "bombCount") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BOMB_MAX")])) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_Invader2GDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 5))
        let mut l_Invader2 : JV := (&lt;- JR.getField l_Invader2GDGameLayer "gdObject")
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "bombCount") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BOMB_MAX")])) then
            return (JV.bool true)
        pure ()
    catch jex9 =&gt;
        if (&lt;- JR.isInstanceOfAny jex9 #["Exception"]) then
            let mut l_e : JV := jex9
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon11" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon11" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18617")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon11" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex9
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon11",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$11",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18617", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon11


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon12

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18635" (JV.str "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "randomValue") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "bombFrequency")])) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_Invader2GDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 5))
        let mut l_Invader2 : JV := (&lt;- JR.getField l_Invader2GDGameLayer "gdObject")
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "randomValue") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "bombFrequency")])) then
            return (JV.bool true)
        pure ()
    catch jex10 =&gt;
        if (&lt;- JR.isInstanceOfAny jex10 #["Exception"]) then
            let mut l_e : JV := jex10
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon12" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon12" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18635")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon12" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex10
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon12",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$12",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18635", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon12


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon13

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    JR.setField this "CONDITION_AS_STRING_18775" (JV.str "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool true)
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18777")) "process_0" #[])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18795")) "process_0" #[])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processSub_0" #[])
        pure ()
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let mut l_result : JV := (JV.bool true)
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18777")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18795")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processMotionSub_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        pure ()
    return l_result


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    let mut l_result : JV := (JV.bool true)
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18777")) "processGD_1" #[l_gameLayerArray])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth (JR.not (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18795")) "processGD_1" #[l_gameLayerArray])) then
        l_result := (JV.bool false)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processArraySub_1" #[l_gameLayerArray])
        pure ()
    return l_result


def m_processSub_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")) "processCreate_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18842")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18860")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")) "processEnd_0" #[])
    pure JV.null


def m_processMotionSub_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")) "processCreate_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18842")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18860")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")) "processEnd_0" #[])
    pure JV.null


def m_processArraySub_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")) "processGD_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray")])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18842")) "processGD_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18860")) "processGD_1" #[l_gameLayerArray])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")) "processEnd_0" #[])
    pure JV.null


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon13",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$13",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18775", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processSub_0", #[], false, m_processSub_0), 
        ("processMotionSub_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotionSub_2), 
        ("processArraySub_1", #["GDGameLayerArr"], false, m_processArraySub_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon13


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon14

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18777" (JV.str "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "bombCount") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BOMB_MAX")])) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_Invader3GDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 6))
        let mut l_Invader3 : JV := (&lt;- JR.getField l_Invader3GDGameLayer "gdObject")
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "bombCount") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BOMB_MAX")])) then
            return (JV.bool true)
        pure ()
    catch jex11 =&gt;
        if (&lt;- JR.isInstanceOfAny jex11 #["Exception"]) then
            let mut l_e : JV := jex11
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon14" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon14" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18777")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon14" "commonStrings") "PROCESS"), l_e])
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            pure ()
        else
            throw jex11
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon14",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$14",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18777", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon14


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon15

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18795" (JV.str "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "randomValue") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "bombFrequency")])) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_Invader3GDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 6))
        let mut l_Invader3 : JV := (&lt;- JR.getField l_Invader3GDGameLayer "gdObject")
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "randomValue") (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "Variable_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "bombFrequency")])) then
            return (JV.bool true)
        pure ()
    catch jex12 =&gt;
        if (&lt;- JR.isInstanceOfAny jex12 #["Exception"]) then
            let mut l_e : JV := jex12
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon15" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon15" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18795")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon15" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex12
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon15",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$15",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18795", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon15


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon16

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_18975" (JV.str "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_EnemyGDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 0))
        let mut l_Enemy : JV := (&lt;- JR.getField l_EnemyGDGameLayer "gdObject")
        if JR.truth (&lt;- JR.lt (&lt;- JR.call l_EnemyGDGameLayer "getXP_0" #[]) (JV.int 60)) then
            return (JV.bool true)
        pure ()
    catch jex13 =&gt;
        if (&lt;- JR.isInstanceOfAny jex13 #["Exception"]) then
            let mut l_e : JV := jex13
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon16" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon16" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_18975")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon16" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex13
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon16",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$16",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_18975", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon16


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon17

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19034" (JV.str "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.gt (JR.toD (&lt;- JR.getField (&lt;- JR.getField this "globals") "delayNominator")) (JV.double 0.1)) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_EnemyGDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 0))
        let mut l_Enemy : JV := (&lt;- JR.getField l_EnemyGDGameLayer "gdObject")
        if JR.truth (&lt;- JR.gt (JR.toD (&lt;- JR.getField (&lt;- JR.getField this "globals") "delayNominator")) (JV.double 0.1)) then
            return (JV.bool true)
        pure ()
    catch jex14 =&gt;
        if (&lt;- JR.isInstanceOfAny jex14 #["Exception"]) then
            let mut l_e : JV := jex14
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon17" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon17" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19034")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon17" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex14
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon17",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$17",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19034", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon17


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon18

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19077" (JV.str "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_EnemyGDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 0))
        let mut l_Enemy : JV := (&lt;- JR.getField l_EnemyGDGameLayer "gdObject")
        if JR.truth (&lt;- JR.gt (&lt;- JR.call l_EnemyGDGameLayer "getXP_0" #[]) (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "SceneWindowWidth_0" #[])) then
            return (JV.bool true)
        pure ()
    catch jex15 =&gt;
        if (&lt;- JR.isInstanceOfAny jex15 #["Exception"]) then
            let mut l_e : JV := jex15
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon18" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon18" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19077")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon18" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex15
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon18",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$18",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19077", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon18


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon19

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19171" (JV.str "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_EnemySize2 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
    if true then
        let mut l_EnemyIndex2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_EnemyIndex2 l_EnemySize2)) then break
            let mut l_gdGameLayerList2 : JV := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_EnemyIndex2]))
            let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
            let mut l_index2 : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_index2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))) then break
                let mut l_initialSize2 : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))
                let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index2])
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
                    let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
                    let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
                    if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                        if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon19" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_19171") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon19" "commonStrings") "PROCESS")])
                            return l_result
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 44) l_gameLayer
                        l_result := (JV.bool true)
                        pure ()
                    if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                        l_index := (JR.dec l_index)
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                if JR.truth (&lt;- JR.gt l_initialSize2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[])) then
                    l_index2 := (JR.dec l_index2)
                    pure ()
                l_index2 := (JR.inc l_index2)
                pure ()
            l_EnemyIndex2 := (JR.inc l_EnemyIndex2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_EnemySize2 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
    if true then
        let mut l_EnemyIndex2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_EnemyIndex2 l_EnemySize2)) then break
            let mut l_gdGameLayerList2 : JV := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_EnemyIndex2]))
            let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
            let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index3])
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
                let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
                let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
                if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                    if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon19" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_19171") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon19" "commonStrings") "PROCESS")])
                        return l_result
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 44) l_gameLayer
                    l_result := (JV.bool true)
                    pure ()
                if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                    l_index := (JR.dec l_index)
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            l_EnemyIndex2 := (JR.inc l_EnemyIndex2)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let mut l_result : JV := (JV.bool false)
    try
        let mut l_BaseGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BaseGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BaseGDGameLayer25 : JV := (&lt;- JR.call l_BaseGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Base25 : JV := (&lt;- JR.getField l_BaseGDGameLayer25 "gdObject")
        let mut l_sizeG : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
        if true then
            let mut l_indexG : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_indexG l_sizeG)) then break
                let mut l_EnemyGDGameLayerList : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_indexG])
                if JR.truth (&lt;- JR.eq (&lt;- JR.call l_EnemyGDGameLayerList "size_0" #[]) (JV.int 0)) then
                    return (JV.bool false)
                let mut l_EnemyGDGameLayer : JV := (&lt;- JR.call l_EnemyGDGameLayerList "get_1" #[(JV.int 0)])
                let mut l_Enemy : JV := (&lt;- JR.getField l_EnemyGDGameLayer "gdObject")
                if JR.truth (&lt;- JR.call (&lt;- JR.call l_BaseGDGameLayer25 "getCollidableInferface_0" #[]) "isCollision_2" #[l_BaseGDGameLayer25, l_EnemyGDGameLayer]) then
                    if JR.truth (&lt;- JR.call l_BaseGDGameLayer25 "isDestroyed_0" #[]) then
                        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon19" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_19171") (JV.str " GD Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon19" "commonStrings") "PROCESS")])
                        return l_result
                    JR.aset l_gameLayerArray (JV.int 0) l_EnemyGDGameLayer
                    JR.aset l_gameLayerArray (JV.int 44) l_BaseGDGameLayer25
                    l_result := (JV.bool true)
                    pure ()
                l_indexG := (JR.inc l_indexG)
                pure ()
            pure ()
        pure ()
    catch jex16 =&gt;
        if (&lt;- JR.isInstanceOfAny jex16 #["Exception"]) then
            let mut l_e : JV := jex16
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon19" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon19" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19171")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon19" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex16
    return l_result


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon19",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$19",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19171", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon19


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon20

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19241" (JV.str "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 3)) then
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 3)) then
            return (JV.bool true)
        pure ()
    catch jex17 =&gt;
        if (&lt;- JR.isInstanceOfAny jex17 #["Exception"]) then
            let mut l_e : JV := jex17
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon20" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon20" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19241")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon20" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex17
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon20",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$20",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19241", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon20


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon21

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19301" (JV.str "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 7)) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 7)) then
            return (JV.bool true)
        pure ()
    catch jex18 =&gt;
        if (&lt;- JR.isInstanceOfAny jex18 #["Exception"]) then
            let mut l_e : JV := jex18
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon21" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon21" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19301")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon21" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex18
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon21",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$21",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19301", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon21


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon22

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19361" (JV.str "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 12)) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 12)) then
            return (JV.bool true)
        pure ()
    catch jex19 =&gt;
        if (&lt;- JR.isInstanceOfAny jex19 #["Exception"]) then
            let mut l_e : JV := jex19
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon22" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon22" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19361")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon22" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex19
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon22",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$22",
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19361", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon22


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon23

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19421" (JV.str "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 18)) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 18)) then
            return (JV.bool true)
        pure ()
    catch jex20 =&gt;
        if (&lt;- JR.isInstanceOfAny jex20 #["Exception"]) then
            let mut l_e : JV := jex20
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon23" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon23" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19421")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon23" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex20
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon23",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$23",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19421", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon23


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon24

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19481" (JV.str "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 23)) then
        let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
        return (JV.bool true)
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (&lt;- JR.lt (&lt;- JR.getField (&lt;- JR.getField this "globals") "enemyCount") (JV.int 23)) then
            return (JV.bool true)
        pure ()
    catch jex21 =&gt;
        if (&lt;- JR.isInstanceOfAny jex21 #["Exception"]) then
            let mut l_e : JV := jex21
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon24" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon24" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19481")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon24" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex21
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon24",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$24",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19481", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon24


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon25

def jfields (this : JV) : JM JV := do
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19564" (JV.str "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,")
    JR.setField this "released" (JV.bool true)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19578")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19592")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19606")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19620")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19634")) "process_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19652")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19719")) "process_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19786")) "process_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.eq (&lt;- JR.call l_motionGestureEvent "getMotionGesture_0" #[]) (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
        JR.setField this "released" (JV.bool true)
        return (JV.bool false)
    if JR.truth (&lt;- JR.eq (&lt;- JR.call l_motionGestureEvent "getMotionGesture_0" #[]) (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
        JR.setField this "released" (JV.bool false)
        pure ()
    if JR.truth (&lt;- JR.getField this "released") then
        return (JV.bool false)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19578")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19592")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19606")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19620")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19634")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19652")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19719")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19786")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callInherited this "GD0SpecialAnimationConditionGDNodes_jAnon25" "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19578")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19592")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19606")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19620")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19634")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19652")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19719")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19786")) "processReleased_0" #[])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex22 =&gt;
        if (&lt;- JR.isInstanceOfAny jex22 #["Exception"]) then
            let mut l_e : JV := jex22
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon25" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon25" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19564")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon25" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex22
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon25",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$25",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("touchMotionGestureFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19564", JV.null), ("released", (JV.bool false))],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon25


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon26

def jfields (this : JV) : JM JV := do
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (&lt;- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19657" (JV.str "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,")
    JR.setField this "runnable" (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon27" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    JR.setInherited this "GD0SpecialAnimationConditionGDNodes_jAnon26" "currentRunnable" (&lt;- JR.getField this "runnable")
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "size_0" #[]))
    let mut l_gameLayer : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "get_1" #[l_index])
            let mut l_point : JV := (&lt;- JR.call l_motionGestureEvent "getCurrentPoint_0" #[])
            if JR.truth (&lt;- JR.call (&lt;- JR.getField this "rectangleCollisionUtil") "isInside_6" #[(&lt;- JR.call l_gameLayer "getXP_0" #[]), (&lt;- JR.sub (&lt;- JR.call l_gameLayer "getYP_0" #[]) (JV.int 2)), (&lt;- JR.call l_gameLayer "getX2_0" #[]), (&lt;- JR.add (&lt;- JR.call l_gameLayer "getY2_0" #[]) (JV.int 2)), (&lt;- JR.call l_point "getX_0" #[]), (&lt;- JR.call l_point "getY_0" #[])]) then
                if JR.truth (&lt;- JR.eq l_lastMotionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
                    return (&lt;- JR.call this "process_0" #[])
                else
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                    if JR.truth (&lt;- JR.eq l_lastMotionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                        let _ := (&lt;- JR.call this "processReleased_0" #[])
                        pure ()
                pure ()
            else
                let _ := (&lt;- JR.call this "processReleased_0" #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon26" "currentRunnable") (&lt;- JR.callStatic "NullRunnable" "getInstance_0" #[])) then
        JR.setInherited this "GD0SpecialAnimationConditionGDNodes_jAnon26" "currentRunnable" (&lt;- JR.callStatic "NullRunnable" "getInstance_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19676")) "processReleased_0" #[])
        pure ()
    else
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex24 =&gt;
        if (&lt;- JR.isInstanceOfAny jex24 #["Exception"]) then
            let mut l_e : JV := jex24
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon26" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon26" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19657")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon26" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex24
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon26",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$26",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("touchMotionGestureFactory", JV.null), ("rectangleCollisionUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19657", JV.null), ("runnable", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon26


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon27

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "push_2" #[(JV.int 0), (JV.int 19657)])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19676")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "push_2" #[(JV.int 1), (JV.int 19657)])
        pure ()
    catch jex23 =&gt;
        if (&lt;- JR.isInstanceOfAny jex23 #["Exception"]) then
            let mut l_e : JV := jex23
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION_LABEL") (JV.str "Runnable")), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex23
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "ABRunnable" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon27",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$27",
    super := "ABRunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("logUtil", JV.null), ("commonStrings", JV.null), ("gdNodeStatsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon27


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon28

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19681" (JV.str "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "size_0" #[]))
    let mut l_ShipGDGameLayer : JV := JV.null
    let mut l_Ship : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_ShipGDGameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "get_1" #[l_index])
            l_Ship := (&lt;- JR.getField l_ShipGDGameLayer "gdObject")
            if JR.truth (&lt;- JR.gt (&lt;- JR.call l_ShipGDGameLayer "getXP_0" #[]) (JV.int 50)) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (JV.bool true) then
            throw (&lt;- JR.new "RuntimeException" #[])
        pure ()
    catch jex25 =&gt;
        if (&lt;- JR.isInstanceOfAny jex25 #["Exception"]) then
            let mut l_e : JV := jex25
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon28" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon28" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19681")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon28" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex25
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon28",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$28",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19681", JV.null)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon28


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon29

def jfields (this : JV) : JM JV := do
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (&lt;- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19724" (JV.str "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,")
    JR.setField this "runnable" (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon30" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    JR.setInherited this "GD0SpecialAnimationConditionGDNodes_jAnon29" "currentRunnable" (&lt;- JR.getField this "runnable")
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "size_0" #[]))
    let mut l_gameLayer : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "get_1" #[l_index])
            let mut l_point : JV := (&lt;- JR.call l_motionGestureEvent "getCurrentPoint_0" #[])
            if JR.truth (&lt;- JR.call (&lt;- JR.getField this "rectangleCollisionUtil") "isInside_6" #[(&lt;- JR.call l_gameLayer "getXP_0" #[]), (&lt;- JR.sub (&lt;- JR.call l_gameLayer "getYP_0" #[]) (JV.int 2)), (&lt;- JR.call l_gameLayer "getX2_0" #[]), (&lt;- JR.add (&lt;- JR.call l_gameLayer "getY2_0" #[]) (JV.int 2)), (&lt;- JR.call l_point "getX_0" #[]), (&lt;- JR.call l_point "getY_0" #[])]) then
                if JR.truth (&lt;- JR.eq l_lastMotionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
                    return (&lt;- JR.call this "process_0" #[])
                else
                    if JR.truth (&lt;- JR.eq l_lastMotionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                        let _ := (&lt;- JR.call this "processReleased_0" #[])
                        pure ()
                pure ()
            else
                let _ := (&lt;- JR.call this "processReleased_0" #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon29" "currentRunnable") (&lt;- JR.callStatic "NullRunnable" "getInstance_0" #[])) then
        JR.setInherited this "GD0SpecialAnimationConditionGDNodes_jAnon29" "currentRunnable" (&lt;- JR.callStatic "NullRunnable" "getInstance_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19743")) "processReleased_0" #[])
        pure ()
    else
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex27 =&gt;
        if (&lt;- JR.isInstanceOfAny jex27 #["Exception"]) then
            let mut l_e : JV := jex27
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon29" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon29" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19724")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon29" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex27
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon29",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$29",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("touchMotionGestureFactory", JV.null), ("rectangleCollisionUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19724", JV.null), ("runnable", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon29


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon30

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "push_2" #[(JV.int 0), (JV.int 19724)])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19743")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "push_2" #[(JV.int 1), (JV.int 19724)])
        pure ()
    catch jex26 =&gt;
        if (&lt;- JR.isInstanceOfAny jex26 #["Exception"]) then
            let mut l_e : JV := jex26
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION_LABEL") (JV.str "Runnable")), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex26
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "ABRunnable" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon30",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$30",
    super := "ABRunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("logUtil", JV.null), ("commonStrings", JV.null), ("gdNodeStatsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon30


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon31

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19748" (JV.str "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "size_0" #[]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>    let mut l_ShipGDGameLayer : JV := JV.null
    let mut l_Ship : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_ShipGDGameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "get_1" #[l_index])
            l_Ship := (&lt;- JR.getField l_ShipGDGameLayer "gdObject")
            if JR.truth (&lt;- JR.lt (&lt;- JR.call l_ShipGDGameLayer "getXP_0" #[]) (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "SceneWindowWidth_0" #[])) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (JV.bool true) then
            throw (&lt;- JR.new "RuntimeException" #[])
        pure ()
    catch jex28 =&gt;
        if (&lt;- JR.isInstanceOfAny jex28 #["Exception"]) then
            let mut l_e : JV := jex28
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon31" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon31" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19748")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon31" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex28
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon31",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$31",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19748", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon31


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon32

def jfields (this : JV) : JM JV := do
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (&lt;- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19791" (JV.str "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,")
    JR.setField this "runnable" (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon33" this #[] #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    JR.setInherited this "GD0SpecialAnimationConditionGDNodes_jAnon32" "currentRunnable" (&lt;- JR.getField this "runnable")
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "size_0" #[]))
    let mut l_gameLayer : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "get_1" #[l_index])
            let mut l_point : JV := (&lt;- JR.call l_motionGestureEvent "getCurrentPoint_0" #[])
            if JR.truth (&lt;- JR.call (&lt;- JR.getField this "rectangleCollisionUtil") "isInside_6" #[(&lt;- JR.call l_gameLayer "getXP_0" #[]), (&lt;- JR.sub (&lt;- JR.call l_gameLayer "getYP_0" #[]) (JV.int 2)), (&lt;- JR.call l_gameLayer "getX2_0" #[]), (&lt;- JR.add (&lt;- JR.call l_gameLayer "getY2_0" #[]) (JV.int 2)), (&lt;- JR.call l_point "getX_0" #[]), (&lt;- JR.call l_point "getY_0" #[])]) then
                if JR.truth (&lt;- JR.eq l_lastMotionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
                    return (&lt;- JR.call this "process_0" #[])
                else
                    if JR.truth (&lt;- JR.eq l_lastMotionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                        let _ := (&lt;- JR.call this "processReleased_0" #[])
                        pure ()
                pure ()
            else
                let _ := (&lt;- JR.call this "processReleased_0" #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processReleasedStats_0" #[])
    if JR.truth (&lt;- JR.ne (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon32" "currentRunnable") (&lt;- JR.callStatic "NullRunnable" "getInstance_0" #[])) then
        JR.setInherited this "GD0SpecialAnimationConditionGDNodes_jAnon32" "currentRunnable" (&lt;- JR.callStatic "NullRunnable" "getInstance_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19810")) "processReleased_0" #[])
        pure ()
    else
        pure ()
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex30 =&gt;
        if (&lt;- JR.isInstanceOfAny jex30 #["Exception"]) then
            let mut l_e : JV := jex30
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon32" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon32" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19791")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon32" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex30
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon32",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$32",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("touchMotionGestureFactory", JV.null), ("rectangleCollisionUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19791", JV.null), ("runnable", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon32


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon33

def jfields (this : JV) : JM JV := do
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    JR.setField this "logUtil" (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "push_2" #[(JV.int 0), (JV.int 19791)])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19810")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "push_2" #[(JV.int 1), (JV.int 19791)])
        pure ()
    catch jex29 =&gt;
        if (&lt;- JR.isInstanceOfAny jex29 #["Exception"]) then
            let mut l_e : JV := jex29
            let _ := (&lt;- JR.call (&lt;- JR.getField this "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "EXCEPTION_LABEL") (JV.str "Runnable")), this, (&lt;- JR.getField (&lt;- JR.getField this "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex29
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "ABRunnable" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon33",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$33",
    super := "ABRunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("globals", JV.null), ("logUtil", JV.null), ("commonStrings", JV.null), ("gdNodeStatsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon33


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon34

def jfields (this : JV) : JM JV := do
    JR.setField this "groupLayerManagerListener" (&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19815" (JV.str "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (&lt;- JR.call this "processC_0" #[])
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex31 =&gt;
        if (&lt;- JR.isInstanceOfAny jex31 #["Exception"]) then
            let mut l_e : JV := jex31
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon34" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon34" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19815")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon34" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex31
    return (JV.bool true)


def m_processC_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "groupLayerManagerListener") "getGroupSize_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGroupInterface")]))
    if JR.truth (&lt;- JR.lt l_size (JV.int 1)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon34",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$34",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("groupLayerManagerListener", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19815", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processC_0", #[], false, m_processC_0), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon34


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon35

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19911" (JV.str "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon35" "logUtil") "putF_3" #[(&lt;- JR.getField this "CONDITION_AS_STRING_19911"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon35" "commonStrings") "PROCESS")])
    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "globals") "inputProcessorArray") (&lt;- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT") (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon36" this #[] #[])
    let mut l_size : JV := (JR.asI (&lt;- JR.getField (&lt;- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX"))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.ne l_index (&lt;- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT")) then
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "globals") "unmappedInputProcessorArray") l_index (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon37" this #[] #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19911") (&lt;- JR.new "GDNode" #[(JV.int 19911)])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex32 =&gt;
        if (&lt;- JR.isInstanceOfAny jex32 #["Exception"]) then
            let mut l_e : JV := jex32
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon35" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon35" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19911")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon35" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex32
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>

def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon35",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$35",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19911", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon35


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon36

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "hasPressed" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon36" "releasedGameInputProcessor") "processEvent_2" #[l_allbinaryLayerManager, l_gameKeyEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19925")) "process_0" #[])
    pure JV.null


def m_processReleasedEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19925")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon36" "releasedGameInputProcessor") "processReleasedEvent_2" #[l_allbinaryLayerManager, l_gameKeyEvent])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDRGameInputProcessor" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon36",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$36",
    super := "GDRGameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("hasPressed", (JV.bool false))],
    statics := #[],
    methods := #[
        ("processEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processEvent_2), 
        ("processReleasedEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processReleasedEvent_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon36


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon37

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "hasPressed" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    pure JV.null


def m_processReleasedEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    pure JV.null


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_keyAsInteger : JV := (JR.arg jargs 1)
    pure JV.null


def m_processReleased_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_keyAsInteger : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GameInputProcessor" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon37",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$37",
    super := "GameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("hasPressed", (JV.bool false))],
    statics := #[],
    methods := #[
        ("processEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processEvent_2), 
        ("processReleasedEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processReleasedEvent_2), 
        ("process_2", #["AllBinaryLayerManager", "Integer"], false, m_process_2), 
        ("processReleased_2", #["AllBinaryLayerManager", "Integer"], false, m_processReleased_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon37


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon38

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19930" (JV.str "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "size_0" #[]))
    let mut l_ShipGDGameLayer : JV := JV.null
    let mut l_Ship : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_ShipGDGameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "get_1" #[l_index])
            l_Ship := (&lt;- JR.getField l_ShipGDGameLayer "gdObject")
            if JR.truth (&lt;- JR.gt (&lt;- JR.call l_ShipGDGameLayer "getXP_0" #[]) (JV.int 50)) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (JV.bool true) then
            throw (&lt;- JR.new "RuntimeException" #[])
        pure ()
    catch jex33 =&gt;
        if (&lt;- JR.isInstanceOfAny jex33 #["Exception"]) then
            let mut l_e : JV := jex33
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon38" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon38" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19930")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon38" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex33
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon38",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$38",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19930", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon38
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>

namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon39

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19973" (JV.str "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon39" "logUtil") "putF_3" #[(&lt;- JR.getField this "CONDITION_AS_STRING_19973"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon39" "commonStrings") "PROCESS")])
    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "globals") "inputProcessorArray") (&lt;- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT") (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon40" this #[] #[])
    let mut l_size : JV := (JR.asI (&lt;- JR.getField (&lt;- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX"))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.ne l_index (&lt;- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT")) then
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "globals") "unmappedInputProcessorArray") l_index (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon41" this #[] #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19973") (&lt;- JR.new "GDNode" #[(JV.int 19973)])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex34 =&gt;
        if (&lt;- JR.isInstanceOfAny jex34 #["Exception"]) then
            let mut l_e : JV := jex34
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon39" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon39" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19973")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon39" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex34
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon39",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$39",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19973", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon39


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon40

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "hasPressed" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon40" "releasedGameInputProcessor") "processEvent_2" #[l_allbinaryLayerManager, l_gameKeyEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19987")) "process_0" #[])
    pure JV.null


def m_processReleasedEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19987")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon40" "releasedGameInputProcessor") "processReleasedEvent_2" #[l_allbinaryLayerManager, l_gameKeyEvent])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDRGameInputProcessor" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon40",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$40",
    super := "GDRGameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("hasPressed", (JV.bool false))],
    statics := #[],
    methods := #[
        ("processEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processEvent_2), 
        ("processReleasedEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processReleasedEvent_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon40


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon41

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "hasPressed" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    pure JV.null


def m_processReleasedEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    pure JV.null


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_keyAsInteger : JV := (JR.arg jargs 1)
    pure JV.null


def m_processReleased_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_keyAsInteger : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GameInputProcessor" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon41",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$41",
    super := "GameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("hasPressed", (JV.bool false))],
    statics := #[],
    methods := #[
        ("processEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processEvent_2), 
        ("processReleasedEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processReleasedEvent_2), 
        ("process_2", #["AllBinaryLayerManager", "Integer"], false, m_process_2), 
        ("processReleased_2", #["AllBinaryLayerManager", "Integer"], false, m_processReleased_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon41


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon42

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_19992" (JV.str "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "size_0" #[]))
    let mut l_ShipGDGameLayer : JV := JV.null
    let mut l_Ship : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_ShipGDGameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "get_1" #[l_index])
            l_Ship := (&lt;- JR.getField l_ShipGDGameLayer "gdObject")
            if JR.truth (&lt;- JR.lt (&lt;- JR.call l_ShipGDGameLayer "getXP_0" #[]) (&lt;- JR.sub (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "SceneWindowWidth_0" #[]) (JV.int 50))) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        if JR.truth (JV.bool true) then
            throw (&lt;- JR.new "RuntimeException" #[])
        pure ()
    catch jex35 =&gt;
        if (&lt;- JR.isInstanceOfAny jex35 #["Exception"]) then
            let mut l_e : JV := jex35
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon42" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon42" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_19992")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon42" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex35
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon42",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$42",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_19992", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon42


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon43

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20035" (JV.str "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon43" "logUtil") "putF_3" #[(&lt;- JR.getField this "CONDITION_AS_STRING_20035"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon43" "commonStrings") "PROCESS")])
    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "globals") "inputProcessorArray") (&lt;- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM0") (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon44" this #[] #[])
    let mut l_size : JV := (JR.asI (&lt;- JR.getField (&lt;- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX"))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            if JR.truth (&lt;- JR.ne l_index (&lt;- JR.getStatic "J_javax_microedition_lcdui_Canvas" "KEY_NUM0")) then
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "globals") "unmappedInputProcessorArray") l_index (&lt;- JR.newWith "GD0SpecialAnimationConditionGDNodes_jAnon45" this #[] #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20035") (&lt;- JR.new "GDNode" #[(JV.int 20035)])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex36 =&gt;
        if (&lt;- JR.isInstanceOfAny jex36 #["Exception"]) then
            let mut l_e : JV := jex36
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon43" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon43" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20035")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon43" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex36
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon43",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$43",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20035", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon43


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon44

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "hasPressed" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon44" "releasedGameInputProcessor") "processEvent_2" #[l_allbinaryLayerManager, l_gameKeyEvent])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20049")) "process_0" #[])
    pure JV.null


def m_processReleasedEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20049")) "processReleased_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon44" "releasedGameInputProcessor") "processReleasedEvent_2" #[l_allbinaryLayerManager, l_gameKeyEvent])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDRGameInputProcessor" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon44",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$44",
    super := "GDRGameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("hasPressed", (JV.bool false))],
    statics := #[],
    methods := #[
        ("processEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processEvent_2), 
        ("processReleasedEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processReleasedEvent_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon44


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon45

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "hasPressed" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    pure JV.null


def m_processReleasedEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_gameKeyEvent : JV := (JR.arg jargs 1)
    pure JV.null


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_keyAsInteger : JV := (JR.arg jargs 1)
    pure JV.null


def m_processReleased_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_keyAsInteger : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GameInputProcessor" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon45",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$45",
    super := "GameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("hasPressed", (JV.bool false))],
    statics := #[],
    methods := #[
        ("processEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processEvent_2), 
        ("processReleasedEvent_2", #["AllBinaryLayerManager", "GameKeyEvent"], false, m_processReleasedEvent_2), 
        ("process_2", #["AllBinaryLayerManager", "Integer"], false, m_process_2), 
        ("processReleased_2", #["AllBinaryLayerManager", "Integer"], false, m_processReleased_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon45


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon46

def jfields (this : JV) : JM JV := do
    JR.setField this "groupLayerManagerListener" (&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20054" (JV.str "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (&lt;- JR.call this "processC_0" #[])
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex37 =&gt;
        if (&lt;- JR.isInstanceOfAny jex37 #["Exception"]) then
            let mut l_e : JV := jex37
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon46" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon46" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20054")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon46" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex37
    return (JV.bool true)


def m_processC_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "groupLayerManagerListener") "getGroupSize_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGroupInterface")]))
    if JR.truth (&lt;- JR.lt l_size (JV.int 1)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon46",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$46",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("groupLayerManagerListener", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20054", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processC_0", #[], false, m_processC_0), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon46


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon47

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20149" (JV.str "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let mut l_EnemySize3 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
    if true then
        let mut l_EnemyIndex3 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_EnemyIndex3 l_EnemySize3)) then break
            let mut l_gdGameLayerList : JV := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_EnemyIndex3]))
            let mut l_index2 : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_index2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))) then break
                let mut l_initialSize2 : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))
                let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index2])
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
                    let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
                    let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
                    if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                        if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon47" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20149") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon47" "commonStrings") "PROCESS")])
                            return l_result
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 9) l_gameLayer2
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 25) l_gameLayer
                        l_result := (JV.bool true)
                        pure ()
                    if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                        l_index := (JR.dec l_index)
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                if JR.truth (&lt;- JR.gt l_initialSize2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[])) then
                    l_index2 := (JR.dec l_index2)
                    pure ()
                l_index2 := (JR.inc l_index2)
                pure ()
            l_EnemyIndex3 := (JR.inc l_EnemyIndex3)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let mut l_EnemySize3 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
    if true then
        let mut l_EnemyIndex3 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_EnemyIndex3 l_EnemySize3)) then break
            let mut l_gdGameLayerList : JV := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_EnemyIndex3]))
            let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index3])
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
                let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
                let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
                if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                    if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon47" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20149") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon47" "commonStrings") "PROCESS")])
                        return l_result
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 9) l_gameLayer2
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 25) l_gameLayer
                    l_result := (JV.bool true)
                    pure ()
                if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                    l_index := (JR.dec l_index)
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            l_EnemyIndex3 := (JR.inc l_EnemyIndex3)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let mut l_result : JV := (JV.bool false)
    try
        let mut l_BulletGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BulletGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BulletGDGameLayer : JV := (&lt;- JR.call l_BulletGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Bullet : JV := (&lt;- JR.getField l_BulletGDGameLayer "gdObject")
        let mut l_sizeG25 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
        if true then
            let mut l_indexG25 : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_indexG25 l_sizeG25)) then break
                let mut l_EnemyGDGameLayerList25 : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_indexG25])
                if JR.truth (&lt;- JR.eq (&lt;- JR.call l_EnemyGDGameLayerList25 "size_0" #[]) (JV.int 0)) then
                    return (JV.bool false)
                let mut l_EnemyGDGameLayer25 : JV := (&lt;- JR.call l_EnemyGDGameLayerList25 "get_1" #[(JV.int 0)])
                let mut l_Enemy25 : JV := (&lt;- JR.getField l_EnemyGDGameLayer25 "gdObject")
                if JR.truth (&lt;- JR.call (&lt;- JR.call l_EnemyGDGameLayer25 "getCollidableInferface_0" #[]) "isCollision_2" #[l_EnemyGDGameLayer25, l_BulletGDGameLayer]) then
                    if JR.truth (&lt;- JR.call l_EnemyGDGameLayer25 "isDestroyed_0" #[]) then
                        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon47" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20149") (JV.str " GD Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon47" "commonStrings") "PROCESS")])
                        return l_result
                    JR.aset l_gameLayerArray (JV.int 9) l_BulletGDGameLayer
                    JR.aset l_gameLayerArray (JV.int 25) l_EnemyGDGameLayer25
                    l_result := (JV.bool true)
                    pure ()
                l_indexG25 := (JR.inc l_indexG25)
                pure ()
            pure ()
        pure ()
    catch jex38 =&gt;
        if (&lt;- JR.isInstanceOfAny jex38 #["Exception"]) then
            let mut l_e : JV := jex38
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon47" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon47" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20149")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon47" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex38
    return l_result


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon47",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$47",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20149", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon47


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon48

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20263" (JV.str "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
    let mut l_index2 : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))) then break
        let mut l_initialSize2 : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))
        let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index2])
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
            let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
            let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
            if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon48" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20263") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon48" "commonStrings") "PROCESS")])
                    return l_result
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 9) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 41) l_gameLayer
                l_result := (JV.bool true)
                pure ()
            if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                l_index := (JR.dec l_index)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[])) then
            l_index2 := (JR.dec l_index2)
            pure ()
        l_index2 := (JR.inc l_index2)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
    let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index3])
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
            if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon48" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20263") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon48" "commonStrings") "PROCESS")])
                return l_result
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 9) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 41) l_gameLayer
            l_result := (JV.bool true)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let mut l_result : JV := (JV.bool false)
    try
        let mut l_BulletGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BulletGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BulletGDGameLayer : JV := (&lt;- JR.call l_BulletGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Bullet : JV := (&lt;- JR.getField l_BulletGDGameLayer "gdObject")
        let mut l_BombGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BombGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BombGDGameLayer25 : JV := (&lt;- JR.call l_BombGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Bomb25 : JV := (&lt;- JR.getField l_BombGDGameLayer25 "gdObject")
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_BombGDGameLayer25 "getCollidableInferface_0" #[]) "isCollision_2" #[l_BombGDGameLayer25, l_BulletGDGameLayer]) then
            if JR.truth (&lt;- JR.call l_BombGDGameLayer25 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon48" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20263") (JV.str " GD Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon48" "commonStrings") "PROCESS")])
                return l_result
            JR.aset l_gameLayerArray (JV.int 9) l_BulletGDGameLayer
            JR.aset l_gameLayerArray (JV.int 41) l_BombGDGameLayer25
            l_result := (JV.bool true)
            pure ()
        pure ()
    catch jex39 =&gt;
        if (&lt;- JR.isInstanceOfAny jex39 #["Exception"]) then
            let mut l_e : JV := jex39
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon48" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon48" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20263")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon48" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex39
    return l_result


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon48",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$48",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20263", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon48


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon49

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20359" (JV.str "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
    let mut l_index2 : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))) then break
        let mut l_initialSize2 : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))
        let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index2])
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
            let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
            let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>            if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon49" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20359") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon49" "commonStrings") "PROCESS")])
                    return l_result
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 9) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 44) l_gameLayer
                l_result := (JV.bool true)
                pure ()
            if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                l_index := (JR.dec l_index)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[])) then
            l_index2 := (JR.dec l_index2)
            pure ()
        l_index2 := (JR.inc l_index2)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
    let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index3])
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
            if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon49" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20359") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon49" "commonStrings") "PROCESS")])
                return l_result
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 9) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 44) l_gameLayer
            l_result := (JV.bool true)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let mut l_result : JV := (JV.bool false)
    try
        let mut l_BulletGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BulletGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BulletGDGameLayer : JV := (&lt;- JR.call l_BulletGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Bullet : JV := (&lt;- JR.getField l_BulletGDGameLayer "gdObject")
        let mut l_BaseGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BaseGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BaseGDGameLayer25 : JV := (&lt;- JR.call l_BaseGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Base25 : JV := (&lt;- JR.getField l_BaseGDGameLayer25 "gdObject")
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_BaseGDGameLayer25 "getCollidableInferface_0" #[]) "isCollision_2" #[l_BaseGDGameLayer25, l_BulletGDGameLayer]) then
            if JR.truth (&lt;- JR.call l_BaseGDGameLayer25 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon49" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20359") (JV.str " GD Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon49" "commonStrings") "PROCESS")])
                return l_result
            JR.aset l_gameLayerArray (JV.int 9) l_BulletGDGameLayer
            JR.aset l_gameLayerArray (JV.int 44) l_BaseGDGameLayer25
            l_result := (JV.bool true)
            pure ()
        pure ()
    catch jex40 =&gt;
        if (&lt;- JR.isInstanceOfAny jex40 #["Exception"]) then
            let mut l_e : JV := jex40
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon49" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon49" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20359")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon49" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex40
    return l_result


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon49",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$49",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20359", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon49


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon50

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20460" (JV.str "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_BulletGDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 9))
        let mut l_Bullet : JV := (&lt;- JR.getField l_BulletGDGameLayer "gdObject")
        if JR.truth (&lt;- JR.lt (&lt;- JR.call l_BulletGDGameLayer "getYP_0" #[]) (JR.neg (&lt;- JR.call l_Bullet "Height_1" #[JV.null]))) then
            return (JV.bool true)
        pure ()
    catch jex41 =&gt;
        if (&lt;- JR.isInstanceOfAny jex41 #["Exception"]) then
            let mut l_e : JV := jex41
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon50" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon50" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20460")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon50" "commonStrings") "PROCESS"), l_e])
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>            pure ()
        else
            throw jex41
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon50",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$50",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20460", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon50


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon51

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20548" (JV.str "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        let mut l_BombGDGameLayer : JV := (&lt;- JR.aget l_gameLayerArray (JV.int 16))
        let mut l_Bomb : JV := (&lt;- JR.getField l_BombGDGameLayer "gdObject")
        if JR.truth (&lt;- JR.gt (&lt;- JR.call l_BombGDGameLayer "getYP_0" #[]) (&lt;- JR.call (&lt;- JR.getField this "gdUtil") "SceneWindowHeight_0" #[])) then
            return (JV.bool true)
        pure ()
    catch jex42 =&gt;
        if (&lt;- JR.isInstanceOfAny jex42 #["Exception"]) then
            let mut l_e : JV := jex42
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon51" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon51" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20548")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon51" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex42
    return (JV.bool false)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon51",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$51",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20548", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon51


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon52

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20608" (JV.str "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
    let mut l_index2 : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))) then break
        let mut l_initialSize2 : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))
        let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index2])
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
            let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
            let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
            if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon52" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20608") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon52" "commonStrings") "PROCESS")])
                    return l_result
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 16) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 44) l_gameLayer
                l_result := (JV.bool true)
                pure ()
            if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                l_index := (JR.dec l_index)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[])) then
            l_index2 := (JR.dec l_index2)
            pure ()
        l_index2 := (JR.inc l_index2)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
    let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index3])
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
            if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon52" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20608") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon52" "commonStrings") "PROCESS")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                return l_result
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 16) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 44) l_gameLayer
            l_result := (JV.bool true)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let mut l_result : JV := (JV.bool false)
    try
        let mut l_BombGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BombGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BombGDGameLayer : JV := (&lt;- JR.call l_BombGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Bomb : JV := (&lt;- JR.getField l_BombGDGameLayer "gdObject")
        let mut l_BaseGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BaseGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BaseGDGameLayer25 : JV := (&lt;- JR.call l_BaseGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Base25 : JV := (&lt;- JR.getField l_BaseGDGameLayer25 "gdObject")
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_BaseGDGameLayer25 "getCollidableInferface_0" #[]) "isCollision_2" #[l_BaseGDGameLayer25, l_BombGDGameLayer]) then
            if JR.truth (&lt;- JR.call l_BaseGDGameLayer25 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon52" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20608") (JV.str " GD Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon52" "commonStrings") "PROCESS")])
                return l_result
            JR.aset l_gameLayerArray (JV.int 16) l_BombGDGameLayer
            JR.aset l_gameLayerArray (JV.int 44) l_BaseGDGameLayer25
            l_result := (JV.bool true)
            pure ()
        pure ()
    catch jex43 =&gt;
        if (&lt;- JR.isInstanceOfAny jex43 #["Exception"]) then
            let mut l_e : JV := jex43
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon52" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon52" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20608")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon52" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex43
    return l_result


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon52",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$52",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20608", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon52


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon53

def jfields (this : JV) : JM JV := do
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstance_0" #[])
    JR.setField this "EVENT_AS_STRING_20722" (JV.str "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=")
    JR.setField this "CONDITION_AS_STRING_20727" (JV.str "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    JR.setField (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOTimerTimeDelayHelper") "delay" ((&lt;- JR.mul (JV.int 1000) (JV.int 15)))
    if JR.truth (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOTimerTimeDelayHelper") "isTime_1" #[(&lt;- JR.getField (&lt;- JR.getField this "gameTickTimeDelayHelper") "startTime")]) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex44 =&gt;
        if (&lt;- JR.isInstanceOfAny jex44 #["Exception"]) then
            let mut l_e : JV := jex44
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon53" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon53" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20727")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon53" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex44
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon53",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$53",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("resources", JV.null), ("EVENT_AS_STRING_20722", JV.null), ("CONDITION_AS_STRING_20727", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon53


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon54

def jfields (this : JV) : JM JV := do
    JR.setField this "groupLayerManagerListener" (&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20749" (JV.str "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,")
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (&lt;- JR.call this "processC_0" #[])
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex45 =&gt;
        if (&lt;- JR.isInstanceOfAny jex45 #["Exception"]) then
            let mut l_e : JV := jex45
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon54" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon54" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20749")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon54" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex45
    return (JV.bool true)


def m_processC_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "groupLayerManagerListener") "getGroupSize_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGroupInterface")]))
    if JR.truth (&lt;- JR.lt l_size (JV.int 1)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon54",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$54",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("groupLayerManagerListener", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20749", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processC_0", #[], false, m_processC_0), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon54


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon55

def jfields (this : JV) : JM JV := do
    JR.setField this "CONDITION_AS_STRING_20833" (JV.str "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex46 =&gt;
        if (&lt;- JR.isInstanceOfAny jex46 #["Exception"]) then
            let mut l_e : JV := jex46
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon55" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon55" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20833")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon55" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex46
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon55",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$55",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("CONDITION_AS_STRING_20833", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon55


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon56

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_20882" (JV.str "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let mut l_index2 : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))) then break
        let mut l_initialSize2 : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))
        let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index2])
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
            let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
            let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
            if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon56" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20882") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon56" "commonStrings") "PROCESS")])
                    return l_result
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 15) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 34) l_gameLayer
                l_result := (JV.bool true)
                pure ()
            if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                l_index := (JR.dec l_index)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[])) then
            l_index2 := (JR.dec l_index2)
            pure ()
        l_index2 := (JR.inc l_index2)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
    let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index3])
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
            if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon56" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20882") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon56" "commonStrings") "PROCESS")])
                return l_result
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 15) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 34) l_gameLayer
            l_result := (JV.bool true)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let mut l_result : JV := (JV.bool false)
    try
        let mut l_BulletGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BulletGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BulletGDGameLayer25 : JV := (&lt;- JR.call l_BulletGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Bullet25 : JV := (&lt;- JR.getField l_BulletGDGameLayer25 "gdObject")
        let mut l_UFOGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_UFOGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_UFOGDGameLayer : JV := (&lt;- JR.call l_UFOGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_UFO : JV := (&lt;- JR.getField l_UFOGDGameLayer "gdObject")
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_BulletGDGameLayer25 "getCollidableInferface_0" #[]) "isCollision_2" #[l_BulletGDGameLayer25, l_UFOGDGameLayer]) then
            if JR.truth (&lt;- JR.call l_BulletGDGameLayer25 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon56" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_20882") (JV.str " GD Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon56" "commonStrings") "PROCESS")])
                return l_result
            JR.aset l_gameLayerArray (JV.int 15) l_UFOGDGameLayer
            JR.aset l_gameLayerArray (JV.int 34) l_BulletGDGameLayer25
            l_result := (JV.bool true)
            pure ()
        pure ()
    catch jex47 =&gt;
        if (&lt;- JR.isInstanceOfAny jex47 #["Exception"]) then
            let mut l_e : JV := jex47
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon56" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon56" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_20882")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon56" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex47
    return l_result


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon56",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$56",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_20882", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon56


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon57

def jfields (this : JV) : JM JV := do
    JR.setField this "groupLayerManagerListener" (&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_21019" (JV.str "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (&lt;- JR.call this "processC_0" #[])
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex48 =&gt;
        if (&lt;- JR.isInstanceOfAny jex48 #["Exception"]) then
            let mut l_e : JV := jex48
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon57" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon57" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_21019")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon57" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex48
    return (JV.bool true)


def m_processC_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "groupLayerManagerListener") "getGroupSize_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGroupInterface")]))
    if JR.truth (&lt;- JR.eq l_size (JV.int 0)) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon57",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$57",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("groupLayerManagerListener", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_21019", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processC_0", #[], false, m_processC_0), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon57


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon58

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_21177" (JV.str "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21179")) "process_0" #[]) then
        l_result := (JV.bool true)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processSub_0" #[])
        return l_result
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21198")) "process_0" #[]) then
        l_result := (JV.bool true)
        pure ()
    if JR.truth l_result then
        let _ := (&lt;- JR.call this "processSub_0" #[])
        return l_result
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21179")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call this "processMotionSub_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        return (JV.bool true)
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21198")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput]) then
        let _ := (&lt;- JR.call this "processMotionSub_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
        return (JV.bool true)
    return (JV.bool false)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21179")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call this "processArraySub_1" #[l_gameLayerArray])
        return (JV.bool true)
    if JR.truth (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21198")) "processGD_1" #[l_gameLayerArray]) then
        let _ := (&lt;- JR.call this "processArraySub_1" #[l_gameLayerArray])
        return (JV.bool true)
    return (JV.bool false)


def m_processSub_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21224")) "process_0" #[])
    pure JV.null


def m_processMotionSub_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21224")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    pure JV.null


def m_processArraySub_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21224")) "processGD_1" #[l_gameLayerArray])
    pure JV.null


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon58",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$58",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_21177", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processSub_0", #[], false, m_processSub_0), 
        ("processMotionSub_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotionSub_2), 
        ("processArraySub_1", #["GDGameLayerArr"], false, m_processArraySub_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon58


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon59

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_21179" (JV.str "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList")
    let mut l_EnemySize3 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
    if true then
        let mut l_EnemyIndex3 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_EnemyIndex3 l_EnemySize3)) then break
            let mut l_gdGameLayerList : JV := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_EnemyIndex3]))
            let mut l_index2 : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_index2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))) then break
                let mut l_initialSize2 : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))
                let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index2])
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
                    let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
                    let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
                    if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                        if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon59" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_21179") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon59" "commonStrings") "PROCESS")])
                            return l_result
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 7) l_gameLayer2
                        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 25) l_gameLayer
                        l_result := (JV.bool true)
                        pure ()
                    if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                        l_index := (JR.dec l_index)
                        pure ()
                    l_index := (JR.inc l_index)
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>                    pure ()
                if JR.truth (&lt;- JR.gt l_initialSize2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[])) then
                    l_index2 := (JR.dec l_index2)
                    pure ()
                l_index2 := (JR.inc l_index2)
                pure ()
            l_EnemyIndex3 := (JR.inc l_EnemyIndex3)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList")
    let mut l_EnemySize3 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
    if true then
        let mut l_EnemyIndex3 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_EnemyIndex3 l_EnemySize3)) then break
            let mut l_gdGameLayerList : JV := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_EnemyIndex3]))
            let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index3])
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
                let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
                let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
                if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                    if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon59" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_21179") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon59" "commonStrings") "PROCESS")])
                        return l_result
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 7) l_gameLayer2
                    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 25) l_gameLayer
                    l_result := (JV.bool true)
                    pure ()
                if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                    l_index := (JR.dec l_index)
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            l_EnemyIndex3 := (JR.inc l_EnemyIndex3)
            pure ()
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let mut l_result : JV := (JV.bool false)
    try
        let mut l_ShipGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_ShipGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_ShipGDGameLayer : JV := (&lt;- JR.call l_ShipGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Ship : JV := (&lt;- JR.getField l_ShipGDGameLayer "gdObject")
        let mut l_sizeG25 : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "size_0" #[]))
        if true then
            let mut l_indexG25 : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (&lt;- JR.lt l_indexG25 l_sizeG25)) then break
                let mut l_EnemyGDGameLayerList25 : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGDGameLayerListOfList") "get_1" #[l_indexG25])
                if JR.truth (&lt;- JR.eq (&lt;- JR.call l_EnemyGDGameLayerList25 "size_0" #[]) (JV.int 0)) then
                    return (JV.bool false)
                let mut l_EnemyGDGameLayer25 : JV := (&lt;- JR.call l_EnemyGDGameLayerList25 "get_1" #[(JV.int 0)])
                let mut l_Enemy25 : JV := (&lt;- JR.getField l_EnemyGDGameLayer25 "gdObject")
                if JR.truth (&lt;- JR.call (&lt;- JR.call l_EnemyGDGameLayer25 "getCollidableInferface_0" #[]) "isCollision_2" #[l_EnemyGDGameLayer25, l_ShipGDGameLayer]) then
                    if JR.truth (&lt;- JR.call l_EnemyGDGameLayer25 "isDestroyed_0" #[]) then
                        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon59" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_21179") (JV.str " GD Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon59" "commonStrings") "PROCESS")])
                        return l_result
                    JR.aset l_gameLayerArray (JV.int 7) l_ShipGDGameLayer
                    JR.aset l_gameLayerArray (JV.int 25) l_EnemyGDGameLayer25
                    l_result := (JV.bool true)
                    pure ()
                l_indexG25 := (JR.inc l_indexG25)
                pure ()
            pure ()
        pure ()
    catch jex49 =&gt;
        if (&lt;- JR.isInstanceOfAny jex49 #["Exception"]) then
            let mut l_e : JV := jex49
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon59" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon59" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_21179")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon59" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex49
    return l_result


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon59",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$59",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_21179", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon59


namespace jclass_GD0SpecialAnimationConditionGDNodes_jAnon60

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_21198" (JV.str "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
    let mut l_index2 : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))) then break
        let mut l_initialSize2 : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList2 "size_0" #[]))
        let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index2])
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
            let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
            let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
            if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
                if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon60" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_21198") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon60" "commonStrings") "PROCESS")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>                    return l_result
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 7) l_gameLayer2
                JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 41) l_gameLayer
                l_result := (JV.bool true)
                pure ()
            if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
                l_index := (JR.dec l_index)
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize2 (&lt;- JR.call l_gdGameLayerList2 "size_0" #[])) then
            l_index2 := (JR.dec l_index2)
            pure ()
        l_index2 := (JR.inc l_index2)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index3 : JV := (JR.asI (JR.arg jargs 0))
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let mut l_result : JV := (JV.bool false)
    let mut l_gdGameLayerList2 : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList")
    let mut l_gdGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
    let mut l_gameLayer2 : JV := (&lt;- JR.call l_gdGameLayerList2 "get_1" #[l_index3])
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_gdGameLayerList "size_0" #[]))) then break
        let mut l_initialSize : JV := (JR.asI (&lt;- JR.call l_gdGameLayerList "size_0" #[]))
        let mut l_gameLayer : JV := (&lt;- JR.call l_gdGameLayerList "get_1" #[l_index])
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_gameLayer2 "getCollidableInferface_0" #[]) "isCollision_2" #[l_gameLayer2, l_gameLayer]) then
            if JR.truth (&lt;- JR.call l_gameLayer2 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon60" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_21198") (JV.str " Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon60" "commonStrings") "PROCESS")])
                return l_result
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 0) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 1) l_gameLayer
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 7) l_gameLayer2
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "tempGameLayerArray") (JV.int 41) l_gameLayer
            l_result := (JV.bool true)
            pure ()
        if JR.truth (&lt;- JR.gt l_initialSize (&lt;- JR.call l_gdGameLayerList "size_0" #[])) then
            l_index := (JR.dec l_index)
            pure ()
        l_index := (JR.inc l_index)
        pure ()
    let _ := (&lt;- JR.callSuper "GDNode" this "processStatsE_0" #[])
    return l_result


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let mut l_result : JV := (JV.bool false)
    try
        let mut l_ShipGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_ShipGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_ShipGDGameLayer : JV := (&lt;- JR.call l_ShipGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Ship : JV := (&lt;- JR.getField l_ShipGDGameLayer "gdObject")
        let mut l_BombGDGameLayerList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList")
        if JR.truth (&lt;- JR.eq (&lt;- JR.call l_BombGDGameLayerList "size_0" #[]) (JV.int 0)) then
            return (JV.bool false)
        let mut l_BombGDGameLayer25 : JV := (&lt;- JR.call l_BombGDGameLayerList "get_1" #[(JV.int 0)])
        let mut l_Bomb25 : JV := (&lt;- JR.getField l_BombGDGameLayer25 "gdObject")
        if JR.truth (&lt;- JR.call (&lt;- JR.call l_BombGDGameLayer25 "getCollidableInferface_0" #[]) "isCollision_2" #[l_BombGDGameLayer25, l_ShipGDGameLayer]) then
            if JR.truth (&lt;- JR.call l_BombGDGameLayer25 "isDestroyed_0" #[]) then
                let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon60" "logUtil") "putF_3" #[(&lt;- JR.concat (&lt;- JR.getField this "CONDITION_AS_STRING_21198") (JV.str " GD Collision not allowed is already destroyed")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon60" "commonStrings") "PROCESS")])
                return l_result
            JR.aset l_gameLayerArray (JV.int 7) l_ShipGDGameLayer
            JR.aset l_gameLayerArray (JV.int 41) l_BombGDGameLayer25
            l_result := (JV.bool true)
            pure ()
        pure ()
    catch jex50 =&gt;
        if (&lt;- JR.isInstanceOfAny jex50 #["Exception"]) then
            let mut l_e : JV := jex50
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon60" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon60" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_21198")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationConditionGDNodes_jAnon60" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex50
    return l_result


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationConditionGDNodes_jAnon60",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationConditionGDNodes$60",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_21198", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationConditionGDNodes_jAnon60


</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationConditionGDNodes

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "stringUtil" (&lt;- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "EMPTY_STRING" (&lt;- JR.getField (&lt;- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "touchScreenFactory" (&lt;- JR.callStatic "TouchScreenFactory" "getInstance_0" #[])
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (&lt;- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "groupLayerManagerListener" (&lt;- JR.callStatic "GroupLayerManagerListener" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "gdNodes" (&lt;- JR.call (&lt;- JR.callStatic "GDNodeUtil" "getInstance_0" #[]) "getOrCreateInstance_1" #[(JV.int 1)])
    JR.setField this "objectStrings" (&lt;- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "gdBehaviorUtil" (&lt;- JR.callStatic "GDBehaviorUtil" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    JR.setField this "imageResources" (&lt;- JR.callStatic "GD1SpecialAnimationImageResources" "getInstance_0" #[])
    JR.setField this "resources" (&lt;- JR.callStatic "GD1SpecialAnimationGDResources" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationConditionGDNodes" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationConditionGDNodes" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationConditionGDNodes" "instance" (&lt;- JR.new "GD1SpecialAnimationConditionGDNodes" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationConditionGDNodes" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes" "commonStrings") "CONSTRUCTOR")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        let mut l_NODE_22255 : JV := (&lt;- JR.newWith "GD1SpecialAnimationConditionGDNodes_jAnon1" this #[] #[(JV.int 22255)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22255")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22255")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22255") l_NODE_22255
        let mut l_NODE_22392 : JV := (&lt;- JR.newWith "GD1SpecialAnimationConditionGDNodes_jAnon2" this #[] #[(JV.int 22392)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22392")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22392")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22392") l_NODE_22392
        let mut l_NODE_22429 : JV := (&lt;- JR.newWith "GD1SpecialAnimationConditionGDNodes_jAnon3" this #[] #[(JV.int 22429)])
        if JR.truth (&lt;- JR.ne (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22429")) JV.null) then
            throw (&lt;- JR.new "RuntimeException" #[(JV.str "22429")])
        JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22429") l_NODE_22429
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes" "commonStrings") "CONSTRUCTOR")])
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationConditionGDNodes",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("nullUtil", JV.null), ("arrayUtil", JV.null), ("stringUtil", JV.null), ("EMPTY_STRING", JV.null), ("touchScreenFactory", JV.null), ("touchMotionGestureFactory", JV.null), ("rectangleCollisionUtil", JV.null), ("smallIntegerSingletonFactory", JV.null), ("groupLayerManagerListener", JV.null), ("gameGlobalsFactory", JV.null), ("gdNodes", JV.null), ("objectStrings", JV.null), ("gdNodeStatsFactory", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("gdBehaviorUtil", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdObjectsFactory", JV.null), ("imageResources", JV.null), ("resources", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationConditionGDNodes


namespace jclass_GD1SpecialAnimationConditionGDNodes_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_22255" (JV.str "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    if JR.truth (&lt;- JR.getField (&lt;- JR.getField this "gameGlobalsFactory") "newCanvas") then
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon1" "logUtil") "putF_3" #[(&lt;- JR.getField this "CONDITION_AS_STRING_22255"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon1" "commonStrings") "PROCESS")])
        return (JV.bool true)
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex1 =&gt;
        if (&lt;- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon1" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon1" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_22255")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon1" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex1
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationConditionGDNodes_jAnon1",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$1",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameGlobalsFactory", JV.null), ("CONDITION_AS_STRING_22255", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationConditionGDNodes_jAnon1


namespace jclass_GD1SpecialAnimationConditionGDNodes_jAnon2

def jfields (this : JV) : JM JV := do
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_22392" (JV.str "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,")
    JR.setField this "released" (JV.bool true)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22406")) "process_0" #[])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    if JR.truth (&lt;- JR.eq (&lt;- JR.call l_motionGestureEvent "getMotionGesture_0" #[]) (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
        JR.setField this "released" (JV.bool true)
        return (JV.bool false)
    if JR.truth (&lt;- JR.eq (&lt;- JR.call l_motionGestureEvent "getMotionGesture_0" #[]) (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
        JR.setField this "released" (JV.bool false)
        pure ()
    if JR.truth (&lt;- JR.getField this "released") then
        return (JV.bool false)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22406")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])
    return (JV.bool true)


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callInherited this "GD1SpecialAnimationConditionGDNodes_jAnon2" "processReleasedStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22406")) "processReleased_0" #[])
    return (JV.bool true)


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex2 =&gt;
        if (&lt;- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon2" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon2" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_22392")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon2" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex2
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationConditionGDNodes_jAnon2",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$2",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("touchMotionGestureFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_22392", JV.null), ("released", (JV.bool false))],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationConditionGDNodes_jAnon2


namespace jclass_GD1SpecialAnimationConditionGDNodes_jAnon3

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "CONDITION_AS_STRING_22429" (JV.str "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.callSuper "GDNode" this "processStats_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon3" "logUtil") "putF_3" #[(&lt;- JR.getField this "CONDITION_AS_STRING_22429"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon3" "commonStrings") "PROCESS")])
    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "globals") "anyKeyProcessorArray") (JV.int 0) (&lt;- JR.newWith "GD1SpecialAnimationConditionGDNodes_jAnon4" this #[] #[])
    JR.aset (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22429") (&lt;- JR.new "GDNode" #[(JV.int 22429)])
    return (JV.bool true)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.callSuper "GDNode" this "processMotionStats_1" #[l_motionGestureEvent])
    return (&lt;- JR.call this "process_0" #[])


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.callSuper "GDNode" this "processGDStats_1" #[l_gameLayerArray])
    try
        return (&lt;- JR.call this "process_0" #[])
    catch jex3 =&gt;
        if (&lt;- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon3" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon3" "commonStrings") "EXCEPTION_LABEL") (&lt;- JR.getField this "CONDITION_AS_STRING_22429")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon3" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex3
    return (JV.bool true)


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_gdObject : JV := (&lt;- JR.getField l_gameLayer "gdObject")
    let _ := (&lt;- JR.call this "processGDObject_3" #[l_gdObject, l_x, l_y])
    pure JV.null


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (&lt;- JR.new "RuntimeException" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationConditionGDNodes_jAnon3",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$3",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null), ("CONDITION_AS_STRING_22429", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationConditionGDNodes_jAnon3


namespace jclass_GD1SpecialAnimationConditionGDNodes_jAnon4

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_keyAsInteger : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon4" "releasedGameInputProcessor") "process_2" #[l_allbinaryLayerManager, l_keyAsInteger])
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22440")) "process_0" #[])
    pure JV.null


def m_processReleased_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allbinaryLayerManager : JV := (JR.arg jargs 0)
    let mut l_keyAsInteger : JV := (JR.arg jargs 1)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22440")) "processReleased_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationConditionGDNodes_jAnon4" "releasedGameInputProcessor") "processReleased_2" #[l_allbinaryLayerManager, l_keyAsInteger])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDRGameInputProcessor" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationConditionGDNodes_jAnon4",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationConditionGDNodes$4",
    super := "GDRGameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("process_2", #["AllBinaryLayerManager", "Integer"], false, m_process_2), 
        ("processReleased_2", #["AllBinaryLayerManager", "Integer"], false, m_processReleased_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationConditionGDNodes_jAnon4


</xsl:text>
</xsl:template>
</xsl:stylesheet>
