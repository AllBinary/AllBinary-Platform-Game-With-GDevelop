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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;layoutName=Phase1
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Phase1
(defclass GD0SpecialAnimation (GDSpecialAnimation)
  ((f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_stringBuilder :initform nil)
   (f_gdNodes :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_gdGlobalsSpecialAnimation :initform nil)
   (f_globals :initform nil)
   (f_builder :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_clear :initform nil)))

(defvar GD0SpecialAnimation.jcell_instance :jnone)
(defun GD0SpecialAnimation.jstatic_instance ()
  (when (eq GD0SpecialAnimation.jcell_instance :jnone) (setf GD0SpecialAnimation.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimation.jcell_instance)
(defun (setf GD0SpecialAnimation.jstatic_instance) (value) (setf GD0SpecialAnimation.jcell_instance value))

    
(defun GD0SpecialAnimation.jm_getInstance_2 (_abCanvas _allBinaryGameLayerManager)
  (declare (ignorable _abCanvas _allBinaryGameLayerManager))
  (let (_abToGBUtil _myInstance)
  (declare (ignorable _abToGBUtil _myInstance))
    (block jreturn
        (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (setf (slot-value _abToGBUtil 'f_abCanvas) _abCanvas)
        (setf (slot-value _abToGBUtil 'f_allBinaryGameLayerManager) _allBinaryGameLayerManager)
        (if (eq (GD0SpecialAnimation.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimation.jstatic_instance) (GD0SpecialAnimation.jnew_0)))
            (progn
            (setf _myInstance (GD0SpecialAnimation.jstatic_instance))
            (jm_reinitInstances_0 _myInstance)))
        (return-from jreturn (GD0SpecialAnimation.jstatic_instance)))))

    
(defun GD0SpecialAnimation.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0SpecialAnimation.jstatic_instance)))))

    
(defun GD0SpecialAnimation.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimation)))
    (GD0SpecialAnimation.jinit_0 this)
    this))

