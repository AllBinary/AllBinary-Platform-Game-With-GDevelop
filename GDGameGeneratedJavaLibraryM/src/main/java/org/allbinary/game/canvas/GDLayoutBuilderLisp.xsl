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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutBuilder name=Phase1
(defclass GD0SpecialAnimationBuilder (SpecialAnimation)
  ((f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_objectStrings :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdGlobalsObjectsFactory :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defclass GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener (GDMotionGestureEventListener)
  ((f_gameGlobalsFactory :initform nil)
   (f_globals :initform nil)))

(defun GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener)))
    (JR.rememberOuter this)
    (GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jinit_0 this)
    this))

(defun GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jinit_0 (this)
  (JR.superInit "GDMotionGestureEventListener" 0 this)
            (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
            (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
  this)

            
(unless (fboundp 'jm_onMotionGestureEvent_1) (defgeneric jm_onMotionGestureEvent_1 (this p1)))
(defmethod jm_onMotionGestureEvent_1 ((this GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let (_logUtil _commonStrings)
  (declare (ignorable _logUtil _commonStrings))
    (block jreturn
                (handler-case (progn
                    (if (not (JR.lexicalField this 'f_initialized))
                        (progn
                        (return-from jreturn)))
                    (setf (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_point) (jm_getCurrentPoint_0 _motionGestureEvent))
                    (jm_add_1 (aref (slot-value (JR.lexicalField this 'f_globals) 'f_motionEventListOfList) (slot-value (JR.lexicalField this 'f_globals) 'f_inUseMotionEventListIndex)) _motionGestureEvent)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                    (setf _logUtil (LogUtil.jm_getInstance_0))
                    (setf _commonStrings (CommonStrings.jm_getInstance_0))
                    (jm_put_4 _logUtil (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_PROCESS) _e))) (t (error jcaught))))))))

            
(unless (fboundp 'jm_onScrolledMotionGestureEvent_1) (defgeneric jm_onScrolledMotionGestureEvent_1 (this p1)))
(defmethod jm_onScrolledMotionGestureEvent_1 ((this GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn
                (jm_add_1 (aref (slot-value (JR.lexicalField this 'f_globals) 'f_scrollingMotionEventListOfList) (slot-value (JR.lexicalField this 'f_globals) 'f_inUseScrollingMotionEventListIndex)) _motionGestureEvent))))
(JR.inheritStatics "GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" "GDMotionGestureEventListener")


    
(unless (fboundp 'jm_createSpecialAnimationImageResources_0) (defgeneric jm_createSpecialAnimationImageResources_0 (this)))
(defmethod jm_createSpecialAnimationImageResources_0 ((this GD0SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD0SpecialAnimationImageResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "GD0SpecialAnimationImageResources") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createSpecialAnimationTouchImageResources_0) (defgeneric jm_createSpecialAnimationTouchImageResources_0 (this)))
(defmethod jm_createSpecialAnimationTouchImageResources_0 ((this GD0SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD0SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "GD0SpecialAnimationTouchImageResources") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createSpecialAnimationGDResources_0) (defgeneric jm_createSpecialAnimationGDResources_0 (this)))
(defmethod jm_createSpecialAnimationGDResources_0 ((this GD0SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD0SpecialAnimationGDResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createGlobalSpecialAnimationImageResources_0) (defgeneric jm_createGlobalSpecialAnimationImageResources_0 (this)))
(defmethod jm_createGlobalSpecialAnimationImageResources_0 ((this GD0SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "GDGlobalSpecialAnimationImageResources") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createGlobalsSpecialAnimationGDResources_0) (defgeneric jm_createGlobalsSpecialAnimationGDResources_0 (this)))
(defmethod jm_createGlobalsSpecialAnimationGDResources_0 ((this GD0SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GDGlobalsGDResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(defun GD0SpecialAnimationBuilder.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationBuilder)))
    (GD0SpecialAnimationBuilder.jinit_0 this)
    this))

(defun GD0SpecialAnimationBuilder.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _logUtil _commonStrings _externalEventNodes _externalLayoutNodes _externalActionNodes _externalConditionNodes _externalOtherEventNodes _externalObjectEventNodes _actionNodes _conditionNodes _otherEventNodes _objectEventNodes _nodeArray _size _globalImageResources _imageResources _touchImageResources _globalResources _resources)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _logUtil _commonStrings _externalEventNodes _externalLayoutNodes _externalActionNodes _externalConditionNodes _externalOtherEventNodes _externalObjectEventNodes _actionNodes _conditionNodes _otherEventNodes _objectEventNodes _nodeArray _size _globalImageResources _imageResources _touchImageResources _globalResources _resources))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_objectStrings) (GDObjectStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdGlobalsObjectsFactory) (GDGlobalsGDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0)) nil)
        (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons 1.0f0)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) ":GD0SpecialAnimationBuilder scale: ") _scale)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        nil
        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint) (let ((*JR.enclosingInstance* this)) (GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastPointGDNode) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationBuilder_1))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (return-from jreturn t))))))) (JR.superInit "GDNode" 1 janon (JR.i32 (- 14489))) (let ((this janon)) (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) ) janon))
        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_mouseButtonGDNode_19564) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationBuilder_2))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (return-from jreturn (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19564)) _motionGestureEvent _lastMotionGestureInput)))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (return-from jreturn (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19564)))))))))) (JR.superInit "GDNode" 1 janon (JR.i32 (- 19564))) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) ) janon))
        (setf _externalEventNodes nil)
        (setf _externalLayoutNodes nil)
        (setf _externalActionNodes nil)
        (setf _externalConditionNodes nil)
        (setf _externalOtherEventNodes nil)
        (setf _externalObjectEventNodes nil)
        (setf _actionNodes nil)
        (setf _conditionNodes nil)
        (setf _otherEventNodes nil)
        (setf _objectEventNodes nil)
        (setf _nodeArray (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray))
        (setf _size (length _nodeArray))
        (setf _globalImageResources (jm_createGlobalSpecialAnimationImageResources_0 this))
        (setf _imageResources (jm_createSpecialAnimationImageResources_0 this))
        (setf _touchImageResources (jm_createSpecialAnimationTouchImageResources_0 this))
        (setf _globalResources (jm_createGlobalsSpecialAnimationGDResources_0 this))
        (setf _resources (jm_createSpecialAnimationGDResources_0 this))
        (setf _externalEventNodes (GD0SpecialAnimationExternalEventGDNodes.jm_getInstance_0))
        (setf _externalLayoutNodes (GD0SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0))
        (setf _externalActionNodes (GD0SpecialAnimationExternalActionGDNodes.jm_getInstance_0))
        (setf _externalConditionNodes (GD0SpecialAnimationExternalConditionGDNodes.jm_getInstance_0))
        (setf _externalOtherEventNodes (GD0SpecialAnimationExternalOtherEventGDNodes.jm_getInstance_0))
        (setf _externalObjectEventNodes (GD0SpecialAnimationExternalObjectEventGDNodes.jm_getInstance_0))
        (setf _actionNodes (GD0SpecialAnimationActionGDNodes.jm_getInstance_0))
        (setf _conditionNodes (GD0SpecialAnimationConditionGDNodes.jm_getInstance_0))
        (setf _otherEventNodes (GD0SpecialAnimationOtherEventGDNodes.jm_getInstance_0))
        (setf _objectEventNodes (GD0SpecialAnimationObjectEventGDNodes.jm_getInstance_0))
        (handler-case (progn
            (jm_init_2 (GD0Game0CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD0Game1CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD0Game2CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD0Game3CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD0Game4CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD0Game5CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD0Game6CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD0Game7CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD0Game8CreateInstance.jm_getInstance_0) _imageResources _resources)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (jm_build_0 this)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_build_0) (defgeneric jm_build_0 (this)))
