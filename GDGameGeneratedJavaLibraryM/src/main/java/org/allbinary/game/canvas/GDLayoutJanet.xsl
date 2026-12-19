<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#layoutName=Phase1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDExtensionGDNodes/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance_0" args))
(defn- GDFormInputProcessor/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/form/GDFormInputProcessor" "jm_getInstance_0" args))
(defn- GDNodeUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeUtil" "jm_getInstance_0" args))
(defn- GDUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance_0" args))
(defn- GDNodeStatsFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance_0" args))
(defn- PointFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance_0" args))
(defn- Rectangle/jnew_3 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- BasicColorFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance_0" args))
(defn- BasicColorSetUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorSetUtil" "jm_getInstance_0" args))
(defn- TouchMotionGestureFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance_0" args))
(defn- BasicMotionGesturesHandler/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" "jm_getInstance_0" args))
(defn- MovedMotionGesturesHandler/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler" "jm_getInstance_0" args))
(defn- ScrolledMotionGesturesHandler/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler" "jm_getInstance_0" args))
(defn- RectangleCollisionUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance_0" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance_0" args))
(defn- NullUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance_0" args))
(defn- ArrayUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance_0" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./GDSpecialAnimation :as GDSpecialAnimation)
(defn- ABToGBUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "./ABToGBUtil" "jm_getInstance_0" args))
(defn- GDGameGlobals/jm_getInstance_0 [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance_0" args))
(defn- GDGlobalsSpecialAnimation/jm_getInstance_0 [&amp; args] (JR/call jfile "./GDGlobalsSpecialAnimation" "jm_getInstance_0" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" "jm_getInstanceOrCreate" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder/jnew_0 [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" "jnew_0" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance_0" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" "jm_getInstanceOrCreate" args))

#Layout name=Phase1
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance_2 nil)
(var jm_getInstance_0 nil)
(var jm_processMotionEvents nil)
(var jm_process nil)
(var jm_paint nil)
(var jm_textObjectText5 nil)
(var jm_textObjectText6 nil)
(var jm_textObjectText7 nil)
(var jm_textObjectText8 nil)
(var jm_open nil)
(var jm_close nil)
(var jm_reinitInstances nil)
(var jm_reset nil)
(var jm_getGlobals nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance_0) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance_2 (fn jm_getInstance_2 [_abCanvas _allBinaryGameLayerManager]
        (var _abToGBUtil (ABToGBUtil/jm_getInstance_0))
        (set (_abToGBUtil :f_abCanvas) _abCanvas)
        (set (_abToGBUtil :f_allBinaryGameLayerManager) _allBinaryGameLayerManager)
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance_0) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0)))
            (do
            (var _myInstance (jstatic_instance))
            (JR/invoke _myInstance :jm_reinitInstances)))
        (jstatic_instance)))
    
(set jm_getInstance_0 (fn jm_getInstance_0 []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation" :f_nullUtil nil :f_arrayUtil nil :f_pointFactory nil :f_rectangleCollisionUtil nil :f_gameTickTimeDelayHelper nil :f_gdNodeStatsFactory nil :f_stringBuilder nil :f_gdNodes nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_gdGlobalsSpecialAnimation nil :f_globals nil :f_builder nil :f_touchMotionGestureFactory nil :f_clear false} jproto))
    (JR/initReceiver this GDSpecialAnimation/jproto GDSpecialAnimation/jnew_0)
    (put this :f_nullUtil (NullUtil/jm_getInstance_0))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance_0))
    (put this :f_pointFactory (PointFactory/jm_getInstance_0))
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance_0))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance_0))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance_0))
    (put this :f_stringBuilder (StringMaker/jnew_0))
    (put this :f_gdNodes (JR/invoke (GDNodeUtil/jm_getInstance_0) :jm_getOrCreateInstance 0))
    (put this :f_gdUtil (GDUtil/jm_getInstance_0))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance_0))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance_0))
    (put this :f_gdGlobalsSpecialAnimation (GDGlobalsSpecialAnimation/jm_getInstance_0))
    
    
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance_0))
    (put this :f_clear false)
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance_0) :f_scale))
        (var _scaleLayout 1)
        (var _scaleTouchButtons 1.0)
        (JR/invoke (this :f_gdNodeStatsFactory) :jm_reset)
        (set (this :f_globals) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstanceOrCreate))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/jm_getInstanceOrCreate)
        (set (this :f_builder) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder/jnew_0))
        (JR/invoke (this :f_gdNodeStatsFactory) :jm_log (this :f_stringBuilder) this)
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR))
    this))
    
