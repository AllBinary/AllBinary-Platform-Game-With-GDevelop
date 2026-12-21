<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:template match="/"><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:choose>
<xsl:when test="$index = 0"><xsl:text>;;layoutName=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimation)

(JR/register 'GD0SpecialAnimation 'GDSpecialAnimation '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :rectangleCollisionUtil nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :stringBuilder nil)
  (JR/fdefault this :gdNodes nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :gdGlobalsSpecialAnimation nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :builder nil)
  (JR/fdefault this :touchMotionGestureFactory nil)
  (JR/fdefault this :clear false)
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :stringBuilder (StringMaker/jnew_0))
    (JR/fset this :gdNodes (JR/invoke (JR/scall 'GDNodeUtil :jm_getInstance_0) :jm_getOrCreateInstance_1 0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :gdGlobalsSpecialAnimation (JR/scall 'GDGlobalsSpecialAnimation :jm_getInstance_0))
    (JR/fset this :touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0))
    (JR/fset this :clear false)
  this)

    
(defn jm_getInstance_2 [p_abCanvas p_allBinaryGameLayerManager]
  (let [this nil l_abCanvas p_abCanvas l_allBinaryGameLayerManager p_allBinaryGameLayerManager l_abToGBUtil (volatile! nil) l_myInstance (volatile! nil)]
        (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
        (JR/fset @l_abToGBUtil :abCanvas l_abCanvas)
        (JR/fset @l_abToGBUtil :allBinaryGameLayerManager l_allBinaryGameLayerManager)
        (if (JR/eq (GD0SpecialAnimation/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0SpecialAnimation/jstatic_set_instance (GD0SpecialAnimation/jnew_0)))
            (do
            (vreset! l_myInstance (GD0SpecialAnimation/jstatic_instance))
            (JR/invoke @l_myInstance :jm_reinitInstances_0)))
        (GD0SpecialAnimation/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD0SpecialAnimation/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil)]
    (GDSpecialAnimation/jinit_0 this) (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons 1.0)
        (JR/invoke (JR/fget this :gdNodeStatsFactory) :jm_reset_0)
        (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstanceOrCreate_0))
        (JR/scall 'GD0GDObjectsFactory :jm_getInstanceOrCreate_0)
        (JR/fset this :builder (GD0SpecialAnimationBuilder/jnew_0))
        (JR/invoke (JR/fget this :gdNodeStatsFactory) :jm_log_2 (JR/fget this :stringBuilder) this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimation)] (jinit_0 o) o))

    
(defn jm_processMotionEvents_0 [this]
  (let [ l_motionEventList (volatile! nil) l_motionEventSize (volatile! nil) l_motionGestureEvent (volatile! nil) l_motionGestureInput (volatile! nil) l_pressedAlready (volatile! nil) l_index (volatile! nil) l_scrollingMotionEventList (volatile! nil)]
        (vreset! l_motionEventList (JR/aget* (JR/fget (JR/fget this :globals) :motionEventListOfList) (JR/fget (JR/fget this :globals) :processingMotionEventListIndex)))
        (vreset! l_motionEventSize (JR/invoke @l_motionEventList :jm_size_0))
        (vreset! l_motionGestureEvent nil)
        (vreset! l_motionGestureInput nil)
        (vreset! l_pressedAlready false)
        (do (vreset! l_index 0)
            (JR/jfor true false (&lt; @l_index @l_motionEventSize) (do (JR/vinc l_index 1 :int false))
            (vreset! l_motionGestureEvent (JR/invoke @l_motionEventList :jm_get_1 @l_index))
            (vreset! l_motionGestureInput (JR/invoke @l_motionGestureEvent :jm_getMotionGesture_0))
            (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :PRESSED))
                (do
                (JR/fset (JR/fget this :globals) :lastMotionGestureInput @l_motionGestureInput)
                (vreset! l_pressedAlready true))
                (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :RELEASED))
                (do
                (if @l_pressedAlready
                    (do
                    (vreset! l_motionEventSize @l_index)
                    (JR/jbreak)))
                (JR/fset (JR/fget this :globals) :lastMotionGestureInput @l_motionGestureInput))))
            (JR/invoke (JR/fget (JR/fget this :globals) :lastPointGDNode) :jm_processMotion_2 @l_motionGestureEvent (JR/fget (JR/fget this :globals) :lastMotionGestureInput))
            (JR/invoke (JR/fget (JR/fget this :globals) :mouseButtonGDNode_19564) :jm_processMotion_2 @l_motionGestureEvent (JR/fget (JR/fget this :globals) :lastMotionGestureInput))
            (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :RELEASED))
                (do
                (JR/invoke (JR/fget (JR/fget this :globals) :mouseButtonGDNode_19564) :jm_processReleased_0)))))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_motionEventSize) (do (JR/vinc l_index 1 :int false))
            (JR/invoke @l_motionEventList :jm_removeAt_1 0)))
        (vreset! l_scrollingMotionEventList (JR/aget* (JR/fget (JR/fget this :globals) :scrollingMotionEventListOfList) (JR/fget (JR/fget this :globals) :processingMotionEventListIndex)))
        (vreset! l_motionEventSize (JR/invoke @l_scrollingMotionEventList :jm_size_0))
        (vreset! l_pressedAlready false)
        (do (vreset! l_index 0)
            (JR/jfor true false (&lt; @l_index @l_motionEventSize) (do (JR/vinc l_index 1 :int false))
            (vreset! l_motionGestureEvent (JR/invoke @l_scrollingMotionEventList :jm_get_1 @l_index))
            (vreset! l_motionGestureInput (JR/invoke @l_motionGestureEvent :jm_getMotionGesture_0))
            (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :PRESSED))
                (do
                (JR/fset (JR/fget this :globals) :lastMotionGestureInput @l_motionGestureInput)
                (vreset! l_pressedAlready true))
                (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :RELEASED))
                (do
                (if @l_pressedAlready
                    (do
                    (vreset! l_motionEventSize @l_index)
                    (JR/jbreak)))
                (JR/fset (JR/fget this :globals) :lastScrollingMotionGestureInput @l_motionGestureInput))))))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_motionEventSize) (do (JR/vinc l_index 1 :int false))
            (JR/invoke @l_scrollingMotionEventList :jm_removeAt_1 0)))))

    