(defun GD0SpecialAnimation.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GDSpecialAnimation" 0 this)
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_stringBuilder) (StringMaker.jnew_0))
    (setf (slot-value this 'f_gdNodes) (jm_getOrCreateInstance_1 (GDNodeUtil.jm_getInstance_0) 0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_gdGlobalsSpecialAnimation) (GDGlobalsSpecialAnimation.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_clear) nil)
  (let (_scale _scaleLayout _scaleTouchButtons)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons))
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons 1.0f0)
        (jm_reset_0 (JR.lexicalField this 'f_gdNodeStatsFactory))
        (setf (JR.lexicalField this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstanceOrCreate_0))
        (GD0GDObjectsFactory.jm_getInstanceOrCreate_0)
        (setf (JR.lexicalField this 'f_builder) (GD0SpecialAnimationBuilder.jnew_0))
        (jm_log_2 (JR.lexicalField this 'f_gdNodeStatsFactory) (JR.lexicalField this 'f_stringBuilder) this)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_processMotionEvents_0) (defgeneric jm_processMotionEvents_0 (this)))
(defmethod jm_processMotionEvents_0 ((this GD0SpecialAnimation))
  (declare (ignorable this))
  (let (_motionEventList _motionEventSize _motionGestureEvent _motionGestureInput _pressedAlready _index _scrollingMotionEventList)
  (declare (ignorable _motionEventList _motionEventSize _motionGestureEvent _motionGestureInput _pressedAlready _index _scrollingMotionEventList))
    (block jreturn
        (setf _motionEventList (aref (slot-value (JR.lexicalField this 'f_globals) 'f_motionEventListOfList) (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex)))
        (setf _motionEventSize (jm_size_0 _motionEventList))
        (setf _motionGestureEvent nil)
        (setf _motionGestureInput nil)
        (setf _pressedAlready nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _motionEventSize) do
                (block jcontinue
            (setf _motionGestureEvent (jm_get_1 _motionEventList _index))
            (setf _motionGestureInput (jm_getMotionGesture_0 _motionGestureEvent))
            (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput) _motionGestureInput)
                (setf _pressedAlready t))
                (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                (progn
                (if _pressedAlready
                    (progn
                    (setf _motionEventSize _index)
                    (return-from jbreak)))
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput) _motionGestureInput))))
            (jm_processMotion_2 (slot-value (JR.lexicalField this 'f_globals) 'f_lastPointGDNode) _motionGestureEvent (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput))
            (jm_processMotion_2 (slot-value (JR.lexicalField this 'f_globals) 'f_mouseButtonGDNode_19564) _motionGestureEvent (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput))
            (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                (progn
                (jm_processReleased_0 (slot-value (JR.lexicalField this 'f_globals) 'f_mouseButtonGDNode_19564)))))
                (setf _index (JR.i32 (+ _index 1))))))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _motionEventSize) do
                (block jcontinue
            (jm_removeAt_1 _motionEventList 0))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _scrollingMotionEventList (aref (slot-value (JR.lexicalField this 'f_globals) 'f_scrollingMotionEventListOfList) (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex)))
        (setf _motionEventSize (jm_size_0 _scrollingMotionEventList))
        (setf _pressedAlready nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _motionEventSize) do
                (block jcontinue
            (setf _motionGestureEvent (jm_get_1 _scrollingMotionEventList _index))
            (setf _motionGestureInput (jm_getMotionGesture_0 _motionGestureEvent))
            (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput) _motionGestureInput)
                (setf _pressedAlready t))
                (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                (progn
                (if _pressedAlready
                    (progn
                    (setf _motionEventSize _index)
                    (return-from jbreak)))
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastScrollingMotionGestureInput) _motionGestureInput)))))
                (setf _index (JR.i32 (+ _index 1))))))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _motionEventSize) do
                (block jcontinue
            (jm_removeAt_1 _scrollingMotionEventList 0))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD0SpecialAnimation))
  (declare (ignorable this))
  (let (_size _gameLayer _index _removeList _gdGameLayer)
  (declare (ignorable _size _gameLayer _index _removeList _gdGameLayer))
    (block jreturn
        (handler-case (progn
            (jm_loop_0 (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper))
            (if (= (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex) 0)
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex) 1)
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_inUseMotionEventListIndex) 0))
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex) 0)
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_inUseMotionEventListIndex) 1)))
            (if (= (slot-value (JR.lexicalField this 'f_globals) 'f_processingScrollingMotionEventListIndex) 0)
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_processingScrollingMotionEventListIndex) 1)
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_inUseScrollingMotionEventListIndex) 0))
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_processingScrollingMotionEventListIndex) 0)
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_inUseScrollingMotionEventListIndex) 1)))
            (jm_processMotionEvents_0 this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (jm_process_0 (JR.lexicalField this 'f_gdNodes))
            (jm_process_1 (JR.lexicalField this 'f_gdGlobalsSpecialAnimation) (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18188)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18241)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18301)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18375)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19236)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19296)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19356)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19416)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19476)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19559)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19883)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19906)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19968)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20030)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20121)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20144)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20258)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20354)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20432)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20497)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20520)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20603)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20699)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20722)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20805)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20877)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20991)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21014)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21072)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21095)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21172)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21241)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21267)))
            (setf _size 0)
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1GDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1GDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1GDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2GDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2GDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2GDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3GDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3GDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3GDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _removeList (BasicArrayListD.jnew_0))
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList)))
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (if (jm_process_3 (slot-value (JR.lexicalField this 'f_globals) 'f_destroyOutsideBehavior) (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList) _index (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))
                        (progn
                        (jm_add_1 _removeList (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList) _index)))))
                        (setf _index (JR.i32 (+ _index 1))))))
                (setf _gdGameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index (jm_size_0 _removeList)) do
                        (block jcontinue
                    (setf _gdGameLayer (jm_get_1 _removeList _index))
                    (jm_setDestroyed_1 _gdGameLayer t))
                        (setf _index (JR.i32 (+ _index 1))))))
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _removeList (BasicArrayListD.jnew_0))
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList)))
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (if (jm_process_3 (slot-value (JR.lexicalField this 'f_globals) 'f_destroyOutsideBehavior) (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList) _index (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))
                        (progn
                        (jm_add_1 _removeList (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList) _index)))))
                        (setf _index (JR.i32 (+ _index 1))))))
                (setf _gdGameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index (jm_size_0 _removeList)) do
                        (block jcontinue
                    (setf _gdGameLayer (jm_get_1 _removeList _index))
                    (jm_setDestroyed_1 _gdGameLayer t))
                        (setf _index (JR.i32 (+ _index 1))))))
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList) _index))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (setf (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_lastStartTime) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GD0SpecialAnimation) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_basicColorUtil)
  (declare (ignorable _basicColorUtil))
    (block jreturn
        (setf _basicColorUtil (BasicColorSetUtil.jm_getInstance_0))
        (jm_setBasicColorP3_3 _basicColorUtil _graphics (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)))
        (jm_textObjectText5_2 this _x _y)
        (jm_textObjectText6_2 this _x _y)
        (jm_textObjectText7_2 this _x _y)
        (jm_textObjectText8_2 this _x _y))))

    
