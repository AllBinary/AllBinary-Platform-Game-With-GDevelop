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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationBuilder

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "objectStrings" (&lt;- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdGlobalsObjectsFactory" (&lt;- JR.callStatic "GDGlobalsGDObjectsFactory" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createSpecialAnimationImageResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD0SpecialAnimationImageResources" "getInstanceOrCreate_0" #[])
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "EXCEPTION_LABEL") (JV.str "GD0SpecialAnimationImageResources")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    return JV.null


def m_createSpecialAnimationTouchImageResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD0SpecialAnimationTouchImageResources" "getInstanceOrCreate_0" #[])
    catch jex1 =&gt;
        if (&lt;- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "EXCEPTION_LABEL") (JV.str "GD0SpecialAnimationTouchImageResources")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex1
    return JV.null


def m_createSpecialAnimationGDResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD0SpecialAnimationGDResources" "getInstanceOrCreate_0" #[])
    catch jex2 =&gt;
        if (&lt;- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex2
    return JV.null


def m_createGlobalSpecialAnimationImageResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GDGlobalSpecialAnimationImageResources" "getInstanceOrCreate_0" #[])
    catch jex3 =&gt;
        if (&lt;- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "EXCEPTION_LABEL") (JV.str "GDGlobalSpecialAnimationImageResources")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex3
    return JV.null


def m_createGlobalsSpecialAnimationGDResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GDGlobalsGDResources" "getInstanceOrCreate_0" #[])
    catch jex4 =&gt;
        if (&lt;- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex4
    return JV.null


def m_build_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "PROCESS")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
        let mut l_tempGameLayerUtil : JV := (&lt;- JR.callStatic "TempGameLayerUtil" "getInstance_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")) "process_0" #[])
        let mut l_nodeList19171 : JV := (&lt;- JR.new "BasicArrayListD" #[])
        let mut l_nodeList20149 : JV := (&lt;- JR.new "BasicArrayListD" #[])
        let mut l_nodeList20263 : JV := (&lt;- JR.new "BasicArrayListD" #[])
        let mut l_nodeList20359 : JV := (&lt;- JR.new "BasicArrayListD" #[])
        let mut l_nodeList20608 : JV := (&lt;- JR.new "BasicArrayListD" #[])
        let mut l_nodeList20882 : JV := (&lt;- JR.new "BasicArrayListD" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19911")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19973")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20035")) "process_0" #[])
        if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "anyKeyProcessorArray") (JV.int 0)) JV.null) then
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "globals") "anyKeyProcessorArray") (JV.int 0) (&lt;- JR.callStatic "GameInputProcessor" "getInstance_0" #[])
            pure ()
        let _ := (&lt;- JR.callStatic "GameInputProcessorUtil" "init_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "inputProcessorArray")])
        let _ := (&lt;- JR.callStatic "GameInputProcessorUtil" "init_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "unmappedInputProcessorArray")])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "putF_3" #[(JV.str "DepartScene - completed newCanvas is now false"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "PROCESS")])
        JR.setField (&lt;- JR.getField this "gameGlobalsFactory") "newCanvas" (JV.bool false)
        JR.setField (&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint") "initialized" (JV.bool true)
        pure ()
    catch jex7 =&gt;
        if (&lt;- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex7
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "PROCESS")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "putF_3" #[(&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.new "StringMaker" #[]) "append_1" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "START")]) "append_1" #[(JV.str ":GD0SpecialAnimationBuilder scale: ")]) "appendfloat_1" #[l_scale]) "toString_0" #[]), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    pure ()
    JR.setField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint" (&lt;- JR.newWith "GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" this #[] #[])
    JR.setField (&lt;- JR.getField this "globals") "lastPointGDNode" (&lt;- JR.newWith "GD0SpecialAnimationBuilder_jAnon1" this #[] #[(JV.int (-14489))])
    JR.setField (&lt;- JR.getField this "globals") "mouseButtonGDNode_19564" (&lt;- JR.newWith "GD0SpecialAnimationBuilder_jAnon2" this #[] #[(JV.int (-19564))])
    let mut l_externalEventNodes : JV := JV.null
    let mut l_externalLayoutNodes : JV := JV.null
    let mut l_externalActionNodes : JV := JV.null
    let mut l_externalConditionNodes : JV := JV.null
    let mut l_externalOtherEventNodes : JV := JV.null
    let mut l_externalObjectEventNodes : JV := JV.null
    let mut l_actionNodes : JV := JV.null
    let mut l_conditionNodes : JV := JV.null
    let mut l_otherEventNodes : JV := JV.null
    let mut l_objectEventNodes : JV := JV.null
    let mut l_nodeArray : JV := (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray")
    let mut l_size : JV := (JR.asI (&lt;- JR.alen l_nodeArray))
    let mut l_globalImageResources : JV := (&lt;- JR.call this "createGlobalSpecialAnimationImageResources_0" #[])
    let mut l_imageResources : JV := (&lt;- JR.call this "createSpecialAnimationImageResources_0" #[])
    let mut l_touchImageResources : JV := (&lt;- JR.call this "createSpecialAnimationTouchImageResources_0" #[])
    let mut l_globalResources : JV := (&lt;- JR.call this "createGlobalsSpecialAnimationGDResources_0" #[])
    let mut l_resources : JV := (&lt;- JR.call this "createSpecialAnimationGDResources_0" #[])
    l_externalEventNodes := (&lt;- JR.callStatic "GD0SpecialAnimationExternalEventGDNodes" "getInstance_0" #[])
    l_externalLayoutNodes := (&lt;- JR.callStatic "GD0SpecialAnimationExternalLayoutGDNodes" "getInstance_0" #[])
    l_externalActionNodes := (&lt;- JR.callStatic "GD0SpecialAnimationExternalActionGDNodes" "getInstance_0" #[])
    l_externalConditionNodes := (&lt;- JR.callStatic "GD0SpecialAnimationExternalConditionGDNodes" "getInstance_0" #[])
    l_externalOtherEventNodes := (&lt;- JR.callStatic "GD0SpecialAnimationExternalOtherEventGDNodes" "getInstance_0" #[])
    l_externalObjectEventNodes := (&lt;- JR.callStatic "GD0SpecialAnimationExternalObjectEventGDNodes" "getInstance_0" #[])
    l_actionNodes := (&lt;- JR.callStatic "GD0SpecialAnimationActionGDNodes" "getInstance_0" #[])
    l_conditionNodes := (&lt;- JR.callStatic "GD0SpecialAnimationConditionGDNodes" "getInstance_0" #[])
    l_otherEventNodes := (&lt;- JR.callStatic "GD0SpecialAnimationOtherEventGDNodes" "getInstance_0" #[])
    l_objectEventNodes := (&lt;- JR.callStatic "GD0SpecialAnimationObjectEventGDNodes" "getInstance_0" #[])
    try
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game0CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game1CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game2CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game3CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game4CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game5CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game6CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game7CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD0Game8CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        pure ()
    catch jex6 =&gt;
        if (&lt;- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex6
    let _ := (&lt;- JR.call this "build_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationBuilder",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationBuilder",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("nullUtil", JV.null), ("arrayUtil", JV.null), ("pointFactory", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameGlobalsFactory", JV.null), ("objectStrings", JV.null), ("gdNodeStatsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdGlobalsObjectsFactory", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[],
    methods := #[
        ("createSpecialAnimationImageResources_0", #[], false, m_createSpecialAnimationImageResources_0), 
        ("createSpecialAnimationTouchImageResources_0", #[], false, m_createSpecialAnimationTouchImageResources_0), 
        ("createSpecialAnimationGDResources_0", #[], false, m_createSpecialAnimationGDResources_0), 
        ("createGlobalSpecialAnimationImageResources_0", #[], false, m_createGlobalSpecialAnimationImageResources_0), 
        ("createGlobalsSpecialAnimationGDResources_0", #[], false, m_createGlobalsSpecialAnimationGDResources_0), 
        ("build_0", #[], false, m_build_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationBuilder


namespace jclass_GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener

def jfields (this : JV) : JM JV := do
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    try
        if JR.truth (JR.not (&lt;- JR.getInherited this "GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" "initialized")) then
            return JV.null
        JR.setField (&lt;- JR.getField this "gameGlobalsFactory") "point" (&lt;- JR.call l_motionGestureEvent "getCurrentPoint_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "motionEventListOfList") (&lt;- JR.getField (&lt;- JR.getField this "globals") "inUseMotionEventListIndex")) "add_1" #[l_motionGestureEvent])
        pure ()
    catch jex5 =&gt;
        if (&lt;- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_logUtil : JV := (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
            let mut l_commonStrings : JV := (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (&lt;- JR.call l_logUtil "put_4" #[(&lt;- JR.getField l_commonStrings "EXCEPTION"), this, (&lt;- JR.getField l_commonStrings "PROCESS"), l_e])
            pure ()
        else
            throw jex5
    pure JV.null


def m_onScrolledMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "scrollingMotionEventListOfList") (&lt;- JR.getField (&lt;- JR.getField this "globals") "inUseScrollingMotionEventListIndex")) "add_1" #[l_motionGestureEvent])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDMotionGestureEventListener" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationBuilder$1MouseBaseMotionGestureEventListener",
    super := "GDMotionGestureEventListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameGlobalsFactory", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("onMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onMotionGestureEvent_1), 
        ("onScrolledMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onScrolledMotionGestureEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener


namespace jclass_GD0SpecialAnimationBuilder_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    return (JV.bool true)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationBuilder_jAnon1",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationBuilder$1",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("touchMotionGestureFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationBuilder_jAnon1
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>

namespace jclass_GD0SpecialAnimationBuilder_jAnon2

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    return (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19564")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19564")) "processReleased_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationBuilder_jAnon2",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationBuilder$2",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationBuilder_jAnon2


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationBuilder

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "gameTickDisplayInfoSingleton" (&lt;- JR.callStatic "GameTickDisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "smallIntegerSingletonFactory" (&lt;- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "objectStrings" (&lt;- JR.callStatic "GDObjectStrings" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "gdGlobalsObjectsFactory" (&lt;- JR.callStatic "GDGlobalsGDObjectsFactory" "getInstance_0" #[])
    JR.setField this "gdObjectsFactory" (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createSpecialAnimationImageResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD1SpecialAnimationImageResources" "getInstanceOrCreate_0" #[])
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "EXCEPTION_LABEL") (JV.str "GD1SpecialAnimationImageResources")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    return JV.null


def m_createSpecialAnimationTouchImageResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD1SpecialAnimationTouchImageResources" "getInstanceOrCreate_0" #[])
    catch jex1 =&gt;
        if (&lt;- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "EXCEPTION_LABEL") (JV.str "GD1SpecialAnimationTouchImageResources")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex1
    return JV.null


def m_createSpecialAnimationGDResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GD1SpecialAnimationGDResources" "getInstanceOrCreate_0" #[])
    catch jex2 =&gt;
        if (&lt;- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex2
    return JV.null


def m_createGlobalSpecialAnimationImageResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GDGlobalSpecialAnimationImageResources" "getInstanceOrCreate_0" #[])
    catch jex3 =&gt;
        if (&lt;- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.concat (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "EXCEPTION_LABEL") (JV.str "GDGlobalSpecialAnimationImageResources")), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex3
    return JV.null


def m_createGlobalsSpecialAnimationGDResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (&lt;- JR.callStatic "GDGlobalsGDResources" "getInstanceOrCreate_0" #[])
    catch jex4 =&gt;
        if (&lt;- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex4
    return JV.null


def m_build_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "PROCESS")])
        let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
        let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
        let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
        let mut l_tempGameLayerUtil : JV := (&lt;- JR.callStatic "TempGameLayerUtil" "getInstance_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22250")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22429")) "process_0" #[])
        if JR.truth (&lt;- JR.eq (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "anyKeyProcessorArray") (JV.int 0)) JV.null) then
            JR.aset (&lt;- JR.getField (&lt;- JR.getField this "globals") "anyKeyProcessorArray") (JV.int 0) (&lt;- JR.callStatic "GameInputProcessor" "getInstance_0" #[])
            pure ()
        let _ := (&lt;- JR.callStatic "GameInputProcessorUtil" "init_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "inputProcessorArray")])
        let _ := (&lt;- JR.callStatic "GameInputProcessorUtil" "init_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "unmappedInputProcessorArray")])
        let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "putF_3" #[(JV.str "DepartScene - completed newCanvas is now false"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "PROCESS")])
        JR.setField (&lt;- JR.getField this "gameGlobalsFactory") "newCanvas" (JV.bool false)
        JR.setField (&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint") "initialized" (JV.bool true)
        pure ()
    catch jex7 =&gt;
        if (&lt;- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex7
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "PROCESS")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "putF_3" #[(&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call (&lt;- JR.new "StringMaker" #[]) "append_1" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "START")]) "append_1" #[(JV.str ":GD1SpecialAnimationBuilder scale: ")]) "appendfloat_1" #[l_scale]) "toString_0" #[]), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR")])
    pure ()
    JR.setField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint" (&lt;- JR.newWith "GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" this #[] #[])
    JR.setField (&lt;- JR.getField this "globals") "lastPointGDNode" (&lt;- JR.newWith "GD1SpecialAnimationBuilder_jAnon1" this #[] #[(JV.int (-21310))])
    JR.setField (&lt;- JR.getField this "globals") "mouseButtonGDNode_22392" (&lt;- JR.newWith "GD1SpecialAnimationBuilder_jAnon2" this #[] #[(JV.int (-22392))])
    let mut l_externalEventNodes : JV := JV.null
    let mut l_externalLayoutNodes : JV := JV.null
    let mut l_externalActionNodes : JV := JV.null
    let mut l_externalConditionNodes : JV := JV.null
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    let mut l_externalOtherEventNodes : JV := JV.null
    let mut l_externalObjectEventNodes : JV := JV.null
    let mut l_actionNodes : JV := JV.null
    let mut l_conditionNodes : JV := JV.null
    let mut l_otherEventNodes : JV := JV.null
    let mut l_objectEventNodes : JV := JV.null
    let mut l_nodeArray : JV := (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray")
    let mut l_size : JV := (JR.asI (&lt;- JR.alen l_nodeArray))
    let mut l_globalImageResources : JV := (&lt;- JR.call this "createGlobalSpecialAnimationImageResources_0" #[])
    let mut l_imageResources : JV := (&lt;- JR.call this "createSpecialAnimationImageResources_0" #[])
    let mut l_touchImageResources : JV := (&lt;- JR.call this "createSpecialAnimationTouchImageResources_0" #[])
    let mut l_globalResources : JV := (&lt;- JR.call this "createGlobalsSpecialAnimationGDResources_0" #[])
    let mut l_resources : JV := (&lt;- JR.call this "createSpecialAnimationGDResources_0" #[])
    l_externalEventNodes := (&lt;- JR.callStatic "GD1SpecialAnimationExternalEventGDNodes" "getInstance_0" #[])
    l_externalLayoutNodes := (&lt;- JR.callStatic "GD1SpecialAnimationExternalLayoutGDNodes" "getInstance_0" #[])
    l_externalActionNodes := (&lt;- JR.callStatic "GD1SpecialAnimationExternalActionGDNodes" "getInstance_0" #[])
    l_externalConditionNodes := (&lt;- JR.callStatic "GD1SpecialAnimationExternalConditionGDNodes" "getInstance_0" #[])
    l_externalOtherEventNodes := (&lt;- JR.callStatic "GD1SpecialAnimationExternalOtherEventGDNodes" "getInstance_0" #[])
    l_externalObjectEventNodes := (&lt;- JR.callStatic "GD1SpecialAnimationExternalObjectEventGDNodes" "getInstance_0" #[])
    l_actionNodes := (&lt;- JR.callStatic "GD1SpecialAnimationActionGDNodes" "getInstance_0" #[])
    l_conditionNodes := (&lt;- JR.callStatic "GD1SpecialAnimationConditionGDNodes" "getInstance_0" #[])
    l_otherEventNodes := (&lt;- JR.callStatic "GD1SpecialAnimationOtherEventGDNodes" "getInstance_0" #[])
    l_objectEventNodes := (&lt;- JR.callStatic "GD1SpecialAnimationObjectEventGDNodes" "getInstance_0" #[])
    try
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD1Game0CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD1Game1CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD1Game2CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD1Game3CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        let _ := (&lt;- JR.call (&lt;- JR.callStatic "GD1Game4CreateInstance" "getInstance_0" #[]) "init_2" #[l_imageResources, l_resources])
        pure ()
    catch jex6 =&gt;
        if (&lt;- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex6
    let _ := (&lt;- JR.call this "build_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder" "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationBuilder",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationBuilder",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("nullUtil", JV.null), ("arrayUtil", JV.null), ("pointFactory", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("gameTickDisplayInfoSingleton", JV.null), ("smallIntegerSingletonFactory", JV.null), ("gameGlobalsFactory", JV.null), ("objectStrings", JV.null), ("gdNodeStatsFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("globals", JV.null), ("gdGlobalsObjectsFactory", JV.null), ("gdObjectsFactory", JV.null)],
    statics := #[],
    methods := #[
        ("createSpecialAnimationImageResources_0", #[], false, m_createSpecialAnimationImageResources_0), 
        ("createSpecialAnimationTouchImageResources_0", #[], false, m_createSpecialAnimationTouchImageResources_0), 
        ("createSpecialAnimationGDResources_0", #[], false, m_createSpecialAnimationGDResources_0), 
        ("createGlobalSpecialAnimationImageResources_0", #[], false, m_createGlobalSpecialAnimationImageResources_0), 
        ("createGlobalsSpecialAnimationGDResources_0", #[], false, m_createGlobalsSpecialAnimationGDResources_0), 
        ("build_0", #[], false, m_build_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationBuilder


namespace jclass_GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener

def jfields (this : JV) : JM JV := do
    JR.setField this "gameGlobalsFactory" (&lt;- JR.callStatic "GameGlobalsFactory" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    try
        if JR.truth (JR.not (&lt;- JR.getInherited this "GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" "initialized")) then
            return JV.null
        JR.setField (&lt;- JR.getField this "gameGlobalsFactory") "point" (&lt;- JR.call l_motionGestureEvent "getCurrentPoint_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "motionEventListOfList") (&lt;- JR.getField (&lt;- JR.getField this "globals") "inUseMotionEventListIndex")) "add_1" #[l_motionGestureEvent])
        pure ()
    catch jex5 =&gt;
        if (&lt;- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_logUtil : JV := (&lt;- JR.callStatic "LogUtil" "getInstance_0" #[])
            let mut l_commonStrings : JV := (&lt;- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (&lt;- JR.call l_logUtil "put_4" #[(&lt;- JR.getField l_commonStrings "EXCEPTION"), this, (&lt;- JR.getField l_commonStrings "PROCESS"), l_e])
            pure ()
        else
            throw jex5
    pure JV.null


def m_onScrolledMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "scrollingMotionEventListOfList") (&lt;- JR.getField (&lt;- JR.getField this "globals") "inUseScrollingMotionEventListIndex")) "add_1" #[l_motionGestureEvent])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDMotionGestureEventListener" this #[]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationBuilder$1MouseBaseMotionGestureEventListener",
    super := "GDMotionGestureEventListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gameGlobalsFactory", JV.null), ("globals", JV.null)],
    statics := #[],
    methods := #[
        ("onMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onMotionGestureEvent_1), 
        ("onScrolledMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onScrolledMotionGestureEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener


namespace jclass_GD1SpecialAnimationBuilder_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    return (JV.bool true)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationBuilder_jAnon1",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationBuilder$1",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("touchMotionGestureFactory", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationBuilder_jAnon1


namespace jclass_GD1SpecialAnimationBuilder_jAnon2

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    return (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22392")) "processMotion_2" #[l_motionGestureEvent, l_lastMotionGestureInput])


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22392")) "processReleased_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDNode" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationBuilder_jAnon2",
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationBuilder$2",
    super := "GDNode",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null)],
    statics := #[],
    methods := #[
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("jinit_1", #["Object"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationBuilder_jAnon2


</xsl:text>
</xsl:template>
</xsl:stylesheet>