(defn jm_process_0 [this]
  (let [ l_size (volatile! nil) l_gameLayer (volatile! nil) l_index (volatile! nil) l_removeList (volatile! nil) l_gdGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (JR/invoke (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :jm_loop_0)
            (if (== (JR/fget (JR/fget this :globals) :processingMotionEventListIndex) 0)
                (do
                (JR/fset (JR/fget this :globals) :processingMotionEventListIndex 1)
                (JR/fset (JR/fget this :globals) :inUseMotionEventListIndex 0))
                (do
                (JR/fset (JR/fget this :globals) :processingMotionEventListIndex 0)
                (JR/fset (JR/fget this :globals) :inUseMotionEventListIndex 1)))
            (if (== (JR/fget (JR/fget this :globals) :processingScrollingMotionEventListIndex) 0)
                (do
                (JR/fset (JR/fget this :globals) :processingScrollingMotionEventListIndex 1)
                (JR/fset (JR/fget this :globals) :inUseScrollingMotionEventListIndex 0))
                (do
                (JR/fset (JR/fget this :globals) :processingScrollingMotionEventListIndex 0)
                (JR/fset (JR/fget this :globals) :inUseScrollingMotionEventListIndex 1)))
            (GD0SpecialAnimation/jm_processMotionEvents_0 this)</xsl:text>
<xsl:text>
            (JR/invoke (JR/fget this :gdNodes) :jm_process_0)
            (JR/invoke (JR/fget this :gdGlobalsSpecialAnimation) :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17091)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17114)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18188)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18241)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18301)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18375)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19236)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19296)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19356)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19416)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19476)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19536)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19559)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19883)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19906)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19968)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20030)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20121)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20144)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20258)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20354)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20432)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20497)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20520)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20603)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20699)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20722)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20805)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20877)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20991)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21014)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21072)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21095)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21119)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21172)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21241)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21267)) :jm_process_0)
            (vreset! l_size 0)
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :Invader1GDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :Invader1GDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Invader1GDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :Invader2GDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :Invader2GDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Invader2GDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :Invader3GDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :Invader3GDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Invader3GDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :ShipGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))</xsl:text>
<xsl:text>
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BulletGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_removeList (BasicArrayListD/jnew_0))
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BulletGDGameLayerList) :jm_size_0))
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (if (JR/invoke (JR/fget (JR/fget this :globals) :destroyOutsideBehavior) :jm_process_3 (JR/fget (JR/fget this :globals) :BulletGDGameLayerList) @l_index (JR/fget (JR/fget this :globals) :graphics))
                        (do
                        (JR/invoke @l_removeList :jm_add_1 (JR/invoke (JR/fget (JR/fget this :globals) :BulletGDGameLayerList) :jm_get_1 @l_index))))))
                (vreset! l_gdGameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index (JR/invoke @l_removeList :jm_size_0)) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gdGameLayer (JR/invoke @l_removeList :jm_get_1 @l_index))
                    (JR/invoke @l_gdGameLayer :jm_setDestroyed_1 true)))
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BulletGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BulletGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :LeftGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :RightGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :RightGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :RightGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :FireGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :FireGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :FireGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :UFOGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_removeList (BasicArrayListD/jnew_0))
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :UFOGDGameLayerList) :jm_size_0))
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (if (JR/invoke (JR/fget (JR/fget this :globals) :destroyOutsideBehavior) :jm_process_3 (JR/fget (JR/fget this :globals) :UFOGDGameLayerList) @l_index (JR/fget (JR/fget this :globals) :graphics))
                        (do
                        (JR/invoke @l_removeList :jm_add_1 (JR/invoke (JR/fget (JR/fget this :globals) :UFOGDGameLayerList) :jm_get_1 @l_index))))))
                (vreset! l_gdGameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index (JR/invoke @l_removeList :jm_size_0)) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gdGameLayer (JR/invoke @l_removeList :jm_get_1 @l_index))
                    (JR/invoke @l_gdGameLayer :jm_setDestroyed_1 true)))
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :UFOGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :UFOGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BombGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BombGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BombGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))</xsl:text>
<xsl:text>
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BaseGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BaseGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BaseGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (JR/fset (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :lastStartTime (JR/fget (JR/fget this :gameTickTimeDelayHelper) :startTime)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))))

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_basicColorUtil (volatile! nil)]
        (vreset! l_basicColorUtil (JR/scall 'BasicColorSetUtil :jm_getInstance_0))
        (JR/invoke @l_basicColorUtil :jm_setBasicColorP3_3 l_graphics (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) (JR/invoke (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) :jm_intValue_0))
        (GD0SpecialAnimation/jm_textObjectText5_2 this l_x l_y)
        (GD0SpecialAnimation/jm_textObjectText6_2 this l_x l_y)
        (GD0SpecialAnimation/jm_textObjectText7_2 this l_x l_y)
        (GD0SpecialAnimation/jm_textObjectText8_2 this l_x l_y)))