(set jm_processMotionEvents (fn jm_processMotionEvents [this]
        (var _motionEventList (((this :f_globals) :f_motionEventListOfList) ((this :f_globals) :f_processingMotionEventListIndex)))
        (var _motionEventSize (JR/invoke _motionEventList :jm_size))
        (var _motionGestureEvent nil)
        (var _motionGestureInput nil)
        (var _pressedAlready false)
        (do
            (var _index 0)
            (var jbreak false)
            (while (and (not jbreak) (&lt; _index _motionEventSize))
                (while true
            (set _motionGestureEvent (JR/invoke _motionEventList :jm_get _index))
            (set _motionGestureInput (JR/invoke _motionGestureEvent :jm_getMotionGesture))
            (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_PRESSED))
                (do
                (set ((this :f_globals) :f_lastMotionGestureInput) _motionGestureInput)
                (set _pressedAlready true))
                (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                (do
                (if _pressedAlready
                    (do
                    (set _motionEventSize _index)
                    (do (set jbreak true) (break))))
                (set ((this :f_globals) :f_lastMotionGestureInput) _motionGestureInput))))
            (JR/invoke ((this :f_globals) :f_lastPointGDNode) :jm_processMotion _motionGestureEvent ((this :f_globals) :f_lastMotionGestureInput))
            (JR/invoke ((this :f_globals) :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>) :jm_processMotion _motionGestureEvent ((this :f_globals) :f_lastMotionGestureInput))
            (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                (do
                (JR/invoke ((this :f_globals) :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>) :jm_processReleased))) (break))
                (unless jbreak (set _index (JR/i32 (+ _index 1))))))
        (do
            (var _index 0)
            (while (&lt; _index _motionEventSize)
                (do
            (JR/invoke _motionEventList :jm_removeAt 0))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _scrollingMotionEventList (((this :f_globals) :f_scrollingMotionEventListOfList) ((this :f_globals) :f_processingMotionEventListIndex)))
        (set _motionEventSize (JR/invoke _scrollingMotionEventList :jm_size))
        (set _pressedAlready false)
        (do
            (var _index 0)
            (var jbreak false)
            (while (and (not jbreak) (&lt; _index _motionEventSize))
                (while true
            (set _motionGestureEvent (JR/invoke _scrollingMotionEventList :jm_get _index))
            (set _motionGestureInput (JR/invoke _motionGestureEvent :jm_getMotionGesture))
            (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_PRESSED))
                (do
                (set ((this :f_globals) :f_lastMotionGestureInput) _motionGestureInput)
                (set _pressedAlready true))
                (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                (do
                (if _pressedAlready
                    (do
                    (set _motionEventSize _index)
                    (do (set jbreak true) (break))))
                (set ((this :f_globals) :f_lastScrollingMotionGestureInput) _motionGestureInput)))) (break))
                (unless jbreak (set _index (JR/i32 (+ _index 1))))))
        (do
            (var _index 0)
            (while (&lt; _index _motionEventSize)
                (do
            (JR/invoke _scrollingMotionEventList :jm_removeAt 0))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_process (fn jm_process [this]
        (try
            (do
            (JR/invoke ((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :jm_loop)
            (if (= ((this :f_globals) :f_processingMotionEventListIndex) 0)
                (do
                (set ((this :f_globals) :f_processingMotionEventListIndex) 1)
                (set ((this :f_globals) :f_inUseMotionEventListIndex) 0))
                (do
                (set ((this :f_globals) :f_processingMotionEventListIndex) 0)
                (set ((this :f_globals) :f_inUseMotionEventListIndex) 1)))
            (if (= ((this :f_globals) :f_processingScrollingMotionEventListIndex) 0)
                (do
                (set ((this :f_globals) :f_processingScrollingMotionEventListIndex) 1)
                (set ((this :f_globals) :f_inUseScrollingMotionEventListIndex) 0))
                (do
                (set ((this :f_globals) :f_processingScrollingMotionEventListIndex) 0)
                (set ((this :f_globals) :f_inUseScrollingMotionEventListIndex) 1)))
            (JR/invoke this :jm_processMotionEvents)
            (JR/invoke (this :f_gdNodes) :jm_process)
            (JR/invoke (this :f_gdGlobalsSpecialAnimation) :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[3]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[201]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[203]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[213]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[224]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[361]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[371]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[381]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[391]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[401]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[411]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[412]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[463]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[464]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[472]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[480]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[497]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[498]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[521]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[540]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[555]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[565]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[566]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[580]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[599]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[600]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[613]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[627]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[650]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[651]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[661]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[662]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[667]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[669]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[677]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[678]),2)) - 65536"/><xsl:text>)) :jm_process)
            (var _size 0)
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (var _removeList (BasicArrayListD/jnew_0))
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) :jm_size))
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (if (JR/invoke ((this :f_globals) :f_destroyOutsideBehavior) :jm_process ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) _index ((this :f_globals) :f_graphics))
                        (do
                        (JR/invoke _removeList :jm_add (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) :jm_get _index)))))
                        (do (set _index (JR/i32 (+ _index 1))))))
                (var _gdGameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index (JR/invoke _removeList :jm_size))
                        (do
                    (set _gdGameLayer (JR/invoke _removeList :jm_get _index))
                    (JR/invoke _gdGameLayer :jm_setDestroyed true))
                        (do (set _index (JR/i32 (+ _index 1))))))
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (var _removeList (BasicArrayListD/jnew_0))
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList) :jm_size))
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (if (JR/invoke ((this :f_globals) :f_destroyOutsideBehavior) :jm_process ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList) _index ((this :f_globals) :f_graphics))
                        (do
                        (JR/invoke _removeList :jm_add (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList) :jm_get _index)))))
                        (do (set _index (JR/i32 (+ _index 1))))))
                (var _gdGameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index (JR/invoke _removeList :jm_size))
                        (do
                    (set _gdGameLayer (JR/invoke _removeList :jm_get _index))
                    (JR/invoke _gdGameLayer :jm_setDestroyed true))
                        (do (set _index (JR/i32 (+ _index 1))))))
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (set (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_lastStartTime) ((this :f_gameTickTimeDelayHelper) :f_startTime)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_PROCESS) _e))))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
        (var _basicColorUtil (BasicColorSetUtil/jm_getInstance_0))
        (JR/invoke _basicColorUtil :jm_setBasicColorP3 _graphics ((BasicColorFactory/jm_getInstance_0) :f_RED) (JR/invoke ((BasicColorFactory/jm_getInstance_0) :f_RED) :jm_intValue))
        (JR/invoke this :jm_textObjectText5 _x _y)
        (JR/invoke this :jm_textObjectText6 _x _y)
        (JR/invoke this :jm_textObjectText7 _x _y)
        (JR/invoke this :jm_textObjectText8 _x _y)))
    
