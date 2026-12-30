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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (&lt;- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "stringBuilder" (&lt;- JR.new "StringMaker" #[])
    JR.setField this "gdNodes" (&lt;- JR.call (&lt;- JR.callStatic "GDNodeUtil" "getInstance_0" #[]) "getOrCreateInstance_1" #[(JV.int 0)])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "gdGlobalsSpecialAnimation" (&lt;- JR.callStatic "GDGlobalsSpecialAnimation" "getInstance_0" #[])
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "clear" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimation" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abCanvas : JV := (JR.arg jargs 0)
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 1)
    let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
    JR.setField l_abToGBUtil "abCanvas" l_abCanvas
    JR.setField l_abToGBUtil "allBinaryGameLayerManager" l_allBinaryGameLayerManager
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimation" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimation" "instance" (&lt;- JR.new "GD0SpecialAnimation" #[])
        pure ()
    else
        let mut l_myInstance : JV := (&lt;- JR.getStatic "GD0SpecialAnimation" "instance")
        let _ := (&lt;- JR.call l_myInstance "reinitInstances_0" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimation" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD0SpecialAnimation" "instance")


def m_processMotionEvents_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionEventList : JV := (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "motionEventListOfList") (&lt;- JR.getField (&lt;- JR.getField this "globals") "processingMotionEventListIndex"))
    let mut l_motionEventSize : JV := (JR.asI (&lt;- JR.call l_motionEventList "size_0" #[]))
    let mut l_motionGestureEvent : JV := JV.null
    let mut l_motionGestureInput : JV := JV.null
    let mut l_pressedAlready : JV := (JV.bool false)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_motionEventSize)) then break
            l_motionGestureEvent := (&lt;- JR.call l_motionEventList "get_1" #[l_index])
            l_motionGestureInput := (&lt;- JR.call l_motionGestureEvent "getMotionGesture_0" #[])
            if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
                JR.setField (&lt;- JR.getField this "globals") "lastMotionGestureInput" l_motionGestureInput
                l_pressedAlready := (JV.bool true)
                pure ()
            else
                if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                    if JR.truth l_pressedAlready then
                        l_motionEventSize := (JR.asI l_index)
                        break
                    JR.setField (&lt;- JR.getField this "globals") "lastMotionGestureInput" l_motionGestureInput
                    pure ()
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "lastPointGDNode") "processMotion_2" #[l_motionGestureEvent, (&lt;- JR.getField (&lt;- JR.getField this "globals") "lastMotionGestureInput")])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "mouseButtonGDNode_19564") "processMotion_2" #[l_motionGestureEvent, (&lt;- JR.getField (&lt;- JR.getField this "globals") "lastMotionGestureInput")])
            if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "mouseButtonGDNode_19564") "processReleased_0" #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_motionEventSize)) then break
            let _ := (&lt;- JR.call l_motionEventList "removeAt_1" #[(JV.int 0)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_scrollingMotionEventList : JV := (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "scrollingMotionEventListOfList") (&lt;- JR.getField (&lt;- JR.getField this "globals") "processingMotionEventListIndex"))
    l_motionEventSize := (JR.asI (&lt;- JR.call l_scrollingMotionEventList "size_0" #[]))
    l_pressedAlready := (JV.bool false)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_motionEventSize)) then break
            l_motionGestureEvent := (&lt;- JR.call l_scrollingMotionEventList "get_1" #[l_index])
            l_motionGestureInput := (&lt;- JR.call l_motionGestureEvent "getMotionGesture_0" #[])
            if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
                JR.setField (&lt;- JR.getField this "globals") "lastMotionGestureInput" l_motionGestureInput
                l_pressedAlready := (JV.bool true)
                pure ()
            else
                if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                    if JR.truth l_pressedAlready then
                        l_motionEventSize := (JR.asI l_index)
                        break
                    JR.setField (&lt;- JR.getField this "globals") "lastScrollingMotionGestureInput" l_motionGestureInput
                    pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_motionEventSize)) then break
            let _ := (&lt;- JR.call l_scrollingMotionEventList "removeAt_1" #[(JV.int 0)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "loop_0" #[])
        if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField this "globals") "processingMotionEventListIndex") (JV.int 0)) then
            JR.setField (&lt;- JR.getField this "globals") "processingMotionEventListIndex" (JR.asI (JV.int 1))
            JR.setField (&lt;- JR.getField this "globals") "inUseMotionEventListIndex" (JR.asI (JV.int 0))
            pure ()
        else
            JR.setField (&lt;- JR.getField this "globals") "processingMotionEventListIndex" (JR.asI (JV.int 0))
            JR.setField (&lt;- JR.getField this "globals") "inUseMotionEventListIndex" (JR.asI (JV.int 1))
            pure ()
        if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField this "globals") "processingScrollingMotionEventListIndex") (JV.int 0)) then
            JR.setField (&lt;- JR.getField this "globals") "processingScrollingMotionEventListIndex" (JR.asI (JV.int 1))
            JR.setField (&lt;- JR.getField this "globals") "inUseScrollingMotionEventListIndex" (JR.asI (JV.int 0))
            pure ()
        else
            JR.setField (&lt;- JR.getField this "globals") "processingScrollingMotionEventListIndex" (JR.asI (JV.int 0))
            JR.setField (&lt;- JR.getField this "globals") "inUseScrollingMotionEventListIndex" (JR.asI (JV.int 1))
            pure ()
        let _ := (&lt;- JR.call this "processMotionEvents_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodes") "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdGlobalsSpecialAnimation") "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18188")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18241")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18301")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_18375")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19236")) "process_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19296")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19356")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19416")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19476")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19559")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19883")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19906")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_19968")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20030")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20121")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20144")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20258")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20354")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20432")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20497")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20520")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20603")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20699")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20722")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20805")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20877")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_20991")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21014")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21072")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21095")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21172")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21241")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_21267")) "process_0" #[])
        let mut l_size : JV := (JR.asI (JV.int 0))
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1GDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1GDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1GDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2GDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2GDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2GDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3GDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3GDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3GDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            let mut l_removeList : JV := (&lt;- JR.new "BasicArrayListD" #[])
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList") "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    if JR.truth (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "destroyOutsideBehavior") "process_3" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList"), l_index, (&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]) then
                        let _ := (&lt;- JR.call l_removeList "add_1" #[(&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList") "get_1" #[l_index])])
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            let mut l_gdGameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_removeList "size_0" #[]))) then break
                    l_gdGameLayer := (&lt;- JR.call l_removeList "get_1" #[l_index])
                    let _ := (&lt;- JR.call l_gdGameLayer "setDestroyed_1" #[(JV.bool true)])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            let mut l_removeList : JV := (&lt;- JR.new "BasicArrayListD" #[])
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList") "size_0" #[]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    if JR.truth (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "destroyOutsideBehavior") "process_3" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList"), l_index, (&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]) then
                        let _ := (&lt;- JR.call l_removeList "add_1" #[(&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList") "get_1" #[l_index])])
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            let mut l_gdGameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index (&lt;- JR.call l_removeList "size_0" #[]))) then break
                    l_gdGameLayer := (&lt;- JR.call l_removeList "get_1" #[l_index])
                    let _ := (&lt;- JR.call l_gdGameLayer "setDestroyed_1" #[(JV.bool true)])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        JR.setField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "lastStartTime" (&lt;- JR.getField (&lt;- JR.getField this "gameTickTimeDelayHelper") "startTime")
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimation" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimation" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimation" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColorUtil : JV := (&lt;- JR.callStatic "BasicColorSetUtil" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_basicColorUtil "setBasicColorP3_3" #[l_graphics, (&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED"), (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED") "intValue_0" #[])])
    let _ := (&lt;- JR.call this "textObjectText5_2" #[l_x, l_y])
    let _ := (&lt;- JR.call this "textObjectText6_2" #[l_x, l_y])
    let _ := (&lt;- JR.call this "textObjectText7_2" #[l_x, l_y])
    let _ := (&lt;- JR.call this "textObjectText8_2" #[l_x, l_y])
    pure JV.null


def m_textObjectText5_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_CountSize : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountRectangleList") "size_0" #[]))
    if JR.truth (&lt;- JR.ne l_CountSize (JV.int 0)) then
        let mut l_CountGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "get_1" #[(JV.int 0)])
        let mut l_CountGDobject : JV := (&lt;- JR.getField l_CountGDGameLayer "gdObject")
        let mut l_CountX : JV := (JR.asI (&lt;- JR.add l_x (&lt;- JR.getField l_CountGDobject "xP")))
        let mut l_CountY : JV := (JR.asI (&lt;- JR.add l_y (&lt;- JR.getField l_CountGDobject "yP")))
        let mut l_CountRectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[l_CountX, l_CountY]), (&lt;- JR.call l_CountGDobject "Width_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]), (&lt;- JR.call l_CountGDobject "Height_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")])])
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountRectangleList") "add_1" #[l_CountRectangle])
        pure ()
    pure JV.null


def m_textObjectText6_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_ScoreNUMSize : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMRectangleList") "size_0" #[]))
    if JR.truth (&lt;- JR.ne l_ScoreNUMSize (JV.int 0)) then
        let mut l_ScoreNUMGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "get_1" #[(JV.int 0)])
        let mut l_ScoreNUMGDobject : JV := (&lt;- JR.getField l_ScoreNUMGDGameLayer "gdObject")
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        let mut l_ScoreNUMX : JV := (JR.asI (&lt;- JR.add l_x (&lt;- JR.getField l_ScoreNUMGDobject "xP")))
        let mut l_ScoreNUMY : JV := (JR.asI (&lt;- JR.add l_y (&lt;- JR.getField l_ScoreNUMGDobject "yP")))
        let mut l_ScoreNUMRectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[l_ScoreNUMX, l_ScoreNUMY]), (&lt;- JR.call l_ScoreNUMGDobject "Width_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]), (&lt;- JR.call l_ScoreNUMGDobject "Height_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")])])
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMRectangleList") "add_1" #[l_ScoreNUMRectangle])
        pure ()
    pure JV.null


def m_textObjectText7_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_ScoreTEXTSize : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTRectangleList") "size_0" #[]))
    if JR.truth (&lt;- JR.ne l_ScoreTEXTSize (JV.int 0)) then
        let mut l_ScoreTEXTGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "get_1" #[(JV.int 0)])
        let mut l_ScoreTEXTGDobject : JV := (&lt;- JR.getField l_ScoreTEXTGDGameLayer "gdObject")
        let mut l_ScoreTEXTX : JV := (JR.asI (&lt;- JR.add l_x (&lt;- JR.getField l_ScoreTEXTGDobject "xP")))
        let mut l_ScoreTEXTY : JV := (JR.asI (&lt;- JR.add l_y (&lt;- JR.getField l_ScoreTEXTGDobject "yP")))
        let mut l_ScoreTEXTRectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[l_ScoreTEXTX, l_ScoreTEXTY]), (&lt;- JR.call l_ScoreTEXTGDobject "Width_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]), (&lt;- JR.call l_ScoreTEXTGDobject "Height_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")])])
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTRectangleList") "add_1" #[l_ScoreTEXTRectangle])
        pure ()
    pure JV.null


def m_textObjectText8_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_BombTextNUMSize : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMRectangleList") "size_0" #[]))
    if JR.truth (&lt;- JR.ne l_BombTextNUMSize (JV.int 0)) then
        let mut l_BombTextNUMGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "get_1" #[(JV.int 0)])
        let mut l_BombTextNUMGDobject : JV := (&lt;- JR.getField l_BombTextNUMGDGameLayer "gdObject")
        let mut l_BombTextNUMX : JV := (JR.asI (&lt;- JR.add l_x (&lt;- JR.getField l_BombTextNUMGDobject "xP")))
        let mut l_BombTextNUMY : JV := (JR.asI (&lt;- JR.add l_y (&lt;- JR.getField l_BombTextNUMGDobject "yP")))
        let mut l_BombTextNUMRectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[l_BombTextNUMX, l_BombTextNUMY]), (&lt;- JR.call l_BombTextNUMGDobject "Width_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]), (&lt;- JR.call l_BombTextNUMGDobject "Height_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")])])
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMRectangleList") "add_1" #[l_BombTextNUMRectangle])
        pure ()
    pure JV.null


def m_open_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "BasicMotionGesturesHandler" "getInstance_0" #[]) "addListenerInterface_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "MovedMotionGesturesHandler" "getInstance_0" #[]) "addListenerInterface_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "ScrolledMotionGesturesHandler" "getInstance_0" #[]) "addListenerInterface_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GDFormInputProcessor" "getInstance_0" #[]) "open_0" #[])
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GDFormInputProcessor" "getInstance_0" #[]) "close_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "MovedMotionGesturesHandler" "getInstance_0" #[]) "removeListener_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "BasicMotionGesturesHandler" "getInstance_0" #[]) "removeListener_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "ScrolledMotionGesturesHandler" "getInstance_0" #[]) "removeListener_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let mut l_motionEventListOfList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "motionEventListOfList")
    let mut l_size : JV := (JR.asI (&lt;- JR.alen l_motionEventListOfList))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            let mut l_motionEventList : JV := (&lt;- JR.aget l_motionEventListOfList l_index)
            let _ := (&lt;- JR.call l_motionEventList "clear_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField (&lt;- JR.getField this "globals") "lastMotionGestureInput" (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "NO_MOTION")
    pure JV.null


def m_reinitInstances_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (&lt;- JR.getField this "clear")) then
        return JV.null
    let _ := (&lt;- JR.call (&lt;- JR.getField this "globals") "reset_0" #[])
    let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
    let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
    let mut l_size : JV := (JR.asI (JV.int 0))
    let mut l_gameLayer : JV := JV.null
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDInstanceGDGameLayerList")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "builder") "build_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimation" "logUtil") "putF_3" #[(JV.str "This layout should not be the highscore layout"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimation" "commonStrings") "PROCESS")])
    JR.setField (&lt;- JR.getField this "globals") "highscoreSubmissionComplete" (JV.bool false)
    JR.setField this "clear" (JV.bool false)
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "clear" (JV.bool true)
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GDFormInputProcessor" "getInstance_0" #[]) "reset_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1GDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1CacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2GDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2CacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3GDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3CacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTRectangleList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMRectangleList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountRectangleList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountCacheGDGameLayerList") "clear_0" #[])
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMRectangleList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodes") "clear_0" #[])
    pure JV.null


def m_getGlobals_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getField this "globals")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDSpecialAnimation" this #[]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimation" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimation" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimation" "commonStrings") "CONSTRUCTOR")])
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (JV.float 1.0))
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "reset_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstanceOrCreate_0" #[])
    let _ := (&lt;- JR.callStatic "GD0GDObjectsFactory" "getInstanceOrCreate_0" #[])
    JR.setField this "builder" (&lt;- JR.new "GD0SpecialAnimationBuilder" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "log_2" #[(&lt;- JR.getField this "stringBuilder"), this])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimation" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimation" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimation" "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimation",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimation",
    super := "GDSpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("nullUtil", JV.null), ("arrayUtil", JV.null), ("pointFactory", JV.null), ("rectangleCollisionUtil", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gdNodeStatsFactory", JV.null), ("stringBuilder", JV.null), ("gdNodes", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("gdGlobalsSpecialAnimation", JV.null), ("globals", JV.null), ("builder", JV.null), ("touchMotionGestureFactory", JV.null), ("clear", (JV.bool false))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_2", #["MyCanvas", "AllBinaryGameLayerManager"], true, m_getInstance_2), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("processMotionEvents_0", #[], false, m_processMotionEvents_0), 
        ("process_0", #[], false, m_process_0), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("textObjectText5_2", #["int", "int"], false, m_textObjectText5_2), 
        ("textObjectText6_2", #["int", "int"], false, m_textObjectText6_2), 
        ("textObjectText7_2", #["int", "int"], false, m_textObjectText7_2), 
        ("textObjectText8_2", #["int", "int"], false, m_textObjectText8_2), 
        ("open_0", #[], false, m_open_0), 
        ("close_0", #[], false, m_close_0), 
        ("reinitInstances_0", #[], false, m_reinitInstances_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("getGlobals_0", #[], false, m_getGlobals_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimation


</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimation

def jfields (this : JV) : JM JV := do
    JR.setField this "nullUtil" (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[])
    JR.setField this "arrayUtil" (&lt;- JR.callStatic "ArrayUtil" "getInstance_0" #[])
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "rectangleCollisionUtil" (&lt;- JR.callStatic "RectangleCollisionUtil" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (&lt;- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "gdNodeStatsFactory" (&lt;- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "stringBuilder" (&lt;- JR.new "StringMaker" #[])
    JR.setField this "gdNodes" (&lt;- JR.call (&lt;- JR.callStatic "GDNodeUtil" "getInstance_0" #[]) "getOrCreateInstance_1" #[(JV.int 1)])
    JR.setField this "gdUtil" (&lt;- JR.callStatic "GDUtil" "getInstance_0" #[])
    JR.setField this "gameGlobals" (&lt;- JR.callStatic "GDGameGlobals" "getInstance_0" #[])
    JR.setField this "gdExtensionGDNodes" (&lt;- JR.callStatic "GDExtensionGDNodes" "getInstance_0" #[])
    JR.setField this "gdGlobalsSpecialAnimation" (&lt;- JR.callStatic "GDGlobalsSpecialAnimation" "getInstance_0" #[])
    JR.setField this "touchMotionGestureFactory" (&lt;- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    JR.setField this "clear" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimation" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abCanvas : JV := (JR.arg jargs 0)
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 1)
    let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
    JR.setField l_abToGBUtil "abCanvas" l_abCanvas
    JR.setField l_abToGBUtil "allBinaryGameLayerManager" l_allBinaryGameLayerManager
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimation" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimation" "instance" (&lt;- JR.new "GD1SpecialAnimation" #[])
        pure ()
    else
        let mut l_myInstance : JV := (&lt;- JR.getStatic "GD1SpecialAnimation" "instance")
        let _ := (&lt;- JR.call l_myInstance "reinitInstances_0" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimation" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD1SpecialAnimation" "instance")


def m_processMotionEvents_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionEventList : JV := (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "motionEventListOfList") (&lt;- JR.getField (&lt;- JR.getField this "globals") "processingMotionEventListIndex"))
    let mut l_motionEventSize : JV := (JR.asI (&lt;- JR.call l_motionEventList "size_0" #[]))
    let mut l_motionGestureEvent : JV := JV.null
    let mut l_motionGestureInput : JV := JV.null
    let mut l_pressedAlready : JV := (JV.bool false)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_motionEventSize)) then break
            l_motionGestureEvent := (&lt;- JR.call l_motionEventList "get_1" #[l_index])
            l_motionGestureInput := (&lt;- JR.call l_motionGestureEvent "getMotionGesture_0" #[])
            if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
                JR.setField (&lt;- JR.getField this "globals") "lastMotionGestureInput" l_motionGestureInput
                l_pressedAlready := (JV.bool true)
                pure ()
            else
                if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                    if JR.truth l_pressedAlready then
                        l_motionEventSize := (JR.asI l_index)
                        break
                    JR.setField (&lt;- JR.getField this "globals") "lastMotionGestureInput" l_motionGestureInput
                    pure ()
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "lastPointGDNode") "processMotion_2" #[l_motionGestureEvent, (&lt;- JR.getField (&lt;- JR.getField this "globals") "lastMotionGestureInput")])
            let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "mouseButtonGDNode_22392") "processMotion_2" #[l_motionGestureEvent, (&lt;- JR.getField (&lt;- JR.getField this "globals") "lastMotionGestureInput")])
            if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "mouseButtonGDNode_22392") "processReleased_0" #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_motionEventSize)) then break
            let _ := (&lt;- JR.call l_motionEventList "removeAt_1" #[(JV.int 0)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_scrollingMotionEventList : JV := (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "globals") "scrollingMotionEventListOfList") (&lt;- JR.getField (&lt;- JR.getField this "globals") "processingMotionEventListIndex"))
    l_motionEventSize := (JR.asI (&lt;- JR.call l_scrollingMotionEventList "size_0" #[]))
    l_pressedAlready := (JV.bool false)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_motionEventSize)) then break
            l_motionGestureEvent := (&lt;- JR.call l_scrollingMotionEventList "get_1" #[l_index])
            l_motionGestureInput := (&lt;- JR.call l_motionGestureEvent "getMotionGesture_0" #[])
            if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "PRESSED")) then
                JR.setField (&lt;- JR.getField this "globals") "lastMotionGestureInput" l_motionGestureInput
                l_pressedAlready := (JV.bool true)
                pure ()
            else
                if JR.truth (&lt;- JR.eq l_motionGestureInput (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "RELEASED")) then
                    if JR.truth l_pressedAlready then
                        l_motionEventSize := (JR.asI l_index)
                        break
                    JR.setField (&lt;- JR.getField this "globals") "lastScrollingMotionGestureInput" l_motionGestureInput
                    pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_motionEventSize)) then break
            let _ := (&lt;- JR.call l_scrollingMotionEventList "removeAt_1" #[(JV.int 0)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "loop_0" #[])
        if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField this "globals") "processingMotionEventListIndex") (JV.int 0)) then
            JR.setField (&lt;- JR.getField this "globals") "processingMotionEventListIndex" (JR.asI (JV.int 1))
            JR.setField (&lt;- JR.getField this "globals") "inUseMotionEventListIndex" (JR.asI (JV.int 0))
            pure ()
        else
            JR.setField (&lt;- JR.getField this "globals") "processingMotionEventListIndex" (JR.asI (JV.int 0))
            JR.setField (&lt;- JR.getField this "globals") "inUseMotionEventListIndex" (JR.asI (JV.int 1))
            pure ()
        if JR.truth (&lt;- JR.eq (&lt;- JR.getField (&lt;- JR.getField this "globals") "processingScrollingMotionEventListIndex") (JV.int 0)) then
            JR.setField (&lt;- JR.getField this "globals") "processingScrollingMotionEventListIndex" (JR.asI (JV.int 1))
            JR.setField (&lt;- JR.getField this "globals") "inUseScrollingMotionEventListIndex" (JR.asI (JV.int 0))
            pure ()
        else
            JR.setField (&lt;- JR.getField this "globals") "processingScrollingMotionEventListIndex" (JR.asI (JV.int 0))
            JR.setField (&lt;- JR.getField this "globals") "inUseScrollingMotionEventListIndex" (JR.asI (JV.int 1))
            pure ()
        let _ := (&lt;- JR.call this "processMotionEvents_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodes") "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.getField this "gdGlobalsSpecialAnimation") "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22250")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22387")) "process_0" #[])
        let _ := (&lt;- JR.call (&lt;- JR.aget (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "nodeArray") (&lt;- JR.getField (&lt;- JR.getField this "gameGlobals") "NODE_22424")) "process_0" #[])
        let mut l_size : JV := (JR.asI (JV.int 0))
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "get_1" #[l_index]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        if JR.truth (&lt;- JR.ne (&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "objectArray") (&lt;- JR.getField (&lt;- JR.getField this "nullUtil") "NULL_OBJECT_ARRAY")) then
            l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "size_0" #[]))
            let mut l_gameLayer : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
                    l_gameLayer := ((&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "get_1" #[l_index]))
                    let _ := (&lt;- JR.call l_gameLayer "process_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    let _ := (&lt;- JR.call l_gameLayer "animate_1" #[(&lt;- JR.getField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "timeDelta")])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        JR.setField (&lt;- JR.getField (&lt;- JR.getField this "gdUtil") "globalsGameTickTimeDelayHelper") "lastStartTime" (&lt;- JR.getField (&lt;- JR.getField this "gameTickTimeDelayHelper") "startTime")
        pure ()
    catch jex0 =&gt;
        if (&lt;- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimation" "logUtil") "put_4" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimation" "commonStrings") "EXCEPTION"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimation" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_paint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColorUtil : JV := (&lt;- JR.callStatic "BasicColorSetUtil" "getInstance_0" #[])
    let _ := (&lt;- JR.call l_basicColorUtil "setBasicColorP3_3" #[l_graphics, (&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED"), (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED") "intValue_0" #[])])
    let _ := (&lt;- JR.call this "textObjectText1_2" #[l_x, l_y])
    let _ := (&lt;- JR.call this "textObjectText2_2" #[l_x, l_y])
    let _ := (&lt;- JR.call this "textObjectText4_2" #[l_x, l_y])
    let _ := (&lt;- JR.call this "textObjectText5_2" #[l_x, l_y])
    pure JV.null


def m_textObjectText1_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_TitleSize : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleRectangleList") "size_0" #[]))
    if JR.truth (&lt;- JR.ne l_TitleSize (JV.int 0)) then
        let mut l_TitleGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "get_1" #[(JV.int 0)])
        let mut l_TitleGDobject : JV := (&lt;- JR.getField l_TitleGDGameLayer "gdObject")
        let mut l_TitleX : JV := (JR.asI (&lt;- JR.add l_x (&lt;- JR.getField l_TitleGDobject "xP")))
        let mut l_TitleY : JV := (JR.asI (&lt;- JR.add l_y (&lt;- JR.getField l_TitleGDobject "yP")))
        let mut l_TitleRectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[l_TitleX, l_TitleY]), (&lt;- JR.call l_TitleGDobject "Width_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]), (&lt;- JR.call l_TitleGDobject "Height_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")])])
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleRectangleList") "add_1" #[l_TitleRectangle])
        pure ()
    pure JV.null


def m_textObjectText2_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_Instruction2Size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2RectangleList") "size_0" #[]))
    if JR.truth (&lt;- JR.ne l_Instruction2Size (JV.int 0)) then
        let mut l_Instruction2GDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "get_1" #[(JV.int 0)])
        let mut l_Instruction2GDobject : JV := (&lt;- JR.getField l_Instruction2GDGameLayer "gdObject")
        let mut l_Instruction2X : JV := (JR.asI (&lt;- JR.add l_x (&lt;- JR.getField l_Instruction2GDobject "xP")))
        let mut l_Instruction2Y : JV := (JR.asI (&lt;- JR.add l_y (&lt;- JR.getField l_Instruction2GDobject "yP")))
        let mut l_Instruction2Rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[l_Instruction2X, l_Instruction2Y]), (&lt;- JR.call l_Instruction2GDobject "Width_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]), (&lt;- JR.call l_Instruction2GDobject "Height_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")])])
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2RectangleList") "add_1" #[l_Instruction2Rectangle])
        pure ()
    pure JV.null


def m_textObjectText4_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_Instruction1Size : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1RectangleList") "size_0" #[]))
    if JR.truth (&lt;- JR.ne l_Instruction1Size (JV.int 0)) then
        let mut l_Instruction1GDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "get_1" #[(JV.int 0)])
        let mut l_Instruction1GDobject : JV := (&lt;- JR.getField l_Instruction1GDGameLayer "gdObject")
        let mut l_Instruction1X : JV := (JR.asI (&lt;- JR.add l_x (&lt;- JR.getField l_Instruction1GDobject "xP")))
        let mut l_Instruction1Y : JV := (JR.asI (&lt;- JR.add l_y (&lt;- JR.getField l_Instruction1GDobject "yP")))
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        let mut l_Instruction1Rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[l_Instruction1X, l_Instruction1Y]), (&lt;- JR.call l_Instruction1GDobject "Width_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]), (&lt;- JR.call l_Instruction1GDobject "Height_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")])])
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1RectangleList") "add_1" #[l_Instruction1Rectangle])
        pure ()
    pure JV.null


def m_textObjectText5_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_Instruction1bSize : JV := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bRectangleList") "size_0" #[]))
    if JR.truth (&lt;- JR.ne l_Instruction1bSize (JV.int 0)) then
        let mut l_Instruction1bGDGameLayer : JV := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "get_1" #[(JV.int 0)])
        let mut l_Instruction1bGDobject : JV := (&lt;- JR.getField l_Instruction1bGDGameLayer "gdObject")
        let mut l_Instruction1bX : JV := (JR.asI (&lt;- JR.add l_x (&lt;- JR.getField l_Instruction1bGDobject "xP")))
        let mut l_Instruction1bY : JV := (JR.asI (&lt;- JR.add l_y (&lt;- JR.getField l_Instruction1bGDobject "yP")))
        let mut l_Instruction1bRectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.call (&lt;- JR.getField this "pointFactory") "createXY_2" #[l_Instruction1bX, l_Instruction1bY]), (&lt;- JR.call l_Instruction1bGDobject "Width_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")]), (&lt;- JR.call l_Instruction1bGDobject "Height_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "graphics")])])
        let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bRectangleList") "add_1" #[l_Instruction1bRectangle])
        pure ()
    pure JV.null


def m_open_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "BasicMotionGesturesHandler" "getInstance_0" #[]) "addListenerInterface_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "MovedMotionGesturesHandler" "getInstance_0" #[]) "addListenerInterface_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "ScrolledMotionGesturesHandler" "getInstance_0" #[]) "addListenerInterface_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GDFormInputProcessor" "getInstance_0" #[]) "open_0" #[])
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GDFormInputProcessor" "getInstance_0" #[]) "close_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "MovedMotionGesturesHandler" "getInstance_0" #[]) "removeListener_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "BasicMotionGesturesHandler" "getInstance_0" #[]) "removeListener_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "ScrolledMotionGesturesHandler" "getInstance_0" #[]) "removeListener_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "eventListenerInterfaceLastPoint")])
    let mut l_motionEventListOfList : JV := (&lt;- JR.getField (&lt;- JR.getField this "globals") "motionEventListOfList")
    let mut l_size : JV := (JR.asI (&lt;- JR.alen l_motionEventListOfList))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            let mut l_motionEventList : JV := (&lt;- JR.aget l_motionEventListOfList l_index)
            let _ := (&lt;- JR.call l_motionEventList "clear_0" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField (&lt;- JR.getField this "globals") "lastMotionGestureInput" (&lt;- JR.getField (&lt;- JR.getField this "touchMotionGestureFactory") "NO_MOTION")
    pure JV.null


def m_reinitInstances_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (&lt;- JR.getField this "clear")) then
        return JV.null
    let _ := (&lt;- JR.call (&lt;- JR.getField this "globals") "reset_0" #[])
    let mut l_abToGBUtil : JV := (&lt;- JR.callStatic "ABToGBUtil" "getInstance_0" #[])
    let mut l_allBinaryGameLayerManager : JV := (&lt;- JR.getField l_abToGBUtil "allBinaryGameLayerManager")
    let mut l_size : JV := (JR.asI (JV.int 0))
    let mut l_gameLayer : JV := JV.null
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDInstanceGDGameLayerList")])
    l_size := (JR.asI (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDInstanceGDGameLayerList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (&lt;- JR.lt l_index l_size)) then break
            l_gameLayer := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDInstanceGDGameLayerList") "get_1" #[l_index])
            let _ := (&lt;- JR.call (&lt;- JR.call (&lt;- JR.call l_gameLayer "getDimensionalBehavior_0" #[]) "getAnimationBehavior_0" #[]) "add_1" #[l_gameLayer])
            let _ := (&lt;- JR.call (&lt;- JR.getField l_gameLayer "gdObject") "reset_0" #[])
            let _ := (&lt;- JR.call l_gameLayer "setAllBinaryGameLayerManager_1" #[l_allBinaryGameLayerManager])
            let _ := (&lt;- JR.call l_allBinaryGameLayerManager "insert_1" #[l_gameLayer])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "addAllList_1" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDInstanceGDGameLayerList")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    let _ := (&lt;- JR.call (&lt;- JR.getField this "builder") "build_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimation" "logUtil") "putF_3" #[(JV.str "This layout should not be the highscore layout"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimation" "commonStrings") "PROCESS")])
    JR.setField (&lt;- JR.getField this "globals") "highscoreSubmissionComplete" (JV.bool false)
    JR.setField this "clear" (JV.bool false)
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "clear" (JV.bool true)
    let _ := (&lt;- JR.call (&lt;- JR.callStatic "GDFormInputProcessor" "getInstance_0" #[]) "reset_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleRectangleList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1RectangleList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1CacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2RectangleList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2CacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bRectangleList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bCacheGDGameLayerList") "clear_0" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodes") "clear_0" #[])
    pure JV.null


def m_getGlobals_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getField this "globals")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDSpecialAnimation" this #[]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimation" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimation" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimation" "commonStrings") "CONSTRUCTOR")])
    let mut l_scale : JV := (JR.asF (&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale"))
    let mut l_scaleLayout : JV := (JR.asI (JV.int 1))
    let mut l_scaleTouchButtons : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getGameScale_3" #[(JV.float 1.0), (JV.float 1.0), (JV.float 1.0)]))
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "reset_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstanceOrCreate_0" #[])
    let _ := (&lt;- JR.callStatic "GD1GDObjectsFactory" "getInstanceOrCreate_0" #[])
    JR.setField this "builder" (&lt;- JR.new "GD1SpecialAnimationBuilder" #[])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "gdNodeStatsFactory") "log_2" #[(&lt;- JR.getField this "stringBuilder"), this])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimation" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimation" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimation" "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimation",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimation",
    super := "GDSpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("nullUtil", JV.null), ("arrayUtil", JV.null), ("pointFactory", JV.null), ("rectangleCollisionUtil", JV.null), ("gameTickTimeDelayHelper", JV.null), ("gdNodeStatsFactory", JV.null), ("stringBuilder", JV.null), ("gdNodes", JV.null), ("gdUtil", JV.null), ("gameGlobals", JV.null), ("gdExtensionGDNodes", JV.null), ("gdGlobalsSpecialAnimation", JV.null), ("globals", JV.null), ("builder", JV.null), ("touchMotionGestureFactory", JV.null), ("clear", (JV.bool false))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_2", #["MyCanvas", "AllBinaryGameLayerManager"], true, m_getInstance_2), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("processMotionEvents_0", #[], false, m_processMotionEvents_0), 
        ("process_0", #[], false, m_process_0), 
        ("paint_3", #["Graphics", "int", "int"], false, m_paint_3), 
        ("textObjectText1_2", #["int", "int"], false, m_textObjectText1_2), 
        ("textObjectText2_2", #["int", "int"], false, m_textObjectText2_2), 
        ("textObjectText4_2", #["int", "int"], false, m_textObjectText4_2), 
        ("textObjectText5_2", #["int", "int"], false, m_textObjectText5_2), 
        ("open_0", #[], false, m_open_0), 
        ("close_0", #[], false, m_close_0), 
        ("reinitInstances_0", #[], false, m_reinitInstances_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("getGlobals_0", #[], false, m_getGlobals_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimation


</xsl:text>
</xsl:template>
</xsl:stylesheet>