(JR/signature 'GD0SpecialAnimation :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)

    
(defn jm_textObjectText5_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_CountSize (volatile! nil) l_CountGDGameLayer (volatile! nil) l_CountGDobject (volatile! nil) l_CountX (volatile! nil) l_CountY (volatile! nil) l_CountRectangle (volatile! nil)]
        (vreset! l_CountSize (JR/invoke (JR/fget (JR/fget this :globals) :CountRectangleList) :jm_size_0))
        (if (not (== @l_CountSize 0))
            (do
            (vreset! l_CountGDGameLayer (JR/invoke (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :jm_get_1 0))
            (vreset! l_CountGDobject (JR/fget @l_CountGDGameLayer :gdObject))
            (vreset! l_CountX (unchecked-int (unchecked-add l_x (JR/fget @l_CountGDobject :xP))))
            (vreset! l_CountY (unchecked-int (unchecked-add l_y (JR/fget @l_CountGDobject :yP))))
            (vreset! l_CountRectangle (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 @l_CountX @l_CountY) (JR/invoke @l_CountGDobject :jm_Width_1 (JR/fget (JR/fget this :globals) :graphics)) (JR/invoke @l_CountGDobject :jm_Height_1 (JR/fget (JR/fget this :globals) :graphics))))
            (JR/invoke (JR/fget (JR/fget this :globals) :CountRectangleList) :jm_add_1 @l_CountRectangle)))))
(JR/signature 'GD0SpecialAnimation :jm_textObjectText5_2 "II" 'jm_textObjectText5_2)

    
(defn jm_textObjectText6_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_ScoreNUMSize (volatile! nil) l_ScoreNUMGDGameLayer (volatile! nil) l_ScoreNUMGDobject (volatile! nil) l_ScoreNUMX (volatile! nil) l_ScoreNUMY (volatile! nil) l_ScoreNUMRectangle (volatile! nil)]
        (vreset! l_ScoreNUMSize (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMRectangleList) :jm_size_0))
        (if (not (== @l_ScoreNUMSize 0))
            (do
            (vreset! l_ScoreNUMGDGameLayer (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :jm_get_1 0))
            (vreset! l_ScoreNUMGDobject (JR/fget @l_ScoreNUMGDGameLayer :gdObject))
            (vreset! l_ScoreNUMX (unchecked-int (unchecked-add l_x (JR/fget @l_ScoreNUMGDobject :xP))))
            (vreset! l_ScoreNUMY (unchecked-int (unchecked-add l_y (JR/fget @l_ScoreNUMGDobject :yP))))
            (vreset! l_ScoreNUMRectangle (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 @l_ScoreNUMX @l_ScoreNUMY) (JR/invoke @l_ScoreNUMGDobject :jm_Width_1 (JR/fget (JR/fget this :globals) :graphics)) (JR/invoke @l_ScoreNUMGDobject :jm_Height_1 (JR/fget (JR/fget this :globals) :graphics))))
            (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMRectangleList) :jm_add_1 @l_ScoreNUMRectangle)))))