(defmethod jm_build_0 ((this GD0SpecialAnimationBuilder))
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _tempGameLayerUtil _nodeList19171 _nodeList20149 _nodeList20263 _nodeList20359 _nodeList20608 _nodeList20882)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _tempGameLayerUtil _nodeList19171 _nodeList20149 _nodeList20263 _nodeList20359 _nodeList20608 _nodeList20882))
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _tempGameLayerUtil (TempGameLayerUtil.jm_getInstance_0))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>)))
            (setf _nodeList19171 (BasicArrayListD.jnew_0))
            (setf _nodeList20149 (BasicArrayListD.jnew_0))
            (setf _nodeList20263 (BasicArrayListD.jnew_0))
            (setf _nodeList20359 (BasicArrayListD.jnew_0))
            (setf _nodeList20608 (BasicArrayListD.jnew_0))
            (setf _nodeList20882 (BasicArrayListD.jnew_0))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19911)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19973)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20035)))
            (if (null (aref (slot-value (JR.lexicalField this 'f_globals) 'f_anyKeyProcessorArray) 0))
                (progn
                (setf (aref (slot-value (JR.lexicalField this 'f_globals) 'f_anyKeyProcessorArray) 0) (GameInputProcessor.jm_getInstance_0))))
            (GameInputProcessorUtil.jm_init_1 (slot-value (JR.lexicalField this 'f_globals) 'f_inputProcessorArray))
            (GameInputProcessorUtil.jm_init_1 (slot-value (JR.lexicalField this 'f_globals) 'f_unmappedInputProcessorArray))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "DepartScene - completed newCanvas is now false" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (setf (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_newCanvas) nil)
            (setf (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint) 'f_initialized) t)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS)))))
(JR.inheritStatics "GD0SpecialAnimationBuilder" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationBuilder" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationBuilder_1 (GDNode) ((jcallbacks :initform #()) (f_touchMotionGestureFactory :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil)))
(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationBuilder_1) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 0) this _motionGestureEvent _lastMotionGestureInput))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationBuilder_2 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil)))
(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationBuilder_2) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 0) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processReleased_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationBuilder_2)) (funcall (aref (slot-value this 'jcallbacks) 1) this))

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutBuilder name=Title
(defclass GD1SpecialAnimationBuilder (SpecialAnimation)
  ((f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_objectStrings :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdGlobalsObjectsFactory :initform nil)
   (f_gdObjectsFactory :initform nil)))

(defclass GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener (GDMotionGestureEventListener)
  ((f_gameGlobalsFactory :initform nil)
   (f_globals :initform nil)))

(defun GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener)))
    (JR.rememberOuter this)
    (GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jinit_0 this)
    this))