(unless (fboundp 'jm_textObjectText5_2) (defgeneric jm_textObjectText5_2 (this p1 p2)))
(defmethod jm_textObjectText5_2 ((this GD0SpecialAnimation) _x _y)
  (declare (ignorable this _x _y))
  (let (_CountSize _CountGDGameLayer _CountGDobject _CountX _CountY _CountRectangle)
  (declare (ignorable _CountSize _CountGDGameLayer _CountGDobject _CountX _CountY _CountRectangle))
    (block jreturn
        (setf _CountSize (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_CountRectangleList)))
        (if (/= _CountSize 0)
            (progn
            (setf _CountGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList) 0))
            (setf _CountGDobject (slot-value _CountGDGameLayer 'f_gdObject))
            (setf _CountX (JR.i32 (+ _x (slot-value _CountGDobject 'f_xP))))
            (setf _CountY (JR.i32 (+ _y (slot-value _CountGDobject 'f_yP))))
            (setf _CountRectangle (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _CountX _CountY) (jm_Width_1 _CountGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics)) (jm_Height_1 _CountGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))))
            (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_CountRectangleList) _CountRectangle))))))

    
(unless (fboundp 'jm_textObjectText6_2) (defgeneric jm_textObjectText6_2 (this p1 p2)))
(defmethod jm_textObjectText6_2 ((this GD0SpecialAnimation) _x _y)
  (declare (ignorable this _x _y))
  (let (_ScoreNUMSize _ScoreNUMGDGameLayer _ScoreNUMGDobject _ScoreNUMX _ScoreNUMY _ScoreNUMRectangle)
  (declare (ignorable _ScoreNUMSize _ScoreNUMGDGameLayer _ScoreNUMGDobject _ScoreNUMX _ScoreNUMY _ScoreNUMRectangle))
    (block jreturn
        (setf _ScoreNUMSize (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMRectangleList)))
        (if (/= _ScoreNUMSize 0)
            (progn
            (setf _ScoreNUMGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList) 0))
            (setf _ScoreNUMGDobject (slot-value _ScoreNUMGDGameLayer 'f_gdObject))
            (setf _ScoreNUMX (JR.i32 (+ _x (slot-value _ScoreNUMGDobject 'f_xP))))
            (setf _ScoreNUMY (JR.i32 (+ _y (slot-value _ScoreNUMGDobject 'f_yP))))
            (setf _ScoreNUMRectangle (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _ScoreNUMX _ScoreNUMY) (jm_Width_1 _ScoreNUMGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics)) (jm_Height_1 _ScoreNUMGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))))
            (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMRectangleList) _ScoreNUMRectangle))))))

    
(unless (fboundp 'jm_textObjectText7_2) (defgeneric jm_textObjectText7_2 (this p1 p2)))
(defmethod jm_textObjectText7_2 ((this GD0SpecialAnimation) _x _y)
  (declare (ignorable this _x _y))
  (let (_ScoreTEXTSize _ScoreTEXTGDGameLayer _ScoreTEXTGDobject _ScoreTEXTX _ScoreTEXTY _ScoreTEXTRectangle)
  (declare (ignorable _ScoreTEXTSize _ScoreTEXTGDGameLayer _ScoreTEXTGDobject _ScoreTEXTX _ScoreTEXTY _ScoreTEXTRectangle))
    (block jreturn
        (setf _ScoreTEXTSize (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTRectangleList)))
        (if (/= _ScoreTEXTSize 0)
            (progn
            (setf _ScoreTEXTGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList) 0))
            (setf _ScoreTEXTGDobject (slot-value _ScoreTEXTGDGameLayer 'f_gdObject))
            (setf _ScoreTEXTX (JR.i32 (+ _x (slot-value _ScoreTEXTGDobject 'f_xP))))
            (setf _ScoreTEXTY (JR.i32 (+ _y (slot-value _ScoreTEXTGDobject 'f_yP))))
            (setf _ScoreTEXTRectangle (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _ScoreTEXTX _ScoreTEXTY) (jm_Width_1 _ScoreTEXTGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics)) (jm_Height_1 _ScoreTEXTGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))))
            (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTRectangleList) _ScoreTEXTRectangle))))))

    
(unless (fboundp 'jm_textObjectText8_2) (defgeneric jm_textObjectText8_2 (this p1 p2)))
(defmethod jm_textObjectText8_2 ((this GD0SpecialAnimation) _x _y)
  (declare (ignorable this _x _y))
  (let (_BombTextNUMSize _BombTextNUMGDGameLayer _BombTextNUMGDobject _BombTextNUMX _BombTextNUMY _BombTextNUMRectangle)
  (declare (ignorable _BombTextNUMSize _BombTextNUMGDGameLayer _BombTextNUMGDobject _BombTextNUMX _BombTextNUMY _BombTextNUMRectangle))
    (block jreturn
        (setf _BombTextNUMSize (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMRectangleList)))
        (if (/= _BombTextNUMSize 0)
            (progn
            (setf _BombTextNUMGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList) 0))
            (setf _BombTextNUMGDobject (slot-value _BombTextNUMGDGameLayer 'f_gdObject))
            (setf _BombTextNUMX (JR.i32 (+ _x (slot-value _BombTextNUMGDobject 'f_xP))))
            (setf _BombTextNUMY (JR.i32 (+ _y (slot-value _BombTextNUMGDobject 'f_yP))))
            (setf _BombTextNUMRectangle (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _BombTextNUMX _BombTextNUMY) (jm_Width_1 _BombTextNUMGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics)) (jm_Height_1 _BombTextNUMGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))))
            (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMRectangleList) _BombTextNUMRectangle))))))

    
(unless (fboundp 'jm_open_0) (defgeneric jm_open_0 (this)))
(defmethod jm_open_0 ((this GD0SpecialAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_addListenerInterface_1 (BasicMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (jm_addListenerInterface_1 (MovedMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (jm_addListenerInterface_1 (ScrolledMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        (jm_open_0 (GDFormInputProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this GD0SpecialAnimation))
  (declare (ignorable this))
  (let (_motionEventListOfList _size _motionEventList _index)
  (declare (ignorable _motionEventListOfList _size _motionEventList _index))
    (block jreturn
        (jm_close_0 (GDFormInputProcessor.jm_getInstance_0))
        (jm_removeListener_1 (MovedMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (jm_removeListener_1 (BasicMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (jm_removeListener_1 (ScrolledMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (setf _motionEventListOfList (slot-value (JR.lexicalField this 'f_globals) 'f_motionEventListOfList))
        (setf _size (length _motionEventListOfList))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _motionEventList (aref _motionEventListOfList _index))
            (jm_clear_0 _motionEventList))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_NO_MOTION)))))

    
(unless (fboundp 'jm_reinitInstances_0) (defgeneric jm_reinitInstances_0 (this)))
(defmethod jm_reinitInstances_0 ((this GD0SpecialAnimation))
  (declare (ignorable this))
  (let (_abToGBUtil _allBinaryGameLayerManager _size _gameLayer _index)
  (declare (ignorable _abToGBUtil _allBinaryGameLayerManager _size _gameLayer _index))
    (block jreturn
        (if (not (JR.lexicalField this 'f_clear))
            (progn
            (return-from jreturn)))
        (jm_reset_0 (JR.lexicalField this 'f_globals))
        (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
        (setf _size 0)
        (setf _gameLayer nil)
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDInstanceGDGameLayerList))
        (jm_build_0 (JR.lexicalField this 'f_builder))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "This layout should not be the highscore layout" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_highscoreSubmissionComplete) nil)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        (setf (JR.lexicalField this 'f_clear) nil))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0SpecialAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_clear) t)
        (jm_reset_0 (GDFormInputProcessor.jm_getInstance_0))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1GDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader1CacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2GDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader2CacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3GDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Invader3CacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_RightCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_FireCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTRectangleList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreTEXTCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMRectangleList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ScoreNUMCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_UFOCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_CountGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_CountRectangleList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_CountCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMRectangleList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BombTextNUMCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BaseCacheGDGameLayerList))
        (jm_clear_0 (JR.lexicalField this 'f_gdNodes)))))

    
(unless (fboundp 'jm_getGlobals_0) (defgeneric jm_getGlobals_0 (this)))
(defmethod jm_getGlobals_0 ((this GD0SpecialAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_globals)))))
(JR.inheritStatics "GD0SpecialAnimation" "GDSpecialAnimation")


(JR.classPackage "GD0SpecialAnimation" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>;;;;layoutName=Title
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Layout name=Title
(defclass GD1SpecialAnimation (GDSpecialAnimation)
  ((f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_stringBuilder :initform nil)
   (f_gdNodes :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_gdGlobalsSpecialAnimation :initform nil)
   (f_globals :initform nil)
   (f_builder :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_clear :initform nil)))

(defvar GD1SpecialAnimation.jcell_instance :jnone)
(defun GD1SpecialAnimation.jstatic_instance ()
  (when (eq GD1SpecialAnimation.jcell_instance :jnone) (setf GD1SpecialAnimation.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimation.jcell_instance)
(defun (setf GD1SpecialAnimation.jstatic_instance) (value) (setf GD1SpecialAnimation.jcell_instance value))

    
(defun GD1SpecialAnimation.jm_getInstance_2 (_abCanvas _allBinaryGameLayerManager)
  (declare (ignorable _abCanvas _allBinaryGameLayerManager))
  (let (_abToGBUtil _myInstance)
  (declare (ignorable _abToGBUtil _myInstance))
    (block jreturn
        (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (setf (slot-value _abToGBUtil 'f_abCanvas) _abCanvas)
        (setf (slot-value _abToGBUtil 'f_allBinaryGameLayerManager) _allBinaryGameLayerManager)
        (if (eq (GD1SpecialAnimation.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimation.jstatic_instance) (GD1SpecialAnimation.jnew_0)))
            (progn
            (setf _myInstance (GD1SpecialAnimation.jstatic_instance))
            (jm_reinitInstances_0 _myInstance)))
        (return-from jreturn (GD1SpecialAnimation.jstatic_instance)))))

    
(defun GD1SpecialAnimation.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1SpecialAnimation.jstatic_instance)))))

    
(defun GD1SpecialAnimation.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimation)))
    (GD1SpecialAnimation.jinit_0 this)
    this))

(defun GD1SpecialAnimation.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GDSpecialAnimation" 0 this)
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_stringBuilder) (StringMaker.jnew_0))
    (setf (slot-value this 'f_gdNodes) (jm_getOrCreateInstance_1 (GDNodeUtil.jm_getInstance_0) 1))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_gdGlobalsSpecialAnimation) (GDGlobalsSpecialAnimation.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_clear) nil)
  (let (_scale _scaleLayout _scaleTouchButtons)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons))
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
        (jm_reset_0 (JR.lexicalField this 'f_gdNodeStatsFactory))
        (setf (JR.lexicalField this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstanceOrCreate_0))
        (GD1GDObjectsFactory.jm_getInstanceOrCreate_0)
        (setf (JR.lexicalField this 'f_builder) (GD1SpecialAnimationBuilder.jnew_0))
        (jm_log_2 (JR.lexicalField this 'f_gdNodeStatsFactory) (JR.lexicalField this 'f_stringBuilder) this)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_processMotionEvents_0) (defgeneric jm_processMotionEvents_0 (this)))
(defmethod jm_processMotionEvents_0 ((this GD1SpecialAnimation))
  (declare (ignorable this))
  (let (_motionEventList _motionEventSize _motionGestureEvent _motionGestureInput _pressedAlready _index _scrollingMotionEventList)
  (declare (ignorable _motionEventList _motionEventSize _motionGestureEvent _motionGestureInput _pressedAlready _index _scrollingMotionEventList))
    (block jreturn
        (setf _motionEventList (aref (slot-value (JR.lexicalField this 'f_globals) 'f_motionEventListOfList) (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex)))
        (setf _motionEventSize (jm_size_0 _motionEventList))
        (setf _motionGestureEvent nil)
        (setf _motionGestureInput nil)
        (setf _pressedAlready nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _motionEventSize) do
                (block jcontinue
            (setf _motionGestureEvent (jm_get_1 _motionEventList _index))
            (setf _motionGestureInput (jm_getMotionGesture_0 _motionGestureEvent))
            (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput) _motionGestureInput)
                (setf _pressedAlready t))
                (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                (progn
                (if _pressedAlready
                    (progn
                    (setf _motionEventSize _index)
                    (return-from jbreak)))
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput) _motionGestureInput))))
            (jm_processMotion_2 (slot-value (JR.lexicalField this 'f_globals) 'f_lastPointGDNode) _motionGestureEvent (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput))
            (jm_processMotion_2 (slot-value (JR.lexicalField this 'f_globals) 'f_mouseButtonGDNode_22392) _motionGestureEvent (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput))
            (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                (progn
                (jm_processReleased_0 (slot-value (JR.lexicalField this 'f_globals) 'f_mouseButtonGDNode_22392)))))
                (setf _index (JR.i32 (+ _index 1))))))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _motionEventSize) do
                (block jcontinue
            (jm_removeAt_1 _motionEventList 0))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf _scrollingMotionEventList (aref (slot-value (JR.lexicalField this 'f_globals) 'f_scrollingMotionEventListOfList) (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex)))
        (setf _motionEventSize (jm_size_0 _scrollingMotionEventList))
        (setf _pressedAlready nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _motionEventSize) do
                (block jcontinue
            (setf _motionGestureEvent (jm_get_1 _scrollingMotionEventList _index))
            (setf _motionGestureInput (jm_getMotionGesture_0 _motionGestureEvent))
            (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput) _motionGestureInput)
                (setf _pressedAlready t))
                (if (eq _motionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                (progn
                (if _pressedAlready
                    (progn
                    (setf _motionEventSize _index)
                    (return-from jbreak)))
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastScrollingMotionGestureInput) _motionGestureInput)))))
                (setf _index (JR.i32 (+ _index 1))))))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _motionEventSize) do
                (block jcontinue
            (jm_removeAt_1 _scrollingMotionEventList 0))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GD1SpecialAnimation))
  (declare (ignorable this))
  (let (_size _gameLayer _index)
  (declare (ignorable _size _gameLayer _index))
    (block jreturn
        (handler-case (progn
            (jm_loop_0 (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper))
            (if (= (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex) 0)
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex) 1)
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_inUseMotionEventListIndex) 0))
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_processingMotionEventListIndex) 0)
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_inUseMotionEventListIndex) 1)))
            (if (= (slot-value (JR.lexicalField this 'f_globals) 'f_processingScrollingMotionEventListIndex) 0)
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_processingScrollingMotionEventListIndex) 1)
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_inUseScrollingMotionEventListIndex) 0))
                (progn
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_processingScrollingMotionEventListIndex) 0)
                (setf (slot-value (JR.lexicalField this 'f_globals) 'f_inUseScrollingMotionEventListIndex) 1)))
            (jm_processMotionEvents_0 this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            (jm_process_0 (JR.lexicalField this 'f_gdNodes))
            (jm_process_1 (JR.lexicalField this 'f_gdGlobalsSpecialAnimation) (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22250)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22387)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22424)))
            (setf _size 0)
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (if (not (eq (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList) 'f_objectArray) (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_OBJECT_ARRAY)))
                (progn
                (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList)))
                (setf _gameLayer nil)
                (progn
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index _size) do
                        (block jcontinue
                    (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList) _index))
                    (jm_process_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta))
                    (jm_animate_1 _gameLayer (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_timeDelta)))
                        (setf _index (JR.i32 (+ _index 1))))))))
            (setf (slot-value (slot-value (JR.lexicalField this 'f_gdUtil) 'f_globalsGameTickTimeDelayHelper) 'f_lastStartTime) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GD1SpecialAnimation) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_basicColorUtil)
  (declare (ignorable _basicColorUtil))
    (block jreturn
        (setf _basicColorUtil (BasicColorSetUtil.jm_getInstance_0))
        (jm_setBasicColorP3_3 _basicColorUtil _graphics (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)))
        (jm_textObjectText1_2 this _x _y)
        (jm_textObjectText2_2 this _x _y)
        (jm_textObjectText4_2 this _x _y)
        (jm_textObjectText5_2 this _x _y))))

    
(unless (fboundp 'jm_textObjectText1_2) (defgeneric jm_textObjectText1_2 (this p1 p2)))
(defmethod jm_textObjectText1_2 ((this GD1SpecialAnimation) _x _y)
  (declare (ignorable this _x _y))
  (let (_TitleSize _TitleGDGameLayer _TitleGDobject _TitleX _TitleY _TitleRectangle)
  (declare (ignorable _TitleSize _TitleGDGameLayer _TitleGDobject _TitleX _TitleY _TitleRectangle))
    (block jreturn
        (setf _TitleSize (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleRectangleList)))
        (if (/= _TitleSize 0)
            (progn
            (setf _TitleGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList) 0))
            (setf _TitleGDobject (slot-value _TitleGDGameLayer 'f_gdObject))
            (setf _TitleX (JR.i32 (+ _x (slot-value _TitleGDobject 'f_xP))))
            (setf _TitleY (JR.i32 (+ _y (slot-value _TitleGDobject 'f_yP))))
            (setf _TitleRectangle (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _TitleX _TitleY) (jm_Width_1 _TitleGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics)) (jm_Height_1 _TitleGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))))
            (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleRectangleList) _TitleRectangle))))))

    
(unless (fboundp 'jm_textObjectText2_2) (defgeneric jm_textObjectText2_2 (this p1 p2)))
(defmethod jm_textObjectText2_2 ((this GD1SpecialAnimation) _x _y)
  (declare (ignorable this _x _y))
  (let (_Instruction2Size _Instruction2GDGameLayer _Instruction2GDobject _Instruction2X _Instruction2Y _Instruction2Rectangle)
  (declare (ignorable _Instruction2Size _Instruction2GDGameLayer _Instruction2GDobject _Instruction2X _Instruction2Y _Instruction2Rectangle))
    (block jreturn
        (setf _Instruction2Size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2RectangleList)))
        (if (/= _Instruction2Size 0)
            (progn
            (setf _Instruction2GDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList) 0))
            (setf _Instruction2GDobject (slot-value _Instruction2GDGameLayer 'f_gdObject))
            (setf _Instruction2X (JR.i32 (+ _x (slot-value _Instruction2GDobject 'f_xP))))
            (setf _Instruction2Y (JR.i32 (+ _y (slot-value _Instruction2GDobject 'f_yP))))
            (setf _Instruction2Rectangle (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _Instruction2X _Instruction2Y) (jm_Width_1 _Instruction2GDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics)) (jm_Height_1 _Instruction2GDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))))
            (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2RectangleList) _Instruction2Rectangle))))))

    
(unless (fboundp 'jm_textObjectText4_2) (defgeneric jm_textObjectText4_2 (this p1 p2)))
(defmethod jm_textObjectText4_2 ((this GD1SpecialAnimation) _x _y)
  (declare (ignorable this _x _y))
  (let (_Instruction1Size _Instruction1GDGameLayer _Instruction1GDobject _Instruction1X _Instruction1Y _Instruction1Rectangle)
  (declare (ignorable _Instruction1Size _Instruction1GDGameLayer _Instruction1GDobject _Instruction1X _Instruction1Y _Instruction1Rectangle))
    (block jreturn
        (setf _Instruction1Size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1RectangleList)))
        (if (/= _Instruction1Size 0)
            (progn
            (setf _Instruction1GDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList) 0))
            (setf _Instruction1GDobject (slot-value _Instruction1GDGameLayer 'f_gdObject))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            (setf _Instruction1X (JR.i32 (+ _x (slot-value _Instruction1GDobject 'f_xP))))
            (setf _Instruction1Y (JR.i32 (+ _y (slot-value _Instruction1GDobject 'f_yP))))
            (setf _Instruction1Rectangle (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _Instruction1X _Instruction1Y) (jm_Width_1 _Instruction1GDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics)) (jm_Height_1 _Instruction1GDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))))
            (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1RectangleList) _Instruction1Rectangle))))))

    
(unless (fboundp 'jm_textObjectText5_2) (defgeneric jm_textObjectText5_2 (this p1 p2)))
(defmethod jm_textObjectText5_2 ((this GD1SpecialAnimation) _x _y)
  (declare (ignorable this _x _y))
  (let (_Instruction1bSize _Instruction1bGDGameLayer _Instruction1bGDobject _Instruction1bX _Instruction1bY _Instruction1bRectangle)
  (declare (ignorable _Instruction1bSize _Instruction1bGDGameLayer _Instruction1bGDobject _Instruction1bX _Instruction1bY _Instruction1bRectangle))
    (block jreturn
        (setf _Instruction1bSize (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bRectangleList)))
        (if (/= _Instruction1bSize 0)
            (progn
            (setf _Instruction1bGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList) 0))
            (setf _Instruction1bGDobject (slot-value _Instruction1bGDGameLayer 'f_gdObject))
            (setf _Instruction1bX (JR.i32 (+ _x (slot-value _Instruction1bGDobject 'f_xP))))
            (setf _Instruction1bY (JR.i32 (+ _y (slot-value _Instruction1bGDobject 'f_yP))))
            (setf _Instruction1bRectangle (Rectangle.jnew_3 (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _Instruction1bX _Instruction1bY) (jm_Width_1 _Instruction1bGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics)) (jm_Height_1 _Instruction1bGDobject (slot-value (JR.lexicalField this 'f_globals) 'f_graphics))))
            (jm_add_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bRectangleList) _Instruction1bRectangle))))))

    
(unless (fboundp 'jm_open_0) (defgeneric jm_open_0 (this)))
(defmethod jm_open_0 ((this GD1SpecialAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_addListenerInterface_1 (BasicMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (jm_addListenerInterface_1 (MovedMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (jm_addListenerInterface_1 (ScrolledMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (jm_open_0 (GDFormInputProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this GD1SpecialAnimation))
  (declare (ignorable this))
  (let (_motionEventListOfList _size _motionEventList _index)
  (declare (ignorable _motionEventListOfList _size _motionEventList _index))
    (block jreturn
        (jm_close_0 (GDFormInputProcessor.jm_getInstance_0))
        (jm_removeListener_1 (MovedMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (jm_removeListener_1 (BasicMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (jm_removeListener_1 (ScrolledMotionGesturesHandler.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint))
        (setf _motionEventListOfList (slot-value (JR.lexicalField this 'f_globals) 'f_motionEventListOfList))
        (setf _size (length _motionEventListOfList))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _motionEventList (aref _motionEventListOfList _index))
            (jm_clear_0 _motionEventList))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastMotionGestureInput) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_NO_MOTION)))))

    
(unless (fboundp 'jm_reinitInstances_0) (defgeneric jm_reinitInstances_0 (this)))
(defmethod jm_reinitInstances_0 ((this GD1SpecialAnimation))
  (declare (ignorable this))
  (let (_abToGBUtil _allBinaryGameLayerManager _size _gameLayer _index)
  (declare (ignorable _abToGBUtil _allBinaryGameLayerManager _size _gameLayer _index))
    (block jreturn
        (if (not (JR.lexicalField this 'f_clear))
            (progn
            (return-from jreturn)))
        (jm_reset_0 (JR.lexicalField this 'f_globals))
        (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
        (setf _size 0)
        (setf _gameLayer nil)
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDInstanceGDGameLayerList))
        (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDInstanceGDGameLayerList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (&lt; _index _size) do
                (block jcontinue
            (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDInstanceGDGameLayerList) _index))
            (jm_add_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _gameLayer)) _gameLayer)
            (jm_reset_0 (slot-value _gameLayer 'f_gdObject))
            (jm_setAllBinaryGameLayerManager_1 _gameLayer _allBinaryGameLayerManager)
            (jm_insert_1 _allBinaryGameLayerManager _gameLayer))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addAllList_1 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList) (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDInstanceGDGameLayerList))
        (jm_build_0 (JR.lexicalField this 'f_builder))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "This layout should not be the highscore layout" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_highscoreSubmissionComplete) nil)
        (setf (JR.lexicalField this 'f_clear) nil))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD1SpecialAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_clear) t)
        (jm_reset_0 (GDFormInputProcessor.jm_getInstance_0))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_BackgroundCacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleRectangleList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_TitleCacheGDGameLayerList))
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1GDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1RectangleList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1CacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2GDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2RectangleList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction2CacheGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bGDGameLayerList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bRectangleList))
        (jm_clear_0 (slot-value (JR.lexicalField this 'f_globals) 'f_Instruction1bCacheGDGameLayerList))
        (jm_clear_0 (JR.lexicalField this 'f_gdNodes)))))

    
(unless (fboundp 'jm_getGlobals_0) (defgeneric jm_getGlobals_0 (this)))
(defmethod jm_getGlobals_0 ((this GD1SpecialAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_globals)))))
(JR.inheritStatics "GD1SpecialAnimation" "GDSpecialAnimation")


(JR.classPackage "GD1SpecialAnimation" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