(JR/signature 'GD0SpecialAnimation :jm_textObjectText6_2 "II" 'jm_textObjectText6_2)

    
(defn jm_textObjectText7_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_ScoreTEXTSize (volatile! nil) l_ScoreTEXTGDGameLayer (volatile! nil) l_ScoreTEXTGDobject (volatile! nil) l_ScoreTEXTX (volatile! nil) l_ScoreTEXTY (volatile! nil) l_ScoreTEXTRectangle (volatile! nil)]
        (vreset! l_ScoreTEXTSize (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTRectangleList) :jm_size_0))
        (if (not (== @l_ScoreTEXTSize 0))
            (do
            (vreset! l_ScoreTEXTGDGameLayer (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :jm_get_1 0))
            (vreset! l_ScoreTEXTGDobject (JR/fget @l_ScoreTEXTGDGameLayer :gdObject))
            (vreset! l_ScoreTEXTX (unchecked-int (unchecked-add l_x (JR/fget @l_ScoreTEXTGDobject :xP))))
            (vreset! l_ScoreTEXTY (unchecked-int (unchecked-add l_y (JR/fget @l_ScoreTEXTGDobject :yP))))
            (vreset! l_ScoreTEXTRectangle (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 @l_ScoreTEXTX @l_ScoreTEXTY) (JR/invoke @l_ScoreTEXTGDobject :jm_Width_1 (JR/fget (JR/fget this :globals) :graphics)) (JR/invoke @l_ScoreTEXTGDobject :jm_Height_1 (JR/fget (JR/fget this :globals) :graphics))))
            (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTRectangleList) :jm_add_1 @l_ScoreTEXTRectangle)))))
(JR/signature 'GD0SpecialAnimation :jm_textObjectText7_2 "II" 'jm_textObjectText7_2)

    
(defn jm_textObjectText8_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_BombTextNUMSize (volatile! nil) l_BombTextNUMGDGameLayer (volatile! nil) l_BombTextNUMGDobject (volatile! nil) l_BombTextNUMX (volatile! nil) l_BombTextNUMY (volatile! nil) l_BombTextNUMRectangle (volatile! nil)]
        (vreset! l_BombTextNUMSize (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMRectangleList) :jm_size_0))
        (if (not (== @l_BombTextNUMSize 0))
            (do
            (vreset! l_BombTextNUMGDGameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :jm_get_1 0))
            (vreset! l_BombTextNUMGDobject (JR/fget @l_BombTextNUMGDGameLayer :gdObject))
            (vreset! l_BombTextNUMX (unchecked-int (unchecked-add l_x (JR/fget @l_BombTextNUMGDobject :xP))))
            (vreset! l_BombTextNUMY (unchecked-int (unchecked-add l_y (JR/fget @l_BombTextNUMGDobject :yP))))
            (vreset! l_BombTextNUMRectangle (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 @l_BombTextNUMX @l_BombTextNUMY) (JR/invoke @l_BombTextNUMGDobject :jm_Width_1 (JR/fget (JR/fget this :globals) :graphics)) (JR/invoke @l_BombTextNUMGDobject :jm_Height_1 (JR/fget (JR/fget this :globals) :graphics))))
            (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMRectangleList) :jm_add_1 @l_BombTextNUMRectangle)))))