(defun GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jinit_0 (this)
  (JR.superInit "GDMotionGestureEventListener" 0 this)
            (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
            (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
  this)

            
(unless (fboundp 'jm_onMotionGestureEvent_1) (defgeneric jm_onMotionGestureEvent_1 (this p1)))
(defmethod jm_onMotionGestureEvent_1 ((this GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let (_logUtil _commonStrings)
  (declare (ignorable _logUtil _commonStrings))
    (block jreturn
                (handler-case (progn
                    (if (not (JR.lexicalField this 'f_initialized))
                        (progn
                        (return-from jreturn)))
                    (setf (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_point) (jm_getCurrentPoint_0 _motionGestureEvent))
                    (jm_add_1 (aref (slot-value (JR.lexicalField this 'f_globals) 'f_motionEventListOfList) (slot-value (JR.lexicalField this 'f_globals) 'f_inUseMotionEventListIndex)) _motionGestureEvent)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                    (setf _logUtil (LogUtil.jm_getInstance_0))
                    (setf _commonStrings (CommonStrings.jm_getInstance_0))
                    (jm_put_4 _logUtil (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_PROCESS) _e))) (t (error jcaught))))))))

            
(unless (fboundp 'jm_onScrolledMotionGestureEvent_1) (defgeneric jm_onScrolledMotionGestureEvent_1 (this p1)))
(defmethod jm_onScrolledMotionGestureEvent_1 ((this GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn
                (jm_add_1 (aref (slot-value (JR.lexicalField this 'f_globals) 'f_scrollingMotionEventListOfList) (slot-value (JR.lexicalField this 'f_globals) 'f_inUseScrollingMotionEventListIndex)) _motionGestureEvent))))
(JR.inheritStatics "GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener" "GDMotionGestureEventListener")


    
(unless (fboundp 'jm_createSpecialAnimationImageResources_0) (defgeneric jm_createSpecialAnimationImageResources_0 (this)))
(defmethod jm_createSpecialAnimationImageResources_0 ((this GD1SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD1SpecialAnimationImageResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "GD1SpecialAnimationImageResources") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createSpecialAnimationTouchImageResources_0) (defgeneric jm_createSpecialAnimationTouchImageResources_0 (this)))
(defmethod jm_createSpecialAnimationTouchImageResources_0 ((this GD1SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD1SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "GD1SpecialAnimationTouchImageResources") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createSpecialAnimationGDResources_0) (defgeneric jm_createSpecialAnimationGDResources_0 (this)))
(defmethod jm_createSpecialAnimationGDResources_0 ((this GD1SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GD1SpecialAnimationGDResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createGlobalSpecialAnimationImageResources_0) (defgeneric jm_createGlobalSpecialAnimationImageResources_0 (this)))
(defmethod jm_createGlobalSpecialAnimationImageResources_0 ((this GD1SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "GDGlobalSpecialAnimationImageResources") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_createGlobalsSpecialAnimationGDResources_0) (defgeneric jm_createGlobalsSpecialAnimationGDResources_0 (this)))
(defmethod jm_createGlobalsSpecialAnimationGDResources_0 ((this GD1SpecialAnimationBuilder))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (return-from jreturn (GDGlobalsGDResources.jm_getInstanceOrCreate_0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (return-from jreturn nil))))

    
(defun GD1SpecialAnimationBuilder.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationBuilder)))
    (GD1SpecialAnimationBuilder.jinit_0 this)
    this))

(defun GD1SpecialAnimationBuilder.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _logUtil _commonStrings _externalEventNodes _externalLayoutNodes _externalActionNodes _externalConditionNodes _externalOtherEventNodes _externalObjectEventNodes _actionNodes _conditionNodes _otherEventNodes _objectEventNodes _nodeArray _size _globalImageResources _imageResources _touchImageResources _globalResources _resources)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _logUtil _commonStrings _externalEventNodes _externalLayoutNodes _externalActionNodes _externalConditionNodes _externalOtherEventNodes _externalObjectEventNodes _actionNodes _conditionNodes _otherEventNodes _objectEventNodes _nodeArray _size _globalImageResources _imageResources _touchImageResources _globalResources _resources))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_objectStrings) (GDObjectStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdGlobalsObjectsFactory) (GDGlobalsGDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0)) nil)
        (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
        (setf _scaleLayout 1)
        (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) ":GD1SpecialAnimationBuilder scale: ") _scale)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint) (let ((*JR.enclosingInstance* this)) (GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener.jnew_0)))
        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_lastPointGDNode) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationBuilder_1))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (return-from jreturn t))))))) (JR.superInit "GDNode" 1 janon (JR.i32 (- 21310))) (let ((this janon)) (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) ) janon))
        (setf (slot-value (JR.lexicalField this 'f_globals) 'f_mouseButtonGDNode_22392) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationBuilder_2))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (return-from jreturn (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22392)) _motionGestureEvent _lastMotionGestureInput)))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (return-from jreturn (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22392)))))))))) (JR.superInit "GDNode" 1 janon (JR.i32 (- 22392))) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) ) janon))
        (setf _externalEventNodes nil)
        (setf _externalLayoutNodes nil)
        (setf _externalActionNodes nil)
        (setf _externalConditionNodes nil)
        (setf _externalOtherEventNodes nil)
        (setf _externalObjectEventNodes nil)
        (setf _actionNodes nil)
        (setf _conditionNodes nil)
        (setf _otherEventNodes nil)
        (setf _objectEventNodes nil)
        (setf _nodeArray (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray))
        (setf _size (length _nodeArray))
        (setf _globalImageResources (jm_createGlobalSpecialAnimationImageResources_0 this))
        (setf _imageResources (jm_createSpecialAnimationImageResources_0 this))
        (setf _touchImageResources (jm_createSpecialAnimationTouchImageResources_0 this))
        (setf _globalResources (jm_createGlobalsSpecialAnimationGDResources_0 this))
        (setf _resources (jm_createSpecialAnimationGDResources_0 this))
        (setf _externalEventNodes (GD1SpecialAnimationExternalEventGDNodes.jm_getInstance_0))
        (setf _externalLayoutNodes (GD1SpecialAnimationExternalLayoutGDNodes.jm_getInstance_0))
        (setf _externalActionNodes (GD1SpecialAnimationExternalActionGDNodes.jm_getInstance_0))
        (setf _externalConditionNodes (GD1SpecialAnimationExternalConditionGDNodes.jm_getInstance_0))
        (setf _externalOtherEventNodes (GD1SpecialAnimationExternalOtherEventGDNodes.jm_getInstance_0))
        (setf _externalObjectEventNodes (GD1SpecialAnimationExternalObjectEventGDNodes.jm_getInstance_0))
        (setf _actionNodes (GD1SpecialAnimationActionGDNodes.jm_getInstance_0))
        (setf _conditionNodes (GD1SpecialAnimationConditionGDNodes.jm_getInstance_0))
        (setf _otherEventNodes (GD1SpecialAnimationOtherEventGDNodes.jm_getInstance_0))
        (setf _objectEventNodes (GD1SpecialAnimationObjectEventGDNodes.jm_getInstance_0))
        (handler-case (progn
            (jm_init_2 (GD1Game0CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD1Game1CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD1Game2CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD1Game3CreateInstance.jm_getInstance_0) _imageResources _resources)
            (jm_init_2 (GD1Game4CreateInstance.jm_getInstance_0) _imageResources _resources)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))
        (jm_build_0 this)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_build_0) (defgeneric jm_build_0 (this)))