(set jm_textObjectText5 (fn jm_textObjectText5 [this _x _y]
        (var _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList) :jm_size))
        (if (not= _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Size 0)
            (do
            (var _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList) :jm_get 0))
            (var _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject (_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayer :f_gdObject))
            (var _</xsl:text><xsl:value-of select="$name13"/><xsl:text>X (JR/add _x (_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject :f_xP) true))
            (var _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Y (JR/add _y (_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject :f_yP) true))
            (var _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY _</xsl:text><xsl:value-of select="$name13"/><xsl:text>X _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Y) (JR/invoke _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject :jm_Width ((this :f_globals) :f_graphics)) (JR/invoke _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDobject :jm_Height ((this :f_globals) :f_graphics))))
            (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList) :jm_add _</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle)))))
    
(set jm_textObjectText6 (fn jm_textObjectText6 [this _x _y]
        (var _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList) :jm_size))
        (if (not= _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Size 0)
            (do
            (var _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList) :jm_get 0))
            (var _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject (_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer :f_gdObject))
            (var _</xsl:text><xsl:value-of select="$name10"/><xsl:text>X (JR/add _x (_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject :f_xP) true))
            (var _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Y (JR/add _y (_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject :f_yP) true))
            (var _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY _</xsl:text><xsl:value-of select="$name10"/><xsl:text>X _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Y) (JR/invoke _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject :jm_Width ((this :f_globals) :f_graphics)) (JR/invoke _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject :jm_Height ((this :f_globals) :f_graphics))))
            (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList) :jm_add _</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle)))))
    
(set jm_textObjectText7 (fn jm_textObjectText7 [this _x _y]
        (var _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList) :jm_size))
        (if (not= _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Size 0)
            (do
            (var _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList) :jm_get 0))
            (var _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject (_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayer :f_gdObject))
            (var _</xsl:text><xsl:value-of select="$name9"/><xsl:text>X (JR/add _x (_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject :f_xP) true))
            (var _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Y (JR/add _y (_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject :f_yP) true))
            (var _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY _</xsl:text><xsl:value-of select="$name9"/><xsl:text>X _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Y) (JR/invoke _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject :jm_Width ((this :f_globals) :f_graphics)) (JR/invoke _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDobject :jm_Height ((this :f_globals) :f_graphics))))
            (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList) :jm_add _</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle)))))
    