(JR/signature 'GD0SpecialAnimation :jm_textObjectText8_2 "II" 'jm_textObjectText8_2)

    
(defn jm_open_0 [this]
  (let []
        (JR/invoke (JR/scall 'BasicMotionGesturesHandler :jm_getInstance_0) :jm_addListenerInterface_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (JR/invoke (JR/scall 'MovedMotionGesturesHandler :jm_getInstance_0) :jm_addListenerInterface_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (JR/invoke (JR/scall 'ScrolledMotionGesturesHandler :jm_getInstance_0) :jm_addListenerInterface_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (JR/invoke (JR/scall 'GDFormInputProcessor :jm_getInstance_0) :jm_open_0)))

    
(defn jm_close_0 [this]
  (let [ l_motionEventListOfList (volatile! nil) l_size (volatile! nil) l_motionEventList (volatile! nil) l_index (volatile! nil)]
        (JR/invoke (JR/scall 'GDFormInputProcessor :jm_getInstance_0) :jm_close_0)
        (JR/invoke (JR/scall 'MovedMotionGesturesHandler :jm_getInstance_0) :jm_removeListener_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))</xsl:text>
<xsl:text>
        (JR/invoke (JR/scall 'BasicMotionGesturesHandler :jm_getInstance_0) :jm_removeListener_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (JR/invoke (JR/scall 'ScrolledMotionGesturesHandler :jm_getInstance_0) :jm_removeListener_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (vreset! l_motionEventListOfList (JR/fget (JR/fget this :globals) :motionEventListOfList))
        (vreset! l_size (JR/alen @l_motionEventListOfList))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_motionEventList (JR/aget* @l_motionEventListOfList @l_index))
            (JR/invoke @l_motionEventList :jm_clear_0)))
        (JR/fset (JR/fget this :globals) :lastMotionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :NO_MOTION))))

    
(defn jm_reinitInstances_0 [this]
  (let [ l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_size (volatile! nil) l_gameLayer (volatile! nil) l_index (volatile! nil)](JR/method
        (if (not (JR/fget this :clear))
            (do
            (JR/jreturn)))
        (JR/invoke (JR/fget this :globals) :jm_reset_0)
        (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
        (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
        (vreset! l_size 0)
        (vreset! l_gameLayer nil)
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :ShipGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :BackgroundGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :LeftGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :RightGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :RightGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :RightGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :RightGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :FireGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :FireGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :FireGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :FireGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :ScoreTEXTGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :ScoreNUMGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :CountGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :CountGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :CountGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :BombTextNUMGDInstanceGDGameLayerList))
        (JR/invoke (JR/fget this :builder) :jm_build_0)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "This layout should not be the highscore layout" this (JR/fget (JR/fget this :commonStrings) :PROCESS))</xsl:text>
<xsl:text>
        (JR/fset (JR/fget this :globals) :highscoreSubmissionComplete false)
        (JR/fset this :clear false))))

    
(defn jm_reset_0 [this]
  (let []
        (JR/fset this :clear true)
        (JR/invoke (JR/scall 'GDFormInputProcessor :jm_getInstance_0) :jm_reset_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Invader1GDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Invader1CacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Invader2GDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Invader2CacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Invader3GDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Invader3CacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :ShipCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BulletGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BulletCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :LeftCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :RightGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :RightCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :FireGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :FireCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTRectangleList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMRectangleList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :UFOGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :UFOCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BombGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BombCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :CountRectangleList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :CountCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMRectangleList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BaseGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BaseCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget this :gdNodes) :jm_clear_0)))

    
(defn jm_getGlobals_0 [this]
  (let []
        (JR/fget this :globals)))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;layoutName=Title
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;Layout name=Title
(ns GD1SpecialAnimation)

(JR/register 'GD1SpecialAnimation 'GDSpecialAnimation '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :rectangleCollisionUtil nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :stringBuilder nil)
  (JR/fdefault this :gdNodes nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :gdGlobalsSpecialAnimation nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :builder nil)
  (JR/fdefault this :touchMotionGestureFactory nil)
  (JR/fdefault this :clear false)
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :stringBuilder (StringMaker/jnew_0))
    (JR/fset this :gdNodes (JR/invoke (JR/scall 'GDNodeUtil :jm_getInstance_0) :jm_getOrCreateInstance_1 1))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :gdGlobalsSpecialAnimation (JR/scall 'GDGlobalsSpecialAnimation :jm_getInstance_0))
    (JR/fset this :touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0))
    (JR/fset this :clear false)
  this)

    
(defn jm_getInstance_2 [p_abCanvas p_allBinaryGameLayerManager]
  (let [this nil l_abCanvas p_abCanvas l_allBinaryGameLayerManager p_allBinaryGameLayerManager l_abToGBUtil (volatile! nil) l_myInstance (volatile! nil)]
        (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
        (JR/fset @l_abToGBUtil :abCanvas l_abCanvas)
        (JR/fset @l_abToGBUtil :allBinaryGameLayerManager l_allBinaryGameLayerManager)
        (if (JR/eq (GD1SpecialAnimation/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1SpecialAnimation/jstatic_set_instance (GD1SpecialAnimation/jnew_0)))
            (do
            (vreset! l_myInstance (GD1SpecialAnimation/jstatic_instance))
            (JR/invoke @l_myInstance :jm_reinitInstances_0)))
        (GD1SpecialAnimation/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD1SpecialAnimation/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil)]
    (GDSpecialAnimation/jinit_0 this) (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
        (JR/invoke (JR/fget this :gdNodeStatsFactory) :jm_reset_0)
        (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstanceOrCreate_0))
        (JR/scall 'GD1GDObjectsFactory :jm_getInstanceOrCreate_0)
        (JR/fset this :builder (GD1SpecialAnimationBuilder/jnew_0))
        (JR/invoke (JR/fget this :gdNodeStatsFactory) :jm_log_2 (JR/fget this :stringBuilder) this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimation)] (jinit_0 o) o))

    
(defn jm_processMotionEvents_0 [this]
  (let [ l_motionEventList (volatile! nil) l_motionEventSize (volatile! nil) l_motionGestureEvent (volatile! nil) l_motionGestureInput (volatile! nil) l_pressedAlready (volatile! nil) l_index (volatile! nil) l_scrollingMotionEventList (volatile! nil)]
        (vreset! l_motionEventList (JR/aget* (JR/fget (JR/fget this :globals) :motionEventListOfList) (JR/fget (JR/fget this :globals) :processingMotionEventListIndex)))
        (vreset! l_motionEventSize (JR/invoke @l_motionEventList :jm_size_0))
        (vreset! l_motionGestureEvent nil)
        (vreset! l_motionGestureInput nil)
        (vreset! l_pressedAlready false)
        (do (vreset! l_index 0)
            (JR/jfor true false (&lt; @l_index @l_motionEventSize) (do (JR/vinc l_index 1 :int false))
            (vreset! l_motionGestureEvent (JR/invoke @l_motionEventList :jm_get_1 @l_index))
            (vreset! l_motionGestureInput (JR/invoke @l_motionGestureEvent :jm_getMotionGesture_0))
            (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :PRESSED))
                (do
                (JR/fset (JR/fget this :globals) :lastMotionGestureInput @l_motionGestureInput)
                (vreset! l_pressedAlready true))
                (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :RELEASED))
                (do
                (if @l_pressedAlready
                    (do
                    (vreset! l_motionEventSize @l_index)
                    (JR/jbreak)))
                (JR/fset (JR/fget this :globals) :lastMotionGestureInput @l_motionGestureInput))))
            (JR/invoke (JR/fget (JR/fget this :globals) :lastPointGDNode) :jm_processMotion_2 @l_motionGestureEvent (JR/fget (JR/fget this :globals) :lastMotionGestureInput))
            (JR/invoke (JR/fget (JR/fget this :globals) :mouseButtonGDNode_22392) :jm_processMotion_2 @l_motionGestureEvent (JR/fget (JR/fget this :globals) :lastMotionGestureInput))
            (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :RELEASED))
                (do
                (JR/invoke (JR/fget (JR/fget this :globals) :mouseButtonGDNode_22392) :jm_processReleased_0)))))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_motionEventSize) (do (JR/vinc l_index 1 :int false))
            (JR/invoke @l_motionEventList :jm_removeAt_1 0)))
        (vreset! l_scrollingMotionEventList (JR/aget* (JR/fget (JR/fget this :globals) :scrollingMotionEventListOfList) (JR/fget (JR/fget this :globals) :processingMotionEventListIndex)))
        (vreset! l_motionEventSize (JR/invoke @l_scrollingMotionEventList :jm_size_0))
        (vreset! l_pressedAlready false)
        (do (vreset! l_index 0)
            (JR/jfor true false (&lt; @l_index @l_motionEventSize) (do (JR/vinc l_index 1 :int false))
            (vreset! l_motionGestureEvent (JR/invoke @l_scrollingMotionEventList :jm_get_1 @l_index))
            (vreset! l_motionGestureInput (JR/invoke @l_motionGestureEvent :jm_getMotionGesture_0))
            (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :PRESSED))
                (do
                (JR/fset (JR/fget this :globals) :lastMotionGestureInput @l_motionGestureInput)
                (vreset! l_pressedAlready true))
                (if (JR/eq @l_motionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :RELEASED))
                (do
                (if @l_pressedAlready
                    (do
                    (vreset! l_motionEventSize @l_index)
                    (JR/jbreak)))
                (JR/fset (JR/fget this :globals) :lastScrollingMotionGestureInput @l_motionGestureInput))))))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_motionEventSize) (do (JR/vinc l_index 1 :int false))
            (JR/invoke @l_scrollingMotionEventList :jm_removeAt_1 0)))))

    