(defmethod jm_build_0 ((this GD1SpecialAnimationBuilder))
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _tempGameLayerUtil)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _tempGameLayerUtil))
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (setf _tempGameLayerUtil (TempGameLayerUtil.jm_getInstance_0))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22250)))
            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22429)))
            (if (null (aref (slot-value (JR.lexicalField this 'f_globals) 'f_anyKeyProcessorArray) 0))
                (progn
                (setf (aref (slot-value (JR.lexicalField this 'f_globals) 'f_anyKeyProcessorArray) 0) (GameInputProcessor.jm_getInstance_0))))
            (GameInputProcessorUtil.jm_init_1 (slot-value (JR.lexicalField this 'f_globals) 'f_inputProcessorArray))
            (GameInputProcessorUtil.jm_init_1 (slot-value (JR.lexicalField this 'f_globals) 'f_unmappedInputProcessorArray))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "DepartScene - completed newCanvas is now false" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (setf (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_newCanvas) nil)
            (setf (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_eventListenerInterfaceLastPoint) 'f_initialized) t)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS)))))
(JR.inheritStatics "GD1SpecialAnimationBuilder" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationBuilder" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationBuilder_1 (GDNode) ((jcallbacks :initform #()) (f_touchMotionGestureFactory :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil)))
(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationBuilder_1) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 0) this _motionGestureEvent _lastMotionGestureInput))

(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationBuilder_2 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil)))
(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationBuilder_2) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 0) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processReleased_0 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationBuilder_2)) (funcall (aref (slot-value this 'jcallbacks) 1) this))

</xsl:text>
</xsl:template>
</xsl:stylesheet>