(set jm_textObjectText8 (fn jm_textObjectText8 [this _x _y]
        (var _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList) :jm_size))
        (if (not= _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Size 0)
            (do
            (var _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList) :jm_get 0))
            (var _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject (_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer :f_gdObject))
            (var _</xsl:text><xsl:value-of select="$name14"/><xsl:text>X (JR/add _x (_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject :f_xP) true))
            (var _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Y (JR/add _y (_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject :f_yP) true))
            (var _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY _</xsl:text><xsl:value-of select="$name14"/><xsl:text>X _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Y) (JR/invoke _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject :jm_Width ((this :f_globals) :f_graphics)) (JR/invoke _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject :jm_Height ((this :f_globals) :f_graphics))))
            (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList) :jm_add _</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle)))))
    
(set jm_open (fn jm_open [this]
        (JR/invoke (BasicMotionGesturesHandler/jm_getInstance_0) :jm_addListenerInterface ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (MovedMotionGesturesHandler/jm_getInstance_0) :jm_addListenerInterface ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (ScrolledMotionGesturesHandler/jm_getInstance_0) :jm_addListenerInterface ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (GDFormInputProcessor/jm_getInstance_0) :jm_open)))
    
(set jm_close (fn jm_close [this]
        (JR/invoke (GDFormInputProcessor/jm_getInstance_0) :jm_close)
        (JR/invoke (MovedMotionGesturesHandler/jm_getInstance_0) :jm_removeListener ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (BasicMotionGesturesHandler/jm_getInstance_0) :jm_removeListener ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (ScrolledMotionGesturesHandler/jm_getInstance_0) :jm_removeListener ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (var _motionEventListOfList ((this :f_globals) :f_motionEventListOfList))
        (var _size (length _motionEventListOfList))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (var _motionEventList (_motionEventListOfList _index))
            (JR/invoke _motionEventList :jm_clear))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set ((this :f_globals) :f_lastMotionGestureInput) ((this :f_touchMotionGestureFactory) :f_NO_MOTION))))
    
(set jm_reinitInstances (fn jm_reinitInstances [this]
    (label jreturn
        (if (not (this :f_clear))
            (do
            (return jreturn)))
        (JR/invoke (this :f_globals) :jm_reset)
        (var _abToGBUtil (ABToGBUtil/jm_getInstance_0))
        (var _allBinaryGameLayerManager (_abToGBUtil :f_allBinaryGameLayerManager))
        (var _size 0)
        (var _gameLayer nil)
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList))
        (JR/invoke (this :f_builder) :jm_build)
        (JR/invoke (this :f_logUtil) :jm_putF "This layout should not be the highscore layout" this ((this :f_commonStrings) :f_PROCESS))
        (set ((this :f_globals) :f_highscoreSubmissionComplete) false)
        (set (this :f_clear) false))))
    
(set jm_reset (fn jm_reset [this]
        (set (this :f_clear) true)
        (JR/invoke (GDFormInputProcessor/jm_getInstance_0) :jm_reset)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke (this :f_gdNodes) :jm_clear)))
    