(defn jm_process_0 [this]
  (let [ l_size (volatile! nil) l_gameLayer (volatile! nil) l_index (volatile! nil) l_e (volatile! nil)]
        (try (do
            (JR/invoke (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :jm_loop_0)
            (if (== (JR/fget (JR/fget this :globals) :processingMotionEventListIndex) 0)
                (do
                (JR/fset (JR/fget this :globals) :processingMotionEventListIndex 1)
                (JR/fset (JR/fget this :globals) :inUseMotionEventListIndex 0))
                (do
                (JR/fset (JR/fget this :globals) :processingMotionEventListIndex 0)
                (JR/fset (JR/fget this :globals) :inUseMotionEventListIndex 1)))
            (if (== (JR/fget (JR/fget this :globals) :processingScrollingMotionEventListIndex) 0)
                (do
                (JR/fset (JR/fget this :globals) :processingScrollingMotionEventListIndex 1)
                (JR/fset (JR/fget this :globals) :inUseScrollingMotionEventListIndex 0))
                (do
                (JR/fset (JR/fget this :globals) :processingScrollingMotionEventListIndex 0)
                (JR/fset (JR/fget this :globals) :inUseScrollingMotionEventListIndex 1)))
            (GD1SpecialAnimation/jm_processMotionEvents_0 this)
            (JR/invoke (JR/fget this :gdNodes) :jm_process_0)
            (JR/invoke (JR/fget this :gdGlobalsSpecialAnimation) :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))</xsl:text>
<xsl:text>
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22250)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22387)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22424)) :jm_process_0)
            (vreset! l_size 0)
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (if (not (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY)))
                (do
                (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :jm_size_0))
                (vreset! l_gameLayer nil)
                (do (vreset! l_index 0)
                    (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                    (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :jm_get_1 @l_index))
                    (JR/invoke @l_gameLayer :jm_process_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                    (JR/invoke @l_gameLayer :jm_animate_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))))))
            (JR/fset (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :lastStartTime (JR/fget (JR/fget this :gameTickTimeDelayHelper) :startTime)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))))

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_basicColorUtil (volatile! nil)]
        (vreset! l_basicColorUtil (JR/scall 'BasicColorSetUtil :jm_getInstance_0))
        (JR/invoke @l_basicColorUtil :jm_setBasicColorP3_3 l_graphics (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) (JR/invoke (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :RED) :jm_intValue_0))
        (GD1SpecialAnimation/jm_textObjectText1_2 this l_x l_y)
        (GD1SpecialAnimation/jm_textObjectText2_2 this l_x l_y)
        (GD1SpecialAnimation/jm_textObjectText4_2 this l_x l_y)
        (GD1SpecialAnimation/jm_textObjectText5_2 this l_x l_y)))
(JR/signature 'GD1SpecialAnimation :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)

    
(defn jm_textObjectText1_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_TitleSize (volatile! nil) l_TitleGDGameLayer (volatile! nil) l_TitleGDobject (volatile! nil) l_TitleX (volatile! nil) l_TitleY (volatile! nil) l_TitleRectangle (volatile! nil)]
        (vreset! l_TitleSize (JR/invoke (JR/fget (JR/fget this :globals) :TitleRectangleList) :jm_size_0))
        (if (not (== @l_TitleSize 0))
            (do
            (vreset! l_TitleGDGameLayer (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :jm_get_1 0))
            (vreset! l_TitleGDobject (JR/fget @l_TitleGDGameLayer :gdObject))
            (vreset! l_TitleX (unchecked-int (unchecked-add l_x (JR/fget @l_TitleGDobject :xP))))
            (vreset! l_TitleY (unchecked-int (unchecked-add l_y (JR/fget @l_TitleGDobject :yP))))
            (vreset! l_TitleRectangle (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 @l_TitleX @l_TitleY) (JR/invoke @l_TitleGDobject :jm_Width_1 (JR/fget (JR/fget this :globals) :graphics)) (JR/invoke @l_TitleGDobject :jm_Height_1 (JR/fget (JR/fget this :globals) :graphics))))
            (JR/invoke (JR/fget (JR/fget this :globals) :TitleRectangleList) :jm_add_1 @l_TitleRectangle)))))
(JR/signature 'GD1SpecialAnimation :jm_textObjectText1_2 "II" 'jm_textObjectText1_2)

    
(defn jm_textObjectText2_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_Instruction2Size (volatile! nil) l_Instruction2GDGameLayer (volatile! nil) l_Instruction2GDobject (volatile! nil) l_Instruction2X (volatile! nil) l_Instruction2Y (volatile! nil) l_Instruction2Rectangle (volatile! nil)]
        (vreset! l_Instruction2Size (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2RectangleList) :jm_size_0))
        (if (not (== @l_Instruction2Size 0))
            (do
            (vreset! l_Instruction2GDGameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :jm_get_1 0))
            (vreset! l_Instruction2GDobject (JR/fget @l_Instruction2GDGameLayer :gdObject))
            (vreset! l_Instruction2X (unchecked-int (unchecked-add l_x (JR/fget @l_Instruction2GDobject :xP))))
            (vreset! l_Instruction2Y (unchecked-int (unchecked-add l_y (JR/fget @l_Instruction2GDobject :yP))))
            (vreset! l_Instruction2Rectangle (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 @l_Instruction2X @l_Instruction2Y) (JR/invoke @l_Instruction2GDobject :jm_Width_1 (JR/fget (JR/fget this :globals) :graphics)) (JR/invoke @l_Instruction2GDobject :jm_Height_1 (JR/fget (JR/fget this :globals) :graphics))))
            (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2RectangleList) :jm_add_1 @l_Instruction2Rectangle)))))
(JR/signature 'GD1SpecialAnimation :jm_textObjectText2_2 "II" 'jm_textObjectText2_2)

    
(defn jm_textObjectText4_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_Instruction1Size (volatile! nil) l_Instruction1GDGameLayer (volatile! nil) l_Instruction1GDobject (volatile! nil) l_Instruction1X (volatile! nil) l_Instruction1Y (volatile! nil) l_Instruction1Rectangle (volatile! nil)]
        (vreset! l_Instruction1Size (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1RectangleList) :jm_size_0))
        (if (not (== @l_Instruction1Size 0))
            (do
            (vreset! l_Instruction1GDGameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :jm_get_1 0))
            (vreset! l_Instruction1GDobject (JR/fget @l_Instruction1GDGameLayer :gdObject))
            (vreset! l_Instruction1X (unchecked-int (unchecked-add l_x (JR/fget @l_Instruction1GDobject :xP))))
            (vreset! l_Instruction1Y (unchecked-int (unchecked-add l_y (JR/fget @l_Instruction1GDobject :yP))))</xsl:text>
<xsl:text>
            (vreset! l_Instruction1Rectangle (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 @l_Instruction1X @l_Instruction1Y) (JR/invoke @l_Instruction1GDobject :jm_Width_1 (JR/fget (JR/fget this :globals) :graphics)) (JR/invoke @l_Instruction1GDobject :jm_Height_1 (JR/fget (JR/fget this :globals) :graphics))))
            (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1RectangleList) :jm_add_1 @l_Instruction1Rectangle)))))