(set jm_getGlobals (fn jm_getGlobals [this]
        (this :f_globals)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation" :java-interfaces [] :jm_processMotionEvents jm_processMotionEvents :jm_processMotionEvents_0 jm_processMotionEvents :jm_process jm_process :jm_process_0 jm_process :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint :jm_textObjectText5 jm_textObjectText5 :jm_textObjectText5_2 jm_textObjectText5 :jm_textObjectText6 jm_textObjectText6 :jm_textObjectText6_2 jm_textObjectText6 :jm_textObjectText7 jm_textObjectText7 :jm_textObjectText7_2 jm_textObjectText7 :jm_textObjectText8 jm_textObjectText8 :jm_textObjectText8_2 jm_textObjectText8 :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_reinitInstances jm_reinitInstances :jm_reinitInstances_0 jm_reinitInstances :jm_reset jm_reset :jm_reset_0 jm_reset :jm_getGlobals jm_getGlobals :jm_getGlobals_0 jm_getGlobals} GDSpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>#layoutName=</xsl:text><xsl:value-of select="$name1"/><xsl:text>
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDExtensionGDNodes/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance_0" args))
(defn- GDFormInputProcessor/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/form/GDFormInputProcessor" "jm_getInstance_0" args))
(defn- GDNodeUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeUtil" "jm_getInstance_0" args))
(defn- GDUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance_0" args))
(defn- GDNodeStatsFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance_0" args))
(defn- PointFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance_0" args))
(defn- Rectangle/jnew_3 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- BasicColorFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance_0" args))
(defn- BasicColorSetUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorSetUtil" "jm_getInstance_0" args))
(defn- TouchMotionGestureFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" "jm_getInstance_0" args))
(defn- BasicMotionGesturesHandler/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" "jm_getInstance_0" args))
(defn- MovedMotionGesturesHandler/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler" "jm_getInstance_0" args))
(defn- ScrolledMotionGesturesHandler/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler" "jm_getInstance_0" args))
(defn- RectangleCollisionUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/math/RectangleCollisionUtil" "jm_getInstance_0" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance_0" args))
(defn- NullUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance_0" args))
(defn- ArrayUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/ArrayUtil" "jm_getInstance_0" args))
(defn- GDConfig/jm_getInstance_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance_0" args))
(import ./GDSpecialAnimation :as GDSpecialAnimation)
(defn- ABToGBUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "./ABToGBUtil" "jm_getInstance_0" args))
(defn- GDGameGlobals/jm_getInstance_0 [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance_0" args))
(defn- GDGlobalsSpecialAnimation/jm_getInstance_0 [&amp; args] (JR/call jfile "./GDGlobalsSpecialAnimation" "jm_getInstance_0" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" "jm_getInstanceOrCreate" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder/jnew_0 [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder" "jnew_0" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance_0 [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance_0" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/jm_getInstanceOrCreate [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory" "jm_getInstanceOrCreate" args))

#Layout name=</xsl:text><xsl:value-of select="$name1"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance_2 nil)
(var jm_getInstance_0 nil)
(var jm_processMotionEvents nil)
(var jm_process nil)
(var jm_paint nil)
(var jm_textObjectText1 nil)
(var jm_textObjectText2 nil)
(var jm_textObjectText4 nil)
(var jm_textObjectText5 nil)
(var jm_open nil)
(var jm_close nil)
(var jm_reinitInstances nil)
(var jm_reset nil)
(var jm_getGlobals nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance_0) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance_2 (fn jm_getInstance_2 [_abCanvas _allBinaryGameLayerManager]
        (var _abToGBUtil (ABToGBUtil/jm_getInstance_0))
        (set (_abToGBUtil :f_abCanvas) _abCanvas)
        (set (_abToGBUtil :f_allBinaryGameLayerManager) _allBinaryGameLayerManager)
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance_0) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0)))
            (do
            (var _myInstance (jstatic_instance))
            (JR/invoke _myInstance :jm_reinitInstances)))
        (jstatic_instance)))
    
(set jm_getInstance_0 (fn jm_getInstance_0 []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation" :f_nullUtil nil :f_arrayUtil nil :f_pointFactory nil :f_rectangleCollisionUtil nil :f_gameTickTimeDelayHelper nil :f_gdNodeStatsFactory nil :f_stringBuilder nil :f_gdNodes nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_gdGlobalsSpecialAnimation nil :f_globals nil :f_builder nil :f_touchMotionGestureFactory nil :f_clear false} jproto))
    (JR/initReceiver this GDSpecialAnimation/jproto GDSpecialAnimation/jnew_0)
    (put this :f_nullUtil (NullUtil/jm_getInstance_0))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance_0))
    (put this :f_pointFactory (PointFactory/jm_getInstance_0))
    (put this :f_rectangleCollisionUtil (RectangleCollisionUtil/jm_getInstance_0))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance_0))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance_0))
    (put this :f_stringBuilder (StringMaker/jnew_0))
    (put this :f_gdNodes (JR/invoke (GDNodeUtil/jm_getInstance_0) :jm_getOrCreateInstance 1))
    (put this :f_gdUtil (GDUtil/jm_getInstance_0))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance_0))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance_0))
    (put this :f_gdGlobalsSpecialAnimation (GDGlobalsSpecialAnimation/jm_getInstance_0))
    
    
    (put this :f_touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance_0))
    (put this :f_clear false)
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (var _scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance_0) :f_scale))
        (var _scaleLayout 1)
        (var _scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance_0) :jm_getGameScale 1.0 1.0 1.0))
        (JR/invoke (this :f_gdNodeStatsFactory) :jm_reset)
        (set (this :f_globals) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstanceOrCreate))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory/jm_getInstanceOrCreate)
        (set (this :f_builder) (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder/jnew_0))
        (JR/invoke (this :f_gdNodeStatsFactory) :jm_log (this :f_stringBuilder) this)
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR))
    this))
    
(set jm_processMotionEvents (fn jm_processMotionEvents [this]
        (var _motionEventList (((this :f_globals) :f_motionEventListOfList) ((this :f_globals) :f_processingMotionEventListIndex)))
        (var _motionEventSize (JR/invoke _motionEventList :jm_size))
        (var _motionGestureEvent nil)
        (var _motionGestureInput nil)
        (var _pressedAlready false)
        (do
            (var _index 0)
            (var jbreak false)
            (while (and (not jbreak) (&lt; _index _motionEventSize))
                (while true
            (set _motionGestureEvent (JR/invoke _motionEventList :jm_get _index))
            (set _motionGestureInput (JR/invoke _motionGestureEvent :jm_getMotionGesture))
            (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_PRESSED))
                (do
                (set ((this :f_globals) :f_lastMotionGestureInput) _motionGestureInput)
                (set _pressedAlready true))
                (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                (do
                (if _pressedAlready
                    (do
                    (set _motionEventSize _index)
                    (do (set jbreak true) (break))))
                (set ((this :f_globals) :f_lastMotionGestureInput) _motionGestureInput))))
            (JR/invoke ((this :f_globals) :f_lastPointGDNode) :jm_processMotion _motionGestureEvent ((this :f_globals) :f_lastMotionGestureInput))
            (JR/invoke ((this :f_globals) :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>) :jm_processMotion _motionGestureEvent ((this :f_globals) :f_lastMotionGestureInput))
            (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                (do
                (JR/invoke ((this :f_globals) :f_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>) :jm_processReleased))) (break))
                (unless jbreak (set _index (JR/i32 (+ _index 1))))))
        (do
            (var _index 0)
            (while (&lt; _index _motionEventSize)
                (do
            (JR/invoke _motionEventList :jm_removeAt 0))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _scrollingMotionEventList (((this :f_globals) :f_scrollingMotionEventListOfList) ((this :f_globals) :f_processingMotionEventListIndex)))
        (set _motionEventSize (JR/invoke _scrollingMotionEventList :jm_size))
        (set _pressedAlready false)
        (do
            (var _index 0)
            (var jbreak false)
            (while (and (not jbreak) (&lt; _index _motionEventSize))
                (while true
            (set _motionGestureEvent (JR/invoke _scrollingMotionEventList :jm_get _index))
            (set _motionGestureInput (JR/invoke _motionGestureEvent :jm_getMotionGesture))
            (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_PRESSED))
                (do
                (set ((this :f_globals) :f_lastMotionGestureInput) _motionGestureInput)
                (set _pressedAlready true))
                (if (= _motionGestureInput ((this :f_touchMotionGestureFactory) :f_RELEASED))
                (do
                (if _pressedAlready
                    (do
                    (set _motionEventSize _index)
                    (do (set jbreak true) (break))))
                (set ((this :f_globals) :f_lastScrollingMotionGestureInput) _motionGestureInput)))) (break))
                (unless jbreak (set _index (JR/i32 (+ _index 1))))))
        (do
            (var _index 0)
            (while (&lt; _index _motionEventSize)
                (do
            (JR/invoke _scrollingMotionEventList :jm_removeAt 0))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_process (fn jm_process [this]
        (try
            (do
            (JR/invoke ((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :jm_loop)
            (if (= ((this :f_globals) :f_processingMotionEventListIndex) 0)
                (do
                (set ((this :f_globals) :f_processingMotionEventListIndex) 1)
                (set ((this :f_globals) :f_inUseMotionEventListIndex) 0))
                (do
                (set ((this :f_globals) :f_processingMotionEventListIndex) 0)
                (set ((this :f_globals) :f_inUseMotionEventListIndex) 1)))
            (if (= ((this :f_globals) :f_processingScrollingMotionEventListIndex) 0)
                (do
                (set ((this :f_globals) :f_processingScrollingMotionEventListIndex) 1)
                (set ((this :f_globals) :f_inUseScrollingMotionEventListIndex) 0))
                (do
                (set ((this :f_globals) :f_processingScrollingMotionEventListIndex) 0)
                (set ((this :f_globals) :f_inUseScrollingMotionEventListIndex) 1)))
            (JR/invoke this :jm_processMotionEvents)
            (JR/invoke (this :f_gdNodes) :jm_process)
            (JR/invoke (this :f_gdGlobalsSpecialAnimation) :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[710]),2)) - 65536"/><xsl:text>)) :jm_process)
            (JR/invoke (((this :f_gameGlobals) :f_nodeArray) ((this :f_gameGlobals) :f_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[716]),2)) - 65536"/><xsl:text>)) :jm_process)
            (var _size 0)
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (if (not= (((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :f_objectArray) ((this :f_nullUtil) :f_NULL_OBJECT_ARRAY))
                (do
                (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :jm_size))
                (var _gameLayer nil)
                (do
                    (var _index 0)
                    (while (&lt; _index _size)
                        (do
                    (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :jm_get _index))
                    (JR/invoke _gameLayer :jm_process (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta))
                    (JR/invoke _gameLayer :jm_animate (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_timeDelta)))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (set (((this :f_gdUtil) :f_globalsGameTickTimeDelayHelper) :f_lastStartTime) ((this :f_gameTickTimeDelayHelper) :f_startTime)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_PROCESS) _e))))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
        (var _basicColorUtil (BasicColorSetUtil/jm_getInstance_0))
        (JR/invoke _basicColorUtil :jm_setBasicColorP3 _graphics ((BasicColorFactory/jm_getInstance_0) :f_RED) (JR/invoke ((BasicColorFactory/jm_getInstance_0) :f_RED) :jm_intValue))
        (JR/invoke this :jm_textObjectText1 _x _y)
        (JR/invoke this :jm_textObjectText2 _x _y)
        (JR/invoke this :jm_textObjectText4 _x _y)
        (JR/invoke this :jm_textObjectText5 _x _y)))
    
(set jm_textObjectText1 (fn jm_textObjectText1 [this _x _y]
        (var _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList) :jm_size))
        (if (not= _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Size 0)
            (do
            (var _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :jm_get 0))
            (var _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject (_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayer :f_gdObject))
            (var _</xsl:text><xsl:value-of select="$name1"/><xsl:text>X (JR/add _x (_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject :f_xP) true))
            (var _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Y (JR/add _y (_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject :f_yP) true))
            (var _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY _</xsl:text><xsl:value-of select="$name1"/><xsl:text>X _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Y) (JR/invoke _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject :jm_Width ((this :f_globals) :f_graphics)) (JR/invoke _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDobject :jm_Height ((this :f_globals) :f_graphics))))
            (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList) :jm_add _</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle)))))
    