(JR/signature 'GD1SpecialAnimation :jm_textObjectText4_2 "II" 'jm_textObjectText4_2)

    
(defn jm_textObjectText5_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_Instruction1bSize (volatile! nil) l_Instruction1bGDGameLayer (volatile! nil) l_Instruction1bGDobject (volatile! nil) l_Instruction1bX (volatile! nil) l_Instruction1bY (volatile! nil) l_Instruction1bRectangle (volatile! nil)]
        (vreset! l_Instruction1bSize (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bRectangleList) :jm_size_0))
        (if (not (== @l_Instruction1bSize 0))
            (do
            (vreset! l_Instruction1bGDGameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :jm_get_1 0))
            (vreset! l_Instruction1bGDobject (JR/fget @l_Instruction1bGDGameLayer :gdObject))
            (vreset! l_Instruction1bX (unchecked-int (unchecked-add l_x (JR/fget @l_Instruction1bGDobject :xP))))
            (vreset! l_Instruction1bY (unchecked-int (unchecked-add l_y (JR/fget @l_Instruction1bGDobject :yP))))
            (vreset! l_Instruction1bRectangle (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 @l_Instruction1bX @l_Instruction1bY) (JR/invoke @l_Instruction1bGDobject :jm_Width_1 (JR/fget (JR/fget this :globals) :graphics)) (JR/invoke @l_Instruction1bGDobject :jm_Height_1 (JR/fget (JR/fget this :globals) :graphics))))
            (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bRectangleList) :jm_add_1 @l_Instruction1bRectangle)))))
(JR/signature 'GD1SpecialAnimation :jm_textObjectText5_2 "II" 'jm_textObjectText5_2)

    
(defn jm_open_0 [this]
  (let []
        (JR/invoke (JR/scall 'BasicMotionGesturesHandler :jm_getInstance_0) :jm_addListenerInterface_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (JR/invoke (JR/scall 'MovedMotionGesturesHandler :jm_getInstance_0) :jm_addListenerInterface_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (JR/invoke (JR/scall 'ScrolledMotionGesturesHandler :jm_getInstance_0) :jm_addListenerInterface_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (JR/invoke (JR/scall 'GDFormInputProcessor :jm_getInstance_0) :jm_open_0)))

    
(defn jm_close_0 [this]
  (let [ l_motionEventListOfList (volatile! nil) l_size (volatile! nil) l_motionEventList (volatile! nil) l_index (volatile! nil)]
        (JR/invoke (JR/scall 'GDFormInputProcessor :jm_getInstance_0) :jm_close_0)
        (JR/invoke (JR/scall 'MovedMotionGesturesHandler :jm_getInstance_0) :jm_removeListener_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (JR/invoke (JR/scall 'BasicMotionGesturesHandler :jm_getInstance_0) :jm_removeListener_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (JR/invoke (JR/scall 'ScrolledMotionGesturesHandler :jm_getInstance_0) :jm_removeListener_1 (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint))
        (vreset! l_motionEventListOfList (JR/fget (JR/fget this :globals) :motionEventListOfList))
        (vreset! l_size (JR/alen @l_motionEventListOfList))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_motionEventList (JR/aget* @l_motionEventListOfList @l_index))
            (JR/invoke @l_motionEventList :jm_clear_0)))
        (JR/fset (JR/fget this :globals) :lastMotionGestureInput (JR/fget (JR/fget this :touchMotionGestureFactory) :NO_MOTION))))

    
(defn jm_reinitInstances_0 [this]
  (let [ l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_size (volatile! nil) l_gameLayer (volatile! nil) l_index (volatile! nil)](JR/method
        (if (not (JR/fget this :clear))
            (do
            (JR/jreturn)))
        (JR/invoke (JR/fget this :globals) :jm_reset_0)
        (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
        (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
        (vreset! l_size 0)
        (vreset! l_gameLayer nil)
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :BackgroundGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :TitleGDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :Instruction1GDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :Instruction2GDInstanceGDGameLayerList))
        (vreset! l_size (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDInstanceGDGameLayerList) :jm_size_0))
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDInstanceGDGameLayerList) :jm_get_1 @l_index))
            (JR/invoke (JR/invoke (JR/invoke @l_gameLayer :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_add_1 @l_gameLayer)
            (JR/invoke (JR/fget @l_gameLayer :gdObject) :jm_reset_0)
            (JR/invoke @l_gameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
            (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_gameLayer)))
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :jm_addAllList_1 (JR/fget (JR/fget this :globals) :Instruction1bGDInstanceGDGameLayerList))
        (JR/invoke (JR/fget this :builder) :jm_build_0)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "This layout should not be the highscore layout" this (JR/fget (JR/fget this :commonStrings) :PROCESS))
        (JR/fset (JR/fget this :globals) :highscoreSubmissionComplete false)
        (JR/fset this :clear false))))

    
(defn jm_reset_0 [this]
  (let []
        (JR/fset this :clear true)
        (JR/invoke (JR/scall 'GDFormInputProcessor :jm_getInstance_0) :jm_reset_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :jm_clear_0)</xsl:text>
<xsl:text>
        (JR/invoke (JR/fget (JR/fget this :globals) :TitleRectangleList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :TitleCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1RectangleList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1CacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2RectangleList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2CacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bRectangleList) :jm_clear_0)
        (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bCacheGDGameLayerList) :jm_clear_0)
        (JR/invoke (JR/fget this :gdNodes) :jm_clear_0)))

    
(defn jm_getGlobals_0 [this]
  (let []
        (JR/fget this :globals)))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