(set jm_textObjectText2 (fn jm_textObjectText2 [this _x _y]
        (var _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList) :jm_size))
        (if (not= _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Size 0)
            (do
            (var _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :jm_get 0))
            (var _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject (_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer :f_gdObject))
            (var _</xsl:text><xsl:value-of select="$name3"/><xsl:text>X (JR/add _x (_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject :f_xP) true))
            (var _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Y (JR/add _y (_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject :f_yP) true))
            (var _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY _</xsl:text><xsl:value-of select="$name3"/><xsl:text>X _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Y) (JR/invoke _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject :jm_Width ((this :f_globals) :f_graphics)) (JR/invoke _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject :jm_Height ((this :f_globals) :f_graphics))))
            (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList) :jm_add _</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle)))))
    
(set jm_textObjectText4 (fn jm_textObjectText4 [this _x _y]
        (var _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList) :jm_size))
        (if (not= _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Size 0)
            (do
            (var _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :jm_get 0))
            (var _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject (_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer :f_gdObject))
            (var _</xsl:text><xsl:value-of select="$name2"/><xsl:text>X (JR/add _x (_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject :f_xP) true))
            (var _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Y (JR/add _y (_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject :f_yP) true))
            (var _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY _</xsl:text><xsl:value-of select="$name2"/><xsl:text>X _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Y) (JR/invoke _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject :jm_Width ((this :f_globals) :f_graphics)) (JR/invoke _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject :jm_Height ((this :f_globals) :f_graphics))))
            (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList) :jm_add _</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle)))))
    
(set jm_textObjectText5 (fn jm_textObjectText5 [this _x _y]
        (var _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList) :jm_size))
        (if (not= _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Size 0)
            (do
            (var _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :jm_get 0))
            (var _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject (_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer :f_gdObject))
            (var _</xsl:text><xsl:value-of select="$name4"/><xsl:text>X (JR/add _x (_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject :f_xP) true))
            (var _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Y (JR/add _y (_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject :f_yP) true))
            (var _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY _</xsl:text><xsl:value-of select="$name4"/><xsl:text>X _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Y) (JR/invoke _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject :jm_Width ((this :f_globals) :f_graphics)) (JR/invoke _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject :jm_Height ((this :f_globals) :f_graphics))))
            (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList) :jm_add _</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle)))))
    
(set jm_open (fn jm_open [this]
        (JR/invoke (BasicMotionGesturesHandler/jm_getInstance_0) :jm_addListenerInterface ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (MovedMotionGesturesHandler/jm_getInstance_0) :jm_addListenerInterface ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (ScrolledMotionGesturesHandler/jm_getInstance_0) :jm_addListenerInterface ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (GDFormInputProcessor/jm_getInstance_0) :jm_open)))
    
(set jm_close (fn jm_close [this]
        (JR/invoke (GDFormInputProcessor/jm_getInstance_0) :jm_close)
        (JR/invoke (MovedMotionGesturesHandler/jm_getInstance_0) :jm_removeListener ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (BasicMotionGesturesHandler/jm_getInstance_0) :jm_removeListener ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (JR/invoke (ScrolledMotionGesturesHandler/jm_getInstance_0) :jm_removeListener ((this :f_globals) :f_eventListenerInterfaceLastPoint))
        (var _motionEventListOfList ((this :f_globals) :f_motionEventListOfList))
        (var _size (length _motionEventListOfList))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (var _motionEventList (_motionEventListOfList _index))
            (JR/invoke _motionEventList :jm_clear))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set ((this :f_globals) :f_lastMotionGestureInput) ((this :f_touchMotionGestureFactory) :f_NO_MOTION))))
    
(set jm_reinitInstances (fn jm_reinitInstances [this]
    (label jreturn
        (if (not (this :f_clear))
            (do
            (return jreturn)))
        (JR/invoke (this :f_globals) :jm_reset)
        (var _abToGBUtil (ABToGBUtil/jm_getInstance_0))
        (var _allBinaryGameLayerManager (_abToGBUtil :f_allBinaryGameLayerManager))
        (var _size 0)
        (var _gameLayer nil)
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList))
        (set _size (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList) :jm_size))
        (do
            (var _index 0)
            (while (&lt; _index _size)
                (do
            (set _gameLayer (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList) :jm_get _index))
            (JR/invoke (JR/invoke (JR/invoke _gameLayer :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_add _gameLayer)
            (JR/invoke (_gameLayer :f_gdObject) :jm_reset)
            (JR/invoke _gameLayer :jm_setAllBinaryGameLayerManager _allBinaryGameLayerManager)
            (JR/invoke _allBinaryGameLayerManager :jm_insert _gameLayer))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :jm_addAllList ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList))
        (JR/invoke (this :f_builder) :jm_build)
        (JR/invoke (this :f_logUtil) :jm_putF "This layout should not be the highscore layout" this ((this :f_commonStrings) :f_PROCESS))
        (set ((this :f_globals) :f_highscoreSubmissionComplete) false)
        (set (this :f_clear) false))))
    
(set jm_reset (fn jm_reset [this]
        (set (this :f_clear) true)
        (JR/invoke (GDFormInputProcessor/jm_getInstance_0) :jm_reset)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList) :jm_clear)
        (JR/invoke ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList) :jm_clear)
        (JR/invoke (this :f_gdNodes) :jm_clear)))
    
(set jm_getGlobals (fn jm_getGlobals [this]
        (this :f_globals)))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation" :java-interfaces [] :jm_processMotionEvents jm_processMotionEvents :jm_processMotionEvents_0 jm_processMotionEvents :jm_process jm_process :jm_process_0 jm_process :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint :jm_textObjectText1 jm_textObjectText1 :jm_textObjectText1_2 jm_textObjectText1 :jm_textObjectText2 jm_textObjectText2 :jm_textObjectText2_2 jm_textObjectText2 :jm_textObjectText4 jm_textObjectText4 :jm_textObjectText4_2 jm_textObjectText4 :jm_textObjectText5 jm_textObjectText5 :jm_textObjectText5_2 jm_textObjectText5 :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_reinitInstances jm_reinitInstances :jm_reinitInstances_0 jm_reinitInstances :jm_reset jm_reset :jm_reset_0 jm_reset :jm_getGlobals jm_getGlobals :jm_getGlobals_0 jm_getGlobals} GDSpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[2]/name"/>
<xsl:variable name="name2" select="$scene/objects[3]/name"/>
<xsl:variable name="name3" select="$scene/objects[4]/name"/>
<xsl:variable name="name4" select="$scene/objects[5]/name"/>
<xsl:variable name="name5" select="$scene/objects[6]/name"/>
<xsl:variable name="name6" select="$scene/objects[7]/name"/>
<xsl:variable name="name7" select="$scene/objects[8]/name"/>
<xsl:variable name="name8" select="$scene/objects[9]/name"/>
<xsl:variable name="name9" select="$scene/objects[10]/name"/>
<xsl:variable name="name10" select="$scene/objects[11]/name"/>
<xsl:variable name="name11" select="$scene/objects[12]/name"/>
<xsl:variable name="name12" select="$scene/objects[13]/name"/>
<xsl:variable name="name13" select="$scene/objects[14]/name"/>
<xsl:variable name="name14" select="$scene/objects[15]/name"/>
<xsl:variable name="name15" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
