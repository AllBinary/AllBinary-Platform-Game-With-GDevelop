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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutCondition name=Phase1
(defclass GD0SpecialAnimationConditionGDNodes (SpecialAnimation)
  ((f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_stringUtil :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_touchScreenFactory :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_groupLayerManagerListener :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdNodes :initform nil)
   (f_objectStrings :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)
   (f_resources :initform nil)))

(defvar GD0SpecialAnimationConditionGDNodes.jcell_instance :jnone)
(defun GD0SpecialAnimationConditionGDNodes.jstatic_instance ()
  (when (eq GD0SpecialAnimationConditionGDNodes.jcell_instance :jnone) (setf GD0SpecialAnimationConditionGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0SpecialAnimationConditionGDNodes.jcell_instance)
(defun (setf GD0SpecialAnimationConditionGDNodes.jstatic_instance) (value) (setf GD0SpecialAnimationConditionGDNodes.jcell_instance value))

    
(defun GD0SpecialAnimationConditionGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0SpecialAnimationConditionGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0SpecialAnimationConditionGDNodes.jstatic_instance) (GD0SpecialAnimationConditionGDNodes.jnew_0))))
        (return-from jreturn (GD0SpecialAnimationConditionGDNodes.jstatic_instance)))))

    
(defun GD0SpecialAnimationConditionGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD0SpecialAnimationConditionGDNodes)))
    (GD0SpecialAnimationConditionGDNodes.jinit_0 this)
    this))

(defun GD0SpecialAnimationConditionGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _gdObject _NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> _NODE_17961 _NODE_17981 _result _NODE_18246 _NODE_18306 _NODE_18380 _NODE_18461 _Invader1GDGameLayer _Invader1 _NODE_18463 _NODE_18481 _NODE_18615 _Invader2GDGameLayer _Invader2 _NODE_18617 _NODE_18635 _NODE_18775 _Invader3GDGameLayer _Invader3 _NODE_18777 _NODE_18795 _EnemyGDGameLayer _Enemy _NODE_18975 _NODE_19034 _NODE_19077 _EnemySize2 _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer _EnemyIndex2 _BaseGDGameLayerList _BaseGDGameLayer25 _Base25 _sizeG _EnemyGDGameLayerList _indexG _NODE_19171 _NODE_19241 _NODE_19301 _NODE_19361 _NODE_19421 _NODE_19481 _NODE_19564 _size _point _NODE_19657 _ShipGDGameLayer _Ship _NODE_19681 _NODE_19724 _NODE_19748 _NODE_19791 _NODE_19815 _NODE_19911 _NODE_19930 _NODE_19973 _NODE_19992 _NODE_20035 _NODE_20054 _EnemySize3 _EnemyIndex3 _BulletGDGameLayerList _BulletGDGameLayer _Bullet _sizeG25 _EnemyGDGameLayerList25 _EnemyGDGameLayer25 _Enemy25 _indexG25 _NODE_20149 _BombGDGameLayerList _BombGDGameLayer25 _Bomb25 _NODE_20263 _NODE_20359 _NODE_20460 _BombGDGameLayer _Bomb _NODE_20548 _NODE_20608 _NODE_20727 _NODE_20749 _NODE_20833 _BulletGDGameLayer25 _Bullet25 _UFOGDGameLayerList _UFOGDGameLayer _UFO _NODE_20882 _NODE_21019 _NODE_21177 _ShipGDGameLayerList _NODE_21179 _NODE_21198)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _gdObject _NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> _NODE_17961 _NODE_17981 _result _NODE_18246 _NODE_18306 _NODE_18380 _NODE_18461 _Invader1GDGameLayer _Invader1 _NODE_18463 _NODE_18481 _NODE_18615 _Invader2GDGameLayer _Invader2 _NODE_18617 _NODE_18635 _NODE_18775 _Invader3GDGameLayer _Invader3 _NODE_18777 _NODE_18795 _EnemyGDGameLayer _Enemy _NODE_18975 _NODE_19034 _NODE_19077 _EnemySize2 _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer _EnemyIndex2 _BaseGDGameLayerList _BaseGDGameLayer25 _Base25 _sizeG _EnemyGDGameLayerList _indexG _NODE_19171 _NODE_19241 _NODE_19301 _NODE_19361 _NODE_19421 _NODE_19481 _NODE_19564 _size _point _NODE_19657 _ShipGDGameLayer _Ship _NODE_19681 _NODE_19724 _NODE_19748 _NODE_19791 _NODE_19815 _NODE_19911 _NODE_19930 _NODE_19973 _NODE_19992 _NODE_20035 _NODE_20054 _EnemySize3 _EnemyIndex3 _BulletGDGameLayerList _BulletGDGameLayer _Bullet _sizeG25 _EnemyGDGameLayerList25 _EnemyGDGameLayer25 _Enemy25 _indexG25 _NODE_20149 _BombGDGameLayerList _BombGDGameLayer25 _Bomb25 _NODE_20263 _NODE_20359 _NODE_20460 _BombGDGameLayer _Bomb _NODE_20548 _NODE_20608 _NODE_20727 _NODE_20749 _NODE_20833 _BulletGDGameLayer25 _Bullet25 _UFOGDGameLayerList _UFOGDGameLayer _UFO _NODE_20882 _NODE_21019 _NODE_21177 _ShipGDGameLayerList _NODE_21179 _NODE_21198))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_touchScreenFactory) (TouchScreenFactory.jm_getInstance_0))
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_groupLayerManagerListener) (GroupLayerManagerListener.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodes) (jm_getOrCreateInstance_1 (GDNodeUtil.jm_getInstance_0) 0))
    (setf (slot-value this 'f_objectStrings) (GDObjectStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD0GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_resources) (GD0SpecialAnimationGDResources.jm_getInstance_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _scale (slot-value (GD0LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons 1.0f0)
            (setf _NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_1))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_newCanvas)
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                        (return-from jreturn t)))
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon </xsl:text><xsl:value-of select="$node17119"/><xsl:text>) (let ((this janon)) (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>) "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,") ) janon))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "</xsl:text><xsl:value-of select="$node17119"/><xsl:text>"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)) _NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
            (setf _NODE_17961 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_2))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_invader1Count) 9)
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_invader1Count) 9)
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_17961)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 17961) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_17961) "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17961))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17961"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17961)) _NODE_17961)
            (setf _NODE_17981 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_3))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_invader1Count) 9)
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_invader1Count) 9)
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_17981)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 17981) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_17981) "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17981))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "17981"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_17981)) _NODE_17981)
            (setf _NODE_18246 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_4))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (if (= (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_controlsTimeoutTime) (JR.i64 (- 1)))
                        (progn
                        (setf _result t))
                        (progn
                        nil))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index) (declare (ignorable janonSelf _index)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processIndexStats_1) janonSelf _index)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18246)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18246) (let ((this janon)) (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18246) "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18246))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18246"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18246)) _NODE_18246)
            (setf _NODE_18306 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_5))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_controlsTimeoutTime) (JR.i64 (- (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime) 3000)))
                        (progn
                        (setf _result t))
                        (progn
                        nil))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index) (declare (ignorable janonSelf _index)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processIndexStats_1) janonSelf _index)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18306)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18306) (let ((this janon)) (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18306) "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18306))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18306"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18306)) _NODE_18306)
            (setf _NODE_18380 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_6))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_InvaderTimerTimeDelayHelper) 'f_delay) (JR.i32 (JR.idiv (JR.i32 (* 1000 (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_delayNominator)))) (jm_GlobalVariable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_defaultDenominator)))))
                    (if (jm_isTime_1 (slot-value (JR.lexicalField this 'f_globals) 'f_InvaderTimerTimeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil))))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18380)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18380) (let ((this janon)) (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_resources) (GD0SpecialAnimationGDResources.jm_getInstance_0)) (setf (slot-value this 'f_EVENT_AS_STRING_18375) "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=") (setf (slot-value this 'f_CONDITION_AS_STRING_18380) "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18380))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18380"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18380)) _NODE_18380)
            (setf _NODE_18461 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result t)
                    (if (not (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18463))))
                        (progn
                        (setf _result nil)))
                    (if (not (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18481))))
                        (progn
                        (setf _result nil)))
                    (if _result
                        (progn
                        (jm_processSub_0 this)))
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (setf _result t)
                    (if (not (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18463)) _motionGestureEvent _lastMotionGestureInput))
                        (progn
                        (setf _result nil)))
                    (if (not (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18481)) _motionGestureEvent _lastMotionGestureInput))
                        (progn
                        (setf _result nil)))
                    (if _result
                        (progn
                        (jm_processMotionSub_2 this _motionGestureEvent _lastMotionGestureInput)))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (setf _result t)
                    (if (not (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18463)) _gameLayerArray))
                        (progn
                        (setf _result nil)))
                    (if (not (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18481)) _gameLayerArray))
                        (progn
                        (setf _result nil)))
                    (if _result
                        (progn
                        (jm_processArraySub_1 this _gameLayerArray)))
                    (return-from jreturn _result))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18506)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18528)))
                    (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18506))))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18506)))
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18528)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18506))))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18506)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                    (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18528)) _gameLayerArray)
                    (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18506))))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18461) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18461) "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18461))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18461"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18461)) _NODE_18461)
            (setf _NODE_18463 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_8))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_bombCount) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_BOMB_MAX)))
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_Invader1GDGameLayer _Invader1)
  (declare (ignorable _Invader1GDGameLayer _Invader1))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _Invader1GDGameLayer (aref _gameLayerArray 4))
                        (setf _Invader1 (slot-value _Invader1GDGameLayer 'f_gdObject))
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_bombCount) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_BOMB_MAX)))
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18463)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18463) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18463) "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18463))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18463"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18463)) _NODE_18463)
            (setf _NODE_18481 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_9))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_randomValue) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_bombFrequency)))
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_Invader1GDGameLayer _Invader1)
  (declare (ignorable _Invader1GDGameLayer _Invader1))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _Invader1GDGameLayer (aref _gameLayerArray 4))
                        (setf _Invader1 (slot-value _Invader1GDGameLayer 'f_gdObject))
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_randomValue) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_bombFrequency)))
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18481)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18481) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18481) "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18481))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18481"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18481)) _NODE_18481)
            (setf _NODE_18615 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result t)
                    (if (not (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18617))))
                        (progn
                        (setf _result nil)))
                    (if (not (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18635))))
                        (progn
                        (setf _result nil)))
                    (if _result
                        (progn
                        (jm_processSub_0 this)))
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (setf _result t)
                    (if (not (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18617)) _motionGestureEvent _lastMotionGestureInput))
                        (progn
                        (setf _result nil)))
                    (if (not (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18635)) _motionGestureEvent _lastMotionGestureInput))
                        (progn
                        (setf _result nil)))
                    (if _result
                        (progn
                        (jm_processMotionSub_2 this _motionGestureEvent _lastMotionGestureInput)))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (setf _result t)
                    (if (not (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18617)) _gameLayerArray))
                        (progn
                        (setf _result nil)))
                    (if (not (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18635)) _gameLayerArray))
                        (progn
                        (setf _result nil)))
                    (if _result
                        (progn
                        (jm_processArraySub_1 this _gameLayerArray)))
                    (return-from jreturn _result))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18660)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18682)))
                    (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18660))))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18660)))
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18682)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18660))))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18660)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                    (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18682)) _gameLayerArray)
                    (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18660))))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18615) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18615) "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18615))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18615"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18615)) _NODE_18615)
            (setf _NODE_18617 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_11))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_bombCount) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_BOMB_MAX)))
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_Invader2GDGameLayer _Invader2)
  (declare (ignorable _Invader2GDGameLayer _Invader2))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _Invader2GDGameLayer (aref _gameLayerArray 5))
                        (setf _Invader2 (slot-value _Invader2GDGameLayer 'f_gdObject))
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_bombCount) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_BOMB_MAX)))
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18617)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18617) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18617) "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18617))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18617"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18617)) _NODE_18617)
            (setf _NODE_18635 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_12))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_randomValue) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_bombFrequency)))
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_Invader2GDGameLayer _Invader2)
  (declare (ignorable _Invader2GDGameLayer _Invader2))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _Invader2GDGameLayer (aref _gameLayerArray 5))
                        (setf _Invader2 (slot-value _Invader2GDGameLayer 'f_gdObject))
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_randomValue) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_bombFrequency)))
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18635)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18635) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18635) "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18635))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18635"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18635)) _NODE_18635)
            (setf _NODE_18775 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result t)
                    (if (not (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18777))))
                        (progn
                        (setf _result nil)))
                    (if (not (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18795))))
                        (progn
                        (setf _result nil)))
                    (if _result
                        (progn
                        (jm_processSub_0 this)))
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (setf _result t)
                    (if (not (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18777)) _motionGestureEvent _lastMotionGestureInput))
                        (progn
                        (setf _result nil)))
                    (if (not (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18795)) _motionGestureEvent _lastMotionGestureInput))
                        (progn
                        (setf _result nil)))
                    (if _result
                        (progn
                        (jm_processMotionSub_2 this _motionGestureEvent _lastMotionGestureInput)))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (setf _result t)
                    (if (not (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18777)) _gameLayerArray))
                        (progn
                        (setf _result nil)))
                    (if (not (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18795)) _gameLayerArray))
                        (progn
                        (setf _result nil)))
                    (if _result
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                        (progn
                        (jm_processArraySub_1 this _gameLayerArray)))
                    (return-from jreturn _result))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18842)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18860)))
                    (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>))))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processCreate_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)))
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18842)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18860)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>))))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray))
                    (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18842)) _gameLayerArray)
                    (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18860)) _gameLayerArray)
                    (jm_processEnd_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>))))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18775) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18775) "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18775))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18775"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18775)) _NODE_18775)
            (setf _NODE_18777 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_14))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_bombCount) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_BOMB_MAX)))
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_Invader3GDGameLayer _Invader3)
  (declare (ignorable _Invader3GDGameLayer _Invader3))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _Invader3GDGameLayer (aref _gameLayerArray 6))
                        (setf _Invader3 (slot-value _Invader3GDGameLayer 'f_gdObject))
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_bombCount) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_BOMB_MAX)))
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18777)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18777) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18777) "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18777))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18777"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18777)) _NODE_18777)
            (setf _NODE_18795 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_15))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_randomValue) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_bombFrequency)))
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_Invader3GDGameLayer _Invader3)
  (declare (ignorable _Invader3GDGameLayer _Invader3))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _Invader3GDGameLayer (aref _gameLayerArray 6))
                        (setf _Invader3 (slot-value _Invader3GDGameLayer 'f_gdObject))
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_randomValue) (jm_Variable_1 (JR.lexicalField this 'f_gdUtil) (slot-value (JR.lexicalField this 'f_globals) 'f_bombFrequency)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18795)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18795) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18795) "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18795))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18795"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18795)) _NODE_18795)
            (setf _NODE_18975 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_16))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_EnemyGDGameLayer _Enemy)
  (declare (ignorable _EnemyGDGameLayer _Enemy))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _EnemyGDGameLayer (aref _gameLayerArray 0))
                        (setf _Enemy (slot-value _EnemyGDGameLayer 'f_gdObject))
                        (if (&lt; (jm_getXP_0 _EnemyGDGameLayer) 60)
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_18975)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 18975) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_18975) "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18975))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "18975"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_18975)) _NODE_18975)
            (setf _NODE_19034 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_17))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&gt; (coerce (slot-value (JR.lexicalField this 'f_globals) 'f_delayNominator) 'double-float) 0.1d0)
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_EnemyGDGameLayer _Enemy)
  (declare (ignorable _EnemyGDGameLayer _Enemy))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _EnemyGDGameLayer (aref _gameLayerArray 0))
                        (setf _Enemy (slot-value _EnemyGDGameLayer 'f_gdObject))
                        (if (&gt; (coerce (slot-value (JR.lexicalField this 'f_globals) 'f_delayNominator) 'double-float) 0.1d0)
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19034)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19034) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19034) "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19034))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19034"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19034)) _NODE_19034)
            (setf _NODE_19077 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_18))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_EnemyGDGameLayer _Enemy)
  (declare (ignorable _EnemyGDGameLayer _Enemy))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                    (handler-case (progn
                        (setf _EnemyGDGameLayer (aref _gameLayerArray 0))
                        (setf _Enemy (slot-value _EnemyGDGameLayer 'f_gdObject))
                        (if (&gt; (jm_getXP_0 _EnemyGDGameLayer) (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_gdUtil)))
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19077)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19077) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19077) "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19077))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19077"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19077)) _NODE_19077)
            (setf _NODE_19171 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_19))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _EnemySize2 _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer _EnemyIndex2)
  (declare (ignorable _result _EnemySize2 _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer _EnemyIndex2))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _EnemySize2 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
                    (progn
                        (setf _EnemyIndex2 0)
                        (block jbreak (loop while (&lt; _EnemyIndex2 _EnemySize2) do
                            (block jcontinue
                        (setf _gdGameLayerList2 (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _EnemyIndex2))
                        (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
                        (setf _index2 0)
                        (block jbreak (loop while (&lt; _index2 (jm_size_0 _gdGameLayerList2)) do
                                (block jcontinue
                            (setf _initialSize2 (jm_size_0 _gdGameLayerList2))
                            (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index2))
                            (setf _index 0)
                            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                    (block jcontinue
                                (setf _initialSize (jm_size_0 _gdGameLayerList))
                                (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                                (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                    (progn
                                    (if (jm_isDestroyed_0 _gameLayer2)
                                        (progn
                                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_19171) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                        (return-from jreturn _result)))
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 44) _gameLayer)
                                    (setf _result t)))
                                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                    (progn
                                    (setf _index (JR.i32 (- _index 1)))))
                                (setf _index (JR.i32 (+ _index 1))))))
                            (if (&gt; _initialSize2 (jm_size_0 _gdGameLayerList2))
                                (progn
                                (setf _index2 (JR.i32 (- _index2 1)))))
                            (setf _index2 (JR.i32 (+ _index2 1)))))))
                            (setf _EnemyIndex2 (JR.i32 (+ _EnemyIndex2 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index3) (declare (ignorable janonSelf _index3)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _EnemySize2 _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer _EnemyIndex2)
  (declare (ignorable _result _EnemySize2 _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer _EnemyIndex2))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _EnemySize2 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
                    (progn
                        (setf _EnemyIndex2 0)
                        (block jbreak (loop while (&lt; _EnemyIndex2 _EnemySize2) do
                            (block jcontinue
                        (setf _gdGameLayerList2 (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _EnemyIndex2))
                        (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
                        (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index3))
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                (block jcontinue
                            (setf _initialSize (jm_size_0 _gdGameLayerList))
                            (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _gameLayer2)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_19171) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 44) _gameLayer)
                                (setf _result t)))
                            (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                (progn
                                (setf _index (JR.i32 (- _index 1)))))
                            (setf _index (JR.i32 (+ _index 1)))))))
                            (setf _EnemyIndex2 (JR.i32 (+ _EnemyIndex2 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _BaseGDGameLayerList _BaseGDGameLayer25 _Base25 _sizeG _EnemyGDGameLayerList _EnemyGDGameLayer _Enemy _indexG)
  (declare (ignorable _result _BaseGDGameLayerList _BaseGDGameLayer25 _Base25 _sizeG _EnemyGDGameLayerList _EnemyGDGameLayer _Enemy _indexG))
    (block jreturn
                    (setf _result nil)
                    (handler-case (progn
                        (setf _BaseGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
                        (if (= (jm_size_0 _BaseGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BaseGDGameLayer25 (jm_get_1 _BaseGDGameLayerList 0))
                        (setf _Base25 (slot-value _BaseGDGameLayer25 'f_gdObject))
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                        (setf _sizeG (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
                        (progn
                            (setf _indexG 0)
                            (block jbreak (loop while (&lt; _indexG _sizeG) do
                                (block jcontinue
                            (setf _EnemyGDGameLayerList (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _indexG))
                            (if (= (jm_size_0 _EnemyGDGameLayerList) 0)
                                (progn
                                (return-from jreturn nil)))
                            (setf _EnemyGDGameLayer (jm_get_1 _EnemyGDGameLayerList 0))
                            (setf _Enemy (slot-value _EnemyGDGameLayer 'f_gdObject))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _BaseGDGameLayer25) _BaseGDGameLayer25 _EnemyGDGameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _BaseGDGameLayer25)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_19171) " GD Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref _gameLayerArray 0) _EnemyGDGameLayer)
                                (setf (aref _gameLayerArray 44) _BaseGDGameLayer25)
                                (setf _result t))))
                                (setf _indexG (JR.i32 (+ _indexG 1))))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19171)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19171) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19171) "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19171))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19171"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19171)) _NODE_19171)
            (setf _NODE_19241 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_20))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 3)
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 3)
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19241)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19241) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19241) "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19241))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19241"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19241)) _NODE_19241)
            (setf _NODE_19301 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_21))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 7)
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 7)
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19301)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19301) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19301) "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19301))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19301"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19301)) _NODE_19301)
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            (setf _NODE_19361 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_22))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 12)
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 12)
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19361)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19361) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19361) "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19361))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19361"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19361)) _NODE_19361)
            (setf _NODE_19421 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_23))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 18)
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 18)
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19421)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19421) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19421) "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19421))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19421"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19421)) _NODE_19421)
            (setf _NODE_19481 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_24))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 23)
                        (progn
                        (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                        (return-from jreturn t)))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if (&lt; (slot-value (JR.lexicalField this 'f_globals) 'f_enemyCount) 23)
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19481)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19481) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19481) "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19481))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19481"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19481)) _NODE_19481)
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            (setf _NODE_19564 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_25))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19578)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19592)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19606)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19620)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19634)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19652)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19719)))
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19786)))
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (if (eq (jm_getMotionGesture_0 _motionGestureEvent) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                        (progn
                        (setf (JR.lexicalField this 'f_released) t)
                        (return-from jreturn nil)))
                    (if (eq (jm_getMotionGesture_0 _motionGestureEvent) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                        (progn
                        (setf (JR.lexicalField this 'f_released) nil)))
                    (if (JR.lexicalField this 'f_released)
                        (progn
                        (return-from jreturn nil)))
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19578)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19592)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19606)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19620)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19634)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19652)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19719)) _motionGestureEvent _lastMotionGestureInput)
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19786)) _motionGestureEvent _lastMotionGestureInput)
                    (return-from jreturn t))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processReleasedStats_0 this)
                    (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19578)))
                    (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19592)))
                    (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19606)))
                    (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19620)))
                    (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19634)))
                    (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19652)))
                    (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19719)))
                    (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19786)))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19564)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19564) (let ((this janon)) (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19564) "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,") (setf (slot-value this 'f_released) t) ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19564))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19564"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19564)) _NODE_19564)
            (setf _NODE_19657 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_26))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf (JR.lexicalField this 'f_currentRunnable) (JR.lexicalField this 'f_runnable))
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _gameLayer _point _index)
  (declare (ignorable _size _gameLayer _point _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList)))
                    (setf _gameLayer nil)
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_LeftGDGameLayerList) _index))
                        (setf _point (jm_getCurrentPoint_0 _motionGestureEvent))
                        (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) (jm_getXP_0 _gameLayer) (JR.i32 (- (jm_getYP_0 _gameLayer) 2)) (jm_getX2_0 _gameLayer) (JR.i32 (+ (jm_getY2_0 _gameLayer) 2)) (jm_getX_0 _point) (jm_getY_0 _point))
                            (progn
                            (if (eq _lastMotionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                                (progn
                                (return-from jreturn (jm_process_0 this)))
                                (if (eq _lastMotionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                                (progn
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                                (jm_processReleased_0 this)))))
                            (progn
                            (jm_processReleased_0 this))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (return-from jreturn nil))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) janonSelf)
                    (if (not (eq (JR.lexicalField this 'f_currentRunnable) (NullRunnable.jm_getInstance_0)))
                        (progn
                        (setf (JR.lexicalField this 'f_currentRunnable) (NullRunnable.jm_getInstance_0))
                        (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19676))))
                        (progn
                        nil))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19657)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19657) (let ((this janon)) (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0)) (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19657) "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,") (setf (slot-value this 'f_runnable) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_27))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                        (handler-case (progn
                            (jm_push_2 (JR.lexicalField this 'f_gdNodeStatsFactory) 0 19657)
                            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19676)))
                            (jm_push_2 (JR.lexicalField this 'f_gdNodeStatsFactory) 1 19657)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "Runnable") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) _e))) (t (error jcaught))))))))))) (JR.superInit "ABRunnable" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0)) (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) ) janon)) ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19657))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19657"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19657)) _NODE_19657)
            (jm_add_1 (slot-value (JR.lexicalField this 'f_gdNodes) 'f_runnableList) (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19657)))
            (setf _NODE_19681 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_28))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _ShipGDGameLayer _Ship _index)
  (declare (ignorable _size _ShipGDGameLayer _Ship _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList)))
                    (setf _ShipGDGameLayer nil)
                    (setf _Ship nil)
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (setf _ShipGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) _index))
                        (setf _Ship (slot-value _ShipGDGameLayer 'f_gdObject))
                        (if (&gt; (jm_getXP_0 _ShipGDGameLayer) 50)
                            (progn
                            (return-from jreturn t))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if t
                            (progn
                            (JR.throw (JR.newException "RuntimeException"))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19681)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19681) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19681) "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19681))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19681"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19681)) _NODE_19681)
            (setf _NODE_19724 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_29))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf (JR.lexicalField this 'f_currentRunnable) (JR.lexicalField this 'f_runnable))
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _gameLayer _point _index)
  (declare (ignorable _size _gameLayer _point _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList)))
                    (setf _gameLayer nil)
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_RightGDGameLayerList) _index))
                        (setf _point (jm_getCurrentPoint_0 _motionGestureEvent))
                        (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) (jm_getXP_0 _gameLayer) (JR.i32 (- (jm_getYP_0 _gameLayer) 2)) (jm_getX2_0 _gameLayer) (JR.i32 (+ (jm_getY2_0 _gameLayer) 2)) (jm_getX_0 _point) (jm_getY_0 _point))
                            (progn
                            (if (eq _lastMotionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                                (progn
                                (return-from jreturn (jm_process_0 this)))
                                (if (eq _lastMotionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                                (progn
                                (jm_processReleased_0 this)))))
                            (progn
                            (jm_processReleased_0 this))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (return-from jreturn nil))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) janonSelf)
                    (if (not (eq (JR.lexicalField this 'f_currentRunnable) (NullRunnable.jm_getInstance_0)))
                        (progn
                        (setf (JR.lexicalField this 'f_currentRunnable) (NullRunnable.jm_getInstance_0))
                        (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19743))))
                        (progn
                        nil))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19724)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19724) (let ((this janon)) (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0)) (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19724) "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,") (setf (slot-value this 'f_runnable) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_30))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                        (handler-case (progn
                            (jm_push_2 (JR.lexicalField this 'f_gdNodeStatsFactory) 0 19724)
                            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19743)))
                            (jm_push_2 (JR.lexicalField this 'f_gdNodeStatsFactory) 1 19724)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "Runnable") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) _e))) (t (error jcaught))))))))))) (JR.superInit "ABRunnable" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0)) (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) ) janon)) ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19724))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19724"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19724)) _NODE_19724)
            (jm_add_1 (slot-value (JR.lexicalField this 'f_gdNodes) 'f_runnableList) (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19724)))
            (setf _NODE_19748 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_31))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _ShipGDGameLayer _Ship _index)
  (declare (ignorable _size _ShipGDGameLayer _Ship _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList)))
                    (setf _ShipGDGameLayer nil)
                    (setf _Ship nil)
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (setf _ShipGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) _index))
                        (setf _Ship (slot-value _ShipGDGameLayer 'f_gdObject))
                        (if (&lt; (jm_getXP_0 _ShipGDGameLayer) (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_gdUtil)))
                            (progn
                            (return-from jreturn t))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if t
                            (progn
                            (JR.throw (JR.newException "RuntimeException"))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19748)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19748) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19748) "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19748))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19748"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19748)) _NODE_19748)
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>            (setf _NODE_19791 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_32))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf (JR.lexicalField this 'f_currentRunnable) (JR.lexicalField this 'f_runnable))
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _gameLayer _point _index)
  (declare (ignorable _size _gameLayer _point _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList)))
                    (setf _gameLayer nil)
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (setf _gameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_FireGDGameLayerList) _index))
                        (setf _point (jm_getCurrentPoint_0 _motionGestureEvent))
                        (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) (jm_getXP_0 _gameLayer) (JR.i32 (- (jm_getYP_0 _gameLayer) 2)) (jm_getX2_0 _gameLayer) (JR.i32 (+ (jm_getY2_0 _gameLayer) 2)) (jm_getX_0 _point) (jm_getY_0 _point))
                            (progn
                            (if (eq _lastMotionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                                (progn
                                (return-from jreturn (jm_process_0 this)))
                                (if (eq _lastMotionGestureInput (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                                (progn
                                (jm_processReleased_0 this)))))
                            (progn
                            (jm_processReleased_0 this))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (return-from jreturn nil))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processReleasedStats_0) janonSelf)
                    (if (not (eq (JR.lexicalField this 'f_currentRunnable) (NullRunnable.jm_getInstance_0)))
                        (progn
                        (setf (JR.lexicalField this 'f_currentRunnable) (NullRunnable.jm_getInstance_0))
                        (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19810))))
                        (progn
                        nil))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19791)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19791) (let ((this janon)) (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0)) (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19791) "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,") (setf (slot-value this 'f_runnable) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_33))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                        (handler-case (progn
                            (jm_push_2 (JR.lexicalField this 'f_gdNodeStatsFactory) 0 19791)
                            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19810)))
                            (jm_push_2 (JR.lexicalField this 'f_gdNodeStatsFactory) 1 19791)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) "Runnable") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) _e))) (t (error jcaught))))))))))) (JR.superInit "ABRunnable" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0)) (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) ) janon)) ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19791))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19791"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19791)) _NODE_19791)
            (jm_add_1 (slot-value (JR.lexicalField this 'f_gdNodes) 'f_runnableList) (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19791)))
            (setf _NODE_19815 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_34))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result (jm_processC_0 this))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19815)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size)
  (declare (ignorable _size))
    (block jreturn
                    (setf _size (jm_getGroupSize_1 (JR.lexicalField this 'f_groupLayerManagerListener) (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGroupInterface)))
                    (if (&lt; _size 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil))))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19815) (let ((this janon)) (setf (slot-value this 'f_groupLayerManagerListener) (GroupLayerManagerListener.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19815) "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,") ) janon))
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19815))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19815"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19815)) _NODE_19815)
            (setf _NODE_19911 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_35))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_CONDITION_AS_STRING_19911) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                    (setf (aref (slot-value (JR.lexicalField this 'f_globals) 'f_inputProcessorArray) (Canvas.jstatic_LEFT)) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_36))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                            (jm_processEvent_2 (JR.lexicalField this 'f_releasedGameInputProcessor) _allbinaryLayerManager _gameKeyEvent)
                            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19925))))))) (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19925)))
                            (jm_processReleasedEvent_2 (JR.lexicalField this 'f_releasedGameInputProcessor) _allbinaryLayerManager _gameKeyEvent))))))) (JR.superInit "GDRGameInputProcessor" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_hasPressed) nil) ) janon))
                    (setf _size (slot-value (InputFactory.jm_getInstance_0) 'f_MAX))
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (if (/= _index (Canvas.jstatic_LEFT))
                            (progn
                            (setf (aref (slot-value (JR.lexicalField this 'f_globals) 'f_unmappedInputProcessorArray) _index) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_37))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))) (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))) (lambda (janonSelf _allbinaryLayerManager _keyAsInteger) (declare (ignorable janonSelf _allbinaryLayerManager _keyAsInteger)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))) (lambda (janonSelf _allbinaryLayerManager _keyAsInteger) (declare (ignorable janonSelf _allbinaryLayerManager _keyAsInteger)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))))) (JR.superInit "GameInputProcessor" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_hasPressed) nil) ) janon)))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19911)) (GDNode.jnew_1 19911))
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19911)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19911) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19911) "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19911))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19911"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19911)) _NODE_19911)
            (setf _NODE_19930 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_38))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _ShipGDGameLayer _Ship _index)
  (declare (ignorable _size _ShipGDGameLayer _Ship _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList)))
                    (setf _ShipGDGameLayer nil)
                    (setf _Ship nil)
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (setf _ShipGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) _index))
                        (setf _Ship (slot-value _ShipGDGameLayer 'f_gdObject))
                        (if (&gt; (jm_getXP_0 _ShipGDGameLayer) 50)
                            (progn
                            (return-from jreturn t))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if t
                            (progn
                            (JR.throw (JR.newException "RuntimeException"))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19930)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19930) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19930) "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19930))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19930"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19930)) _NODE_19930)
            (setf _NODE_19973 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_39))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_CONDITION_AS_STRING_19973) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                    (setf (aref (slot-value (JR.lexicalField this 'f_globals) 'f_inputProcessorArray) (Canvas.jstatic_RIGHT)) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_40))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                            (jm_processEvent_2 (JR.lexicalField this 'f_releasedGameInputProcessor) _allbinaryLayerManager _gameKeyEvent)
                            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19987))))))) (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19987)))
                            (jm_processReleasedEvent_2 (JR.lexicalField this 'f_releasedGameInputProcessor) _allbinaryLayerManager _gameKeyEvent))))))) (JR.superInit "GDRGameInputProcessor" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_hasPressed) nil) ) janon))
                    (setf _size (slot-value (InputFactory.jm_getInstance_0) 'f_MAX))
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (if (/= _index (Canvas.jstatic_RIGHT))
                            (progn
                            (setf (aref (slot-value (JR.lexicalField this 'f_globals) 'f_unmappedInputProcessorArray) _index) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_41))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))) (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))) (lambda (janonSelf _allbinaryLayerManager _keyAsInteger) (declare (ignorable janonSelf _allbinaryLayerManager _keyAsInteger)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))) (lambda (janonSelf _allbinaryLayerManager _keyAsInteger) (declare (ignorable janonSelf _allbinaryLayerManager _keyAsInteger)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))))) (JR.superInit "GameInputProcessor" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_hasPressed) nil) ) janon)))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19973)) (GDNode.jnew_1 19973))
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19973)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19973) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19973) "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19973))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19973"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19973)) _NODE_19973)
            (setf _NODE_19992 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_42))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _ShipGDGameLayer _Ship _index)
  (declare (ignorable _size _ShipGDGameLayer _Ship _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _size (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList)))
                    (setf _ShipGDGameLayer nil)
                    (setf _Ship nil)
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (setf _ShipGDGameLayer (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList) _index))
                        (setf _Ship (slot-value _ShipGDGameLayer 'f_gdObject))
                        (if (&lt; (jm_getXP_0 _ShipGDGameLayer) (JR.i32 (- (jm_SceneWindowWidth_0 (JR.lexicalField this 'f_gdUtil)) 50)))
                            (progn
                            (return-from jreturn t))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (if t
                            (progn
                            (JR.throw (JR.newException "RuntimeException"))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_19992)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 19992) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_19992) "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19992))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "19992"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_19992)) _NODE_19992)
            (setf _NODE_20035 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_43))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_CONDITION_AS_STRING_20035) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                    (setf (aref (slot-value (JR.lexicalField this 'f_globals) 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM0)) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_44))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                            (jm_processEvent_2 (JR.lexicalField this 'f_releasedGameInputProcessor) _allbinaryLayerManager _gameKeyEvent)
                            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20049))))))) (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20049)))
                            (jm_processReleasedEvent_2 (JR.lexicalField this 'f_releasedGameInputProcessor) _allbinaryLayerManager _gameKeyEvent))))))) (JR.superInit "GDRGameInputProcessor" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_hasPressed) nil) ) janon))
                    (setf _size (slot-value (InputFactory.jm_getInstance_0) 'f_MAX))
                    (progn
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index _size) do
                            (block jcontinue
                        (if (/= _index (Canvas.jstatic_KEY_NUM0))
                            (progn
                            (setf (aref (slot-value (JR.lexicalField this 'f_globals) 'f_unmappedInputProcessorArray) _index) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_45))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))) (lambda (janonSelf _allbinaryLayerManager _gameKeyEvent) (declare (ignorable janonSelf _allbinaryLayerManager _gameKeyEvent)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))) (lambda (janonSelf _allbinaryLayerManager _keyAsInteger) (declare (ignorable janonSelf _allbinaryLayerManager _keyAsInteger)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))) (lambda (janonSelf _allbinaryLayerManager _keyAsInteger) (declare (ignorable janonSelf _allbinaryLayerManager _keyAsInteger)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn nil)))))) (JR.superInit "GameInputProcessor" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_hasPressed) nil) ) janon)))))
                            (setf _index (JR.i32 (+ _index 1))))))
                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20035)) (GDNode.jnew_1 20035))
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20035)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20035) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20035) "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20035))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20035"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20035)) _NODE_20035)
            (setf _NODE_20054 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_46))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result (jm_processC_0 this))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20054)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size)
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>  (declare (ignorable _size))
    (block jreturn
                    (setf _size (jm_getGroupSize_1 (JR.lexicalField this 'f_groupLayerManagerListener) (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGroupInterface)))
                    (if (&lt; _size 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil))))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20054) (let ((this janon)) (setf (slot-value this 'f_groupLayerManagerListener) (GroupLayerManagerListener.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20054) "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20054))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20054"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20054)) _NODE_20054)
            (setf _NODE_20149 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_47))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _EnemySize3 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer _EnemyIndex3)
  (declare (ignorable _result _gdGameLayerList2 _EnemySize3 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer _EnemyIndex3))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                    (setf _EnemySize3 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
                    (progn
                        (setf _EnemyIndex3 0)
                        (block jbreak (loop while (&lt; _EnemyIndex3 _EnemySize3) do
                            (block jcontinue
                        (setf _gdGameLayerList (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _EnemyIndex3))
                        (setf _index2 0)
                        (block jbreak (loop while (&lt; _index2 (jm_size_0 _gdGameLayerList2)) do
                                (block jcontinue
                            (setf _initialSize2 (jm_size_0 _gdGameLayerList2))
                            (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index2))
                            (setf _index 0)
                            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                    (block jcontinue
                                (setf _initialSize (jm_size_0 _gdGameLayerList))
                                (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                                (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                    (progn
                                    (if (jm_isDestroyed_0 _gameLayer2)
                                        (progn
                                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20149) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                        (return-from jreturn _result)))
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 9) _gameLayer2)
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 25) _gameLayer)
                                    (setf _result t)))
                                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                    (progn
                                    (setf _index (JR.i32 (- _index 1)))))
                                (setf _index (JR.i32 (+ _index 1))))))
                            (if (&gt; _initialSize2 (jm_size_0 _gdGameLayerList2))
                                (progn
                                (setf _index2 (JR.i32 (- _index2 1)))))
                            (setf _index2 (JR.i32 (+ _index2 1)))))))
                            (setf _EnemyIndex3 (JR.i32 (+ _EnemyIndex3 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index3) (declare (ignorable janonSelf _index3)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _EnemySize3 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer _EnemyIndex3)
  (declare (ignorable _result _gdGameLayerList2 _EnemySize3 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer _EnemyIndex3))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                    (setf _EnemySize3 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
                    (progn
                        (setf _EnemyIndex3 0)
                        (block jbreak (loop while (&lt; _EnemyIndex3 _EnemySize3) do
                            (block jcontinue
                        (setf _gdGameLayerList (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _EnemyIndex3))
                        (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index3))
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                (block jcontinue
                            (setf _initialSize (jm_size_0 _gdGameLayerList))
                            (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _gameLayer2)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20149) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 9) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 25) _gameLayer)
                                (setf _result t)))
                            (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                (progn
                                (setf _index (JR.i32 (- _index 1)))))
                            (setf _index (JR.i32 (+ _index 1)))))))
                            (setf _EnemyIndex3 (JR.i32 (+ _EnemyIndex3 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _BulletGDGameLayerList _BulletGDGameLayer _Bullet _sizeG25 _EnemyGDGameLayerList25 _EnemyGDGameLayer25 _Enemy25 _indexG25)
  (declare (ignorable _result _BulletGDGameLayerList _BulletGDGameLayer _Bullet _sizeG25 _EnemyGDGameLayerList25 _EnemyGDGameLayer25 _Enemy25 _indexG25))
    (block jreturn
                    (setf _result nil)
                    (handler-case (progn
                        (setf _BulletGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                        (if (= (jm_size_0 _BulletGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BulletGDGameLayer (jm_get_1 _BulletGDGameLayerList 0))
                        (setf _Bullet (slot-value _BulletGDGameLayer 'f_gdObject))
                        (setf _sizeG25 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
                        (progn
                            (setf _indexG25 0)
                            (block jbreak (loop while (&lt; _indexG25 _sizeG25) do
                                (block jcontinue
                            (setf _EnemyGDGameLayerList25 (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _indexG25))
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                            (if (= (jm_size_0 _EnemyGDGameLayerList25) 0)
                                (progn
                                (return-from jreturn nil)))
                            (setf _EnemyGDGameLayer25 (jm_get_1 _EnemyGDGameLayerList25 0))
                            (setf _Enemy25 (slot-value _EnemyGDGameLayer25 'f_gdObject))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _EnemyGDGameLayer25) _EnemyGDGameLayer25 _BulletGDGameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _EnemyGDGameLayer25)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20149) " GD Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref _gameLayerArray 9) _BulletGDGameLayer)
                                (setf (aref _gameLayerArray 25) _EnemyGDGameLayer25)
                                (setf _result t))))
                                (setf _indexG25 (JR.i32 (+ _indexG25 1))))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20149)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20149) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20149) "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20149))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20149"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20149)) _NODE_20149)
            (setf _NODE_20263 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_48))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
                    (setf _index2 0)
                    (block jbreak (loop while (&lt; _index2 (jm_size_0 _gdGameLayerList2)) do
                            (block jcontinue
                        (setf _initialSize2 (jm_size_0 _gdGameLayerList2))
                        (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index2))
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                (block jcontinue
                            (setf _initialSize (jm_size_0 _gdGameLayerList))
                            (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _gameLayer2)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20263) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 9) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 41) _gameLayer)
                                (setf _result t)))
                            (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                (progn
                                (setf _index (JR.i32 (- _index 1)))))
                            (setf _index (JR.i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (jm_size_0 _gdGameLayerList2))
                            (progn
                            (setf _index2 (JR.i32 (- _index2 1)))))
                        (setf _index2 (JR.i32 (+ _index2 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index3) (declare (ignorable janonSelf _index3)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
                    (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index3))
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                            (block jcontinue
                        (setf _initialSize (jm_size_0 _gdGameLayerList))
                        (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _gameLayer2)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20263) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                (return-from jreturn _result)))
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 9) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 41) _gameLayer)
                            (setf _result t)))
                        (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                            (progn
                            (setf _index (JR.i32 (- _index 1)))))
                        (setf _index (JR.i32 (+ _index 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _BulletGDGameLayerList _BulletGDGameLayer _Bullet _BombGDGameLayerList _BombGDGameLayer25 _Bomb25)
  (declare (ignorable _result _BulletGDGameLayerList _BulletGDGameLayer _Bullet _BombGDGameLayerList _BombGDGameLayer25 _Bomb25))
    (block jreturn
                    (setf _result nil)
                    (handler-case (progn
                        (setf _BulletGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                        (if (= (jm_size_0 _BulletGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BulletGDGameLayer (jm_get_1 _BulletGDGameLayerList 0))
                        (setf _Bullet (slot-value _BulletGDGameLayer 'f_gdObject))
                        (setf _BombGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
                        (if (= (jm_size_0 _BombGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BombGDGameLayer25 (jm_get_1 _BombGDGameLayerList 0))
                        (setf _Bomb25 (slot-value _BombGDGameLayer25 'f_gdObject))
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _BombGDGameLayer25) _BombGDGameLayer25 _BulletGDGameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _BombGDGameLayer25)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20263) " GD Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                (return-from jreturn _result)))
                            (setf (aref _gameLayerArray 9) _BulletGDGameLayer)
                            (setf (aref _gameLayerArray 41) _BombGDGameLayer25)
                            (setf _result t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20263)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20263) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20263) "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20263))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20263"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20263)) _NODE_20263)
            (setf _NODE_20359 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_49))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
                    (setf _index2 0)
                    (block jbreak (loop while (&lt; _index2 (jm_size_0 _gdGameLayerList2)) do
                            (block jcontinue
                        (setf _initialSize2 (jm_size_0 _gdGameLayerList2))
                        (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index2))
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                (block jcontinue
                            (setf _initialSize (jm_size_0 _gdGameLayerList))
                            (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _gameLayer2)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20359) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 9) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 44) _gameLayer)
                                (setf _result t)))
                            (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                (progn
                                (setf _index (JR.i32 (- _index 1)))))
                            (setf _index (JR.i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (jm_size_0 _gdGameLayerList2))
                            (progn
                            (setf _index2 (JR.i32 (- _index2 1)))))
                        (setf _index2 (JR.i32 (+ _index2 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index3) (declare (ignorable janonSelf _index3)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
                    (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index3))
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                            (block jcontinue
                        (setf _initialSize (jm_size_0 _gdGameLayerList))
                        (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _gameLayer2)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20359) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                (return-from jreturn _result)))
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 9) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 44) _gameLayer)
                            (setf _result t)))
                        (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                            (progn
                            (setf _index (JR.i32 (- _index 1)))))
                        (setf _index (JR.i32 (+ _index 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _BulletGDGameLayerList _BulletGDGameLayer _Bullet _BaseGDGameLayerList _BaseGDGameLayer25 _Base25)
  (declare (ignorable _result _BulletGDGameLayerList _BulletGDGameLayer _Bullet _BaseGDGameLayerList _BaseGDGameLayer25 _Base25))
    (block jreturn
                    (setf _result nil)
                    (handler-case (progn
                        (setf _BulletGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                        (if (= (jm_size_0 _BulletGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BulletGDGameLayer (jm_get_1 _BulletGDGameLayerList 0))
                        (setf _Bullet (slot-value _BulletGDGameLayer 'f_gdObject))
                        (setf _BaseGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
                        (if (= (jm_size_0 _BaseGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BaseGDGameLayer25 (jm_get_1 _BaseGDGameLayerList 0))
                        (setf _Base25 (slot-value _BaseGDGameLayer25 'f_gdObject))
                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _BaseGDGameLayer25) _BaseGDGameLayer25 _BulletGDGameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _BaseGDGameLayer25)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20359) " GD Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                                (return-from jreturn _result)))
                            (setf (aref _gameLayerArray 9) _BulletGDGameLayer)
                            (setf (aref _gameLayerArray 44) _BaseGDGameLayer25)
                            (setf _result t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20359)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20359) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20359) "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20359))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20359"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20359)) _NODE_20359)
            (setf _NODE_20460 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_50))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_BulletGDGameLayer _Bullet)
  (declare (ignorable _BulletGDGameLayer _Bullet))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _BulletGDGameLayer (aref _gameLayerArray 9))
                        (setf _Bullet (slot-value _BulletGDGameLayer 'f_gdObject))
                        (if (&lt; (jm_getYP_0 _BulletGDGameLayer) (JR.i32 (- (jm_Height_1 _Bullet nil))))
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20460)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20460) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20460) "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20460))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20460"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20460)) _NODE_20460)
            (setf _NODE_20548 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_51))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_BombGDGameLayer _Bomb)
  (declare (ignorable _BombGDGameLayer _Bomb))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (setf _BombGDGameLayer (aref _gameLayerArray 16))
                        (setf _Bomb (slot-value _BombGDGameLayer 'f_gdObject))
                        (if (&gt; (jm_getYP_0 _BombGDGameLayer) (jm_SceneWindowHeight_0 (JR.lexicalField this 'f_gdUtil)))
                            (progn
                            (return-from jreturn t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20548)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20548) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20548) "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20548))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20548"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20548)) _NODE_20548)
            (setf _NODE_20608 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_52))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
                    (setf _index2 0)
                    (block jbreak (loop while (&lt; _index2 (jm_size_0 _gdGameLayerList2)) do
                            (block jcontinue
                        (setf _initialSize2 (jm_size_0 _gdGameLayerList2))
                        (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index2))
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                (block jcontinue
                            (setf _initialSize (jm_size_0 _gdGameLayerList))
                            (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _gameLayer2)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20608) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 16) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 44) _gameLayer)
                                (setf _result t)))
                            (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                (progn
                                (setf _index (JR.i32 (- _index 1)))))
                            (setf _index (JR.i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (jm_size_0 _gdGameLayerList2))
                            (progn
                            (setf _index2 (JR.i32 (- _index2 1)))))
                        (setf _index2 (JR.i32 (+ _index2 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index3) (declare (ignorable janonSelf _index3)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
                    (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index3))
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                            (block jcontinue
                        (setf _initialSize (jm_size_0 _gdGameLayerList))
                        (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _gameLayer2)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20608) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                (return-from jreturn _result)))
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 16) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 44) _gameLayer)
                            (setf _result t)))
                        (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                            (progn
                            (setf _index (JR.i32 (- _index 1)))))
                        (setf _index (JR.i32 (+ _index 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _BombGDGameLayerList _BombGDGameLayer _Bomb _BaseGDGameLayerList _BaseGDGameLayer25 _Base25)
  (declare (ignorable _result _BombGDGameLayerList _BombGDGameLayer _Bomb _BaseGDGameLayerList _BaseGDGameLayer25 _Base25))
    (block jreturn
                    (setf _result nil)
                    (handler-case (progn
                        (setf _BombGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
                        (if (= (jm_size_0 _BombGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BombGDGameLayer (jm_get_1 _BombGDGameLayerList 0))
                        (setf _Bomb (slot-value _BombGDGameLayer 'f_gdObject))
                        (setf _BaseGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BaseGDGameLayerList))
                        (if (= (jm_size_0 _BaseGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BaseGDGameLayer25 (jm_get_1 _BaseGDGameLayerList 0))
                        (setf _Base25 (slot-value _BaseGDGameLayer25 'f_gdObject))
                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _BaseGDGameLayer25) _BaseGDGameLayer25 _BombGDGameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _BaseGDGameLayer25)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20608) " GD Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                (return-from jreturn _result)))
                            (setf (aref _gameLayerArray 16) _BombGDGameLayer)
                            (setf (aref _gameLayerArray 44) _BaseGDGameLayer25)
                            (setf _result t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20608)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20608) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20608) "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20608))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20608"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20608)) _NODE_20608)
            (setf _NODE_20727 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_53))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf (slot-value (slot-value (JR.lexicalField this 'f_globals) 'f_UFOTimerTimeDelayHelper) 'f_delay) (JR.i32 (* 1000 15)))
                    (if (jm_isTime_1 (slot-value (JR.lexicalField this 'f_globals) 'f_UFOTimerTimeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil))))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text> ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20727)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20727) (let ((this janon)) (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_resources) (GD0SpecialAnimationGDResources.jm_getInstance_0)) (setf (slot-value this 'f_EVENT_AS_STRING_20722) "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=") (setf (slot-value this 'f_CONDITION_AS_STRING_20727) "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20727))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20727"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20727)) _NODE_20727)
            (setf _NODE_20749 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_54))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result (jm_processC_0 this))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20749)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size)
  (declare (ignorable _size))
    (block jreturn
                    (setf _size (jm_getGroupSize_1 (JR.lexicalField this 'f_groupLayerManagerListener) (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGroupInterface)))
                    (if (&lt; _size 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil))))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20749) (let ((this janon)) (setf (slot-value this 'f_groupLayerManagerListener) (GroupLayerManagerListener.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20749) "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20749))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20749"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20749)) _NODE_20749)
            (setf _NODE_20833 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_55))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20833)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20833) (let ((this janon)) (setf (slot-value this 'f_CONDITION_AS_STRING_20833) "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20833))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20833"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20833)) _NODE_20833)
            (setf _NODE_20882 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_56))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                    (setf _index2 0)
                    (block jbreak (loop while (&lt; _index2 (jm_size_0 _gdGameLayerList2)) do
                            (block jcontinue
                        (setf _initialSize2 (jm_size_0 _gdGameLayerList2))
                        (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index2))
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                (block jcontinue
                            (setf _initialSize (jm_size_0 _gdGameLayerList))
                            (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                (progn
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                                (if (jm_isDestroyed_0 _gameLayer2)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20882) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 15) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 34) _gameLayer)
                                (setf _result t)))
                            (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                (progn
                                (setf _index (JR.i32 (- _index 1)))))
                            (setf _index (JR.i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (jm_size_0 _gdGameLayerList2))
                            (progn
                            (setf _index2 (JR.i32 (- _index2 1)))))
                        (setf _index2 (JR.i32 (+ _index2 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index3) (declare (ignorable janonSelf _index3)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                    (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index3))
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                            (block jcontinue
                        (setf _initialSize (jm_size_0 _gdGameLayerList))
                        (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _gameLayer2)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20882) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                (return-from jreturn _result)))
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 15) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 34) _gameLayer)
                            (setf _result t)))
                        (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                            (progn
                            (setf _index (JR.i32 (- _index 1)))))
                        (setf _index (JR.i32 (+ _index 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _BulletGDGameLayerList _BulletGDGameLayer25 _Bullet25 _UFOGDGameLayerList _UFOGDGameLayer _UFO)
  (declare (ignorable _result _BulletGDGameLayerList _BulletGDGameLayer25 _Bullet25 _UFOGDGameLayerList _UFOGDGameLayer _UFO))
    (block jreturn
                    (setf _result nil)
                    (handler-case (progn
                        (setf _BulletGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BulletGDGameLayerList))
                        (if (= (jm_size_0 _BulletGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BulletGDGameLayer25 (jm_get_1 _BulletGDGameLayerList 0))
                        (setf _Bullet25 (slot-value _BulletGDGameLayer25 'f_gdObject))
                        (setf _UFOGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_UFOGDGameLayerList))
                        (if (= (jm_size_0 _UFOGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _UFOGDGameLayer (jm_get_1 _UFOGDGameLayerList 0))
                        (setf _UFO (slot-value _UFOGDGameLayer 'f_gdObject))
                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _BulletGDGameLayer25) _BulletGDGameLayer25 _UFOGDGameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _BulletGDGameLayer25)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_20882) " GD Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                (return-from jreturn _result)))
                            (setf (aref _gameLayerArray 15) _UFOGDGameLayer)
                            (setf (aref _gameLayerArray 34) _BulletGDGameLayer25)
                            (setf _result t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_20882)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 20882) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_20882) "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20882))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "20882"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_20882)) _NODE_20882)
            (setf _NODE_21019 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_57))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result (jm_processC_0 this))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_21019)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_size)
  (declare (ignorable _size))
    (block jreturn
                    (setf _size (jm_getGroupSize_1 (JR.lexicalField this 'f_groupLayerManagerListener) (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGroupInterface)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                    (if (= _size 0)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil))))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 21019) (let ((this janon)) (setf (slot-value this 'f_groupLayerManagerListener) (GroupLayerManagerListener.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_21019) "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21019))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21019"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21019)) _NODE_21019)
            (setf _NODE_21177 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result)
  (declare (ignorable _result))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21179)))
                        (progn
                        (setf _result t)))
                    (if _result
                        (progn
                        (jm_processSub_0 this)
                        (return-from jreturn _result)))
                    (if (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21198)))
                        (progn
                        (setf _result t)))
                    (if _result
                        (progn
                        (jm_processSub_0 this)
                        (return-from jreturn _result)))
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21179)) _motionGestureEvent _lastMotionGestureInput)
                        (progn
                        (jm_processMotionSub_2 this _motionGestureEvent _lastMotionGestureInput)
                        (return-from jreturn t)))
                    (if (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21198)) _motionGestureEvent _lastMotionGestureInput)
                        (progn
                        (jm_processMotionSub_2 this _motionGestureEvent _lastMotionGestureInput)
                        (return-from jreturn t)))
                    (return-from jreturn nil))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21179)) _gameLayerArray)
                        (progn
                        (jm_processArraySub_1 this _gameLayerArray)
                        (return-from jreturn t)))
                    (if (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21198)) _gameLayerArray)
                        (progn
                        (jm_processArraySub_1 this _gameLayerArray)
                        (return-from jreturn t)))
                    (return-from jreturn nil))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21224))))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21224)) _motionGestureEvent _lastMotionGestureInput))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processGD_1 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21224)) _gameLayerArray))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 21177) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_21177) "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21177))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21177"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21177)) _NODE_21177)
            (setf _NODE_21179 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_59))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _EnemySize3 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer _EnemyIndex3)
  (declare (ignorable _result _gdGameLayerList2 _EnemySize3 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer _EnemyIndex3))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList))
                    (setf _EnemySize3 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
                    (progn
                        (setf _EnemyIndex3 0)
                        (block jbreak (loop while (&lt; _EnemyIndex3 _EnemySize3) do
                            (block jcontinue
                        (setf _gdGameLayerList (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _EnemyIndex3))
                        (setf _index2 0)
                        (block jbreak (loop while (&lt; _index2 (jm_size_0 _gdGameLayerList2)) do
                                (block jcontinue
                            (setf _initialSize2 (jm_size_0 _gdGameLayerList2))
                            (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index2))
                            (setf _index 0)
                            (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                    (block jcontinue
                                (setf _initialSize (jm_size_0 _gdGameLayerList))
                                (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                                (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                    (progn
                                    (if (jm_isDestroyed_0 _gameLayer2)
                                        (progn
                                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_21179) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                        (return-from jreturn _result)))
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 7) _gameLayer2)
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 25) _gameLayer)
                                    (setf _result t)))
                                (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                    (progn
                                    (setf _index (JR.i32 (- _index 1)))))
                                (setf _index (JR.i32 (+ _index 1))))))
                            (if (&gt; _initialSize2 (jm_size_0 _gdGameLayerList2))
                                (progn
                                (setf _index2 (JR.i32 (- _index2 1)))))
                            (setf _index2 (JR.i32 (+ _index2 1)))))))
                            (setf _EnemyIndex3 (JR.i32 (+ _EnemyIndex3 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index3) (declare (ignorable janonSelf _index3)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _EnemySize3 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer _EnemyIndex3)
  (declare (ignorable _result _gdGameLayerList2 _EnemySize3 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer _EnemyIndex3))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList))
                    (setf _EnemySize3 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
                    (progn
                        (setf _EnemyIndex3 0)
                        (block jbreak (loop while (&lt; _EnemyIndex3 _EnemySize3) do
                            (block jcontinue
                        (setf _gdGameLayerList (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _EnemyIndex3))
                        (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index3))
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                (block jcontinue
                            (setf _initialSize (jm_size_0 _gdGameLayerList))
                            (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _gameLayer2)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_21179) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 7) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 25) _gameLayer)
                                (setf _result t)))
                            (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                (progn
                                (setf _index (JR.i32 (- _index 1)))))
                            (setf _index (JR.i32 (+ _index 1)))))))
                            (setf _EnemyIndex3 (JR.i32 (+ _EnemyIndex3 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _ShipGDGameLayerList _ShipGDGameLayer _Ship _sizeG25 _EnemyGDGameLayerList25 _EnemyGDGameLayer25 _Enemy25 _indexG25)
  (declare (ignorable _result _ShipGDGameLayerList _ShipGDGameLayer _Ship _sizeG25 _EnemyGDGameLayerList25 _EnemyGDGameLayer25 _Enemy25 _indexG25))
    (block jreturn
                    (setf _result nil)
                    (handler-case (progn
                        (setf _ShipGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList))
                        (if (= (jm_size_0 _ShipGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _ShipGDGameLayer (jm_get_1 _ShipGDGameLayerList 0))
                        (setf _Ship (slot-value _ShipGDGameLayer 'f_gdObject))
                        (setf _sizeG25 (jm_size_0 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList)))
                        (progn
                            (setf _indexG25 0)
                            (block jbreak (loop while (&lt; _indexG25 _sizeG25) do
                                (block jcontinue
                            (setf _EnemyGDGameLayerList25 (jm_get_1 (slot-value (JR.lexicalField this 'f_globals) 'f_EnemyGDGameLayerListOfList) _indexG25))
                            (if (= (jm_size_0 _EnemyGDGameLayerList25) 0)
                                (progn
                                (return-from jreturn nil)))
                            (setf _EnemyGDGameLayer25 (jm_get_1 _EnemyGDGameLayerList25 0))
                            (setf _Enemy25 (slot-value _EnemyGDGameLayer25 'f_gdObject))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _EnemyGDGameLayer25) _EnemyGDGameLayer25 _ShipGDGameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _EnemyGDGameLayer25)
                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_21179) " GD Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref _gameLayerArray 7) _ShipGDGameLayer)
                                (setf (aref _gameLayerArray 25) _EnemyGDGameLayer25)
                                (setf _result t))))
                                (setf _indexG25 (JR.i32 (+ _indexG25 1))))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_21179)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 21179) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_21179) "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21179))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21179"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21179)) _NODE_21179)
            (setf _NODE_21198 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_60))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _index2 _initialSize2 _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
                    (setf _index2 0)
                    (block jbreak (loop while (&lt; _index2 (jm_size_0 _gdGameLayerList2)) do
                            (block jcontinue
                        (setf _initialSize2 (jm_size_0 _gdGameLayerList2))
                        (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index2))
                        (setf _index 0)
                        (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                                (block jcontinue
                            (setf _initialSize (jm_size_0 _gdGameLayerList))
                            (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                            (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                                (progn
                                (if (jm_isDestroyed_0 _gameLayer2)
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                                    (progn
                                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_21198) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                    (return-from jreturn _result)))
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 7) _gameLayer2)
                                (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 41) _gameLayer)
                                (setf _result t)))
                            (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                                (progn
                                (setf _index (JR.i32 (- _index 1)))))
                            (setf _index (JR.i32 (+ _index 1))))))
                        (if (&gt; _initialSize2 (jm_size_0 _gdGameLayerList2))
                            (progn
                            (setf _index2 (JR.i32 (- _index2 1)))))
                        (setf _index2 (JR.i32 (+ _index2 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _index3) (declare (ignorable janonSelf _index3)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer)
  (declare (ignorable _result _gdGameLayerList2 _gdGameLayerList _gameLayer2 _index _initialSize _gameLayer))
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (setf _result nil)
                    (setf _gdGameLayerList2 (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList))
                    (setf _gdGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
                    (setf _gameLayer2 (jm_get_1 _gdGameLayerList2 _index3))
                    (setf _index 0)
                    (block jbreak (loop while (&lt; _index (jm_size_0 _gdGameLayerList)) do
                            (block jcontinue
                        (setf _initialSize (jm_size_0 _gdGameLayerList))
                        (setf _gameLayer (jm_get_1 _gdGameLayerList _index))
                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _gameLayer2) _gameLayer2 _gameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _gameLayer2)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_21198) " Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                (return-from jreturn _result)))
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 0) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 1) _gameLayer)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 7) _gameLayer2)
                            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_tempGameLayerArray) 41) _gameLayer)
                            (setf _result t)))
                        (if (&gt; _initialSize (jm_size_0 _gdGameLayerList))
                            (progn
                            (setf _index (JR.i32 (- _index 1)))))
                        (setf _index (JR.i32 (+ _index 1))))))
                    (JR.superCall (quote GDNode) (function jm_processStatsE_0) janonSelf)
                    (return-from jreturn _result))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_result _ShipGDGameLayerList _ShipGDGameLayer _Ship _BombGDGameLayerList _BombGDGameLayer25 _Bomb25)
  (declare (ignorable _result _ShipGDGameLayerList _ShipGDGameLayer _Ship _BombGDGameLayerList _BombGDGameLayer25 _Bomb25))
    (block jreturn
                    (setf _result nil)
                    (handler-case (progn
                        (setf _ShipGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_ShipGDGameLayerList))
                        (if (= (jm_size_0 _ShipGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _ShipGDGameLayer (jm_get_1 _ShipGDGameLayerList 0))
                        (setf _Ship (slot-value _ShipGDGameLayer 'f_gdObject))
                        (setf _BombGDGameLayerList (slot-value (JR.lexicalField this 'f_globals) 'f_BombGDGameLayerList))
                        (if (= (jm_size_0 _BombGDGameLayerList) 0)
                            (progn
                            (return-from jreturn nil)))
                        (setf _BombGDGameLayer25 (jm_get_1 _BombGDGameLayerList 0))
                        (setf _Bomb25 (slot-value _BombGDGameLayer25 'f_gdObject))
                        (if (jm_isCollision_2 (jm_getCollidableInferface_0 _BombGDGameLayer25) _BombGDGameLayer25 _ShipGDGameLayer)
                            (progn
                            (if (jm_isDestroyed_0 _BombGDGameLayer25)
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_CONDITION_AS_STRING_21198) " GD Collision not allowed is already destroyed") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                                (return-from jreturn _result)))
                            (setf (aref _gameLayerArray 7) _ShipGDGameLayer)
                            (setf (aref _gameLayerArray 41) _BombGDGameLayer25)
                            (setf _result t)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_21198)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn _result))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 21198) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_21198) "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21198))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "21198"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_21198)) _NODE_21198)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD0SpecialAnimationConditionGDNodes" "SpecialAnimation")


(JR.classPackage "GD0SpecialAnimationConditionGDNodes" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_1 (GDNode) ((jcallbacks :initform #()) (f_gameGlobalsFactory :initform nil) (f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_1) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_1) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_1) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_1) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_2 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_17961 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_2)) (funcall (aref (slot-value this 'jcallbacks) 0) this))
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>
(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_2) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_2) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_2) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_2) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_3 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_17981 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_3)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_3) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_3) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_3) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_3) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_4 (GDNode) ((jcallbacks :initform #()) (f_gameTickTimeDelayHelper :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18246 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_4)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_4) _index) (funcall (aref (slot-value this 'jcallbacks) 1) this _index))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_4) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_4) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_4) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_4) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_5 (GDNode) ((jcallbacks :initform #()) (f_gameTickTimeDelayHelper :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18306 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_5)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_5) _index) (funcall (aref (slot-value this 'jcallbacks) 1) this _index))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_5) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_5) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_5) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_5) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_6 (GDNode) ((jcallbacks :initform #()) (f_gameTickTimeDelayHelper :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_resources :initform nil) (f_EVENT_AS_STRING_18375 :initform nil) (f_CONDITION_AS_STRING_18380 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_6)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_6) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_6) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_6) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_6) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18461 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processSub_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7)) (funcall (aref (slot-value this 'jcallbacks) 3) this))

(JR.defmethod jm_processMotionSub_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 4) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processArraySub_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 5) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 6) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_7) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 7) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_8 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18463 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_8)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_8) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_8) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_8) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_8) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_9 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18481 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_9)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_9) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_9) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_9) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>
(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_9) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18615 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processSub_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10)) (funcall (aref (slot-value this 'jcallbacks) 3) this))

(JR.defmethod jm_processMotionSub_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 4) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processArraySub_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 5) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 6) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_10) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 7) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_11 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18617 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_11)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_11) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_11) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_11) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_11) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_12 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18635 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_12)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_12) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_12) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_12) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_12) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18775 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processSub_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13)) (funcall (aref (slot-value this 'jcallbacks) 3) this))

(JR.defmethod jm_processMotionSub_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 4) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processArraySub_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 5) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 6) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_13) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 7) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_14 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18777 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_14)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_14) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_14) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_14) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_14) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_15 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18795 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_15)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_15) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_15) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_15) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_15) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_16 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_18975 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_16)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_16) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_16) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_16) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_16) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_17 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19034 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_17)) (funcall (aref (slot-value this 'jcallbacks) 0) this))
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>
(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_17) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_17) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_17) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_17) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_18 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19077 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_18)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_18) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_18) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_18) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_18) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_19 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19171 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_19)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_19) _index3) (funcall (aref (slot-value this 'jcallbacks) 1) this _index3))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_19) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_19) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_19) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_19) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_20 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19241 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_20)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_20) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_20) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_20) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_20) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_21 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19301 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_21)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_21) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_21) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_21) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_21) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_22 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19361 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_22)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_22) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_22) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_22) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_22) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_23 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19421 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_23)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_23) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_23) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_23) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_23) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_24 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19481 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_24)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_24) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_24) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_24) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_24) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_25 (GDNode) ((jcallbacks :initform #()) (f_touchMotionGestureFactory :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19564 :initform nil) (f_released :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_25)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_25) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processReleased_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_25)) (funcall (aref (slot-value this 'jcallbacks) 2) this))
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>
(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_25) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_25) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_25) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_26 (GDNode) ((jcallbacks :initform #()) (f_touchMotionGestureFactory :initform nil) (f_rectangleCollisionUtil :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19657 :initform nil) (f_runnable :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_26)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_26) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processReleased_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_26)) (funcall (aref (slot-value this 'jcallbacks) 2) this))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_26) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_26) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_26) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_27 (ABRunnable) ((jcallbacks :initform #()) (f_globals :initform nil) (f_logUtil :initform nil) (f_commonStrings :initform nil) (f_gdNodeStatsFactory :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil)))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_27)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_28 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19681 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_28)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_28) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_28) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_28) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_28) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_29 (GDNode) ((jcallbacks :initform #()) (f_touchMotionGestureFactory :initform nil) (f_rectangleCollisionUtil :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19724 :initform nil) (f_runnable :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_29)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_29) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processReleased_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_29)) (funcall (aref (slot-value this 'jcallbacks) 2) this))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_29) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_29) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_29) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_30 (ABRunnable) ((jcallbacks :initform #()) (f_globals :initform nil) (f_logUtil :initform nil) (f_commonStrings :initform nil) (f_gdNodeStatsFactory :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil)))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_30)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_31 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19748 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_31)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_31) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_31) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_31) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_31) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_32 (GDNode) ((jcallbacks :initform #()) (f_touchMotionGestureFactory :initform nil) (f_rectangleCollisionUtil :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19791 :initform nil) (f_runnable :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_32)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_32) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processReleased_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_32)) (funcall (aref (slot-value this 'jcallbacks) 2) this))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_32) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_32) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_32) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_33 (ABRunnable) ((jcallbacks :initform #()) (f_globals :initform nil) (f_logUtil :initform nil) (f_commonStrings :initform nil) (f_gdNodeStatsFactory :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil)))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_33)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_34 (GDNode) ((jcallbacks :initform #()) (f_groupLayerManagerListener :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19815 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_34)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_34) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_34) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processC_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_34)) (funcall (aref (slot-value this 'jcallbacks) 3) this))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_34) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_34) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_35 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19911 :initform nil)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_35)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_35) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_35) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_35) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_35) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_36 (GDRGameInputProcessor) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_hasPressed :initform nil)))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_36) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this _allbinaryLayerManager _gameKeyEvent))

(JR.defmethod jm_processReleasedEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_36) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 1) this _allbinaryLayerManager _gameKeyEvent))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_37 (GameInputProcessor) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_hasPressed :initform nil)))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_37) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this _allbinaryLayerManager _gameKeyEvent))

(JR.defmethod jm_processReleasedEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_37) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 1) this _allbinaryLayerManager _gameKeyEvent))

(JR.defmethod jm_process_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_37) _allbinaryLayerManager _keyAsInteger) (funcall (aref (slot-value this 'jcallbacks) 2) this _allbinaryLayerManager _keyAsInteger))

(JR.defmethod jm_processReleased_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_37) _allbinaryLayerManager _keyAsInteger) (funcall (aref (slot-value this 'jcallbacks) 3) this _allbinaryLayerManager _keyAsInteger))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_38 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19930 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_38)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_38) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_38) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_38) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_38) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_39 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19973 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_39)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_39) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_39) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_39) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_39) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_40 (GDRGameInputProcessor) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_hasPressed :initform nil)))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_40) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this _allbinaryLayerManager _gameKeyEvent))

(JR.defmethod jm_processReleasedEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_40) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 1) this _allbinaryLayerManager _gameKeyEvent))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_41 (GameInputProcessor) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_hasPressed :initform nil)))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_41) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this _allbinaryLayerManager _gameKeyEvent))

(JR.defmethod jm_processReleasedEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_41) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 1) this _allbinaryLayerManager _gameKeyEvent))

(JR.defmethod jm_process_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_41) _allbinaryLayerManager _keyAsInteger) (funcall (aref (slot-value this 'jcallbacks) 2) this _allbinaryLayerManager _keyAsInteger))

(JR.defmethod jm_processReleased_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_41) _allbinaryLayerManager _keyAsInteger) (funcall (aref (slot-value this 'jcallbacks) 3) this _allbinaryLayerManager _keyAsInteger))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_42 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_19992 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_42)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_42) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_42) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_42) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_42) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_43 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20035 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_43)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_43) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_43) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_43) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_43) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_44 (GDRGameInputProcessor) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_hasPressed :initform nil)))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_44) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this _allbinaryLayerManager _gameKeyEvent))

(JR.defmethod jm_processReleasedEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_44) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 1) this _allbinaryLayerManager _gameKeyEvent))
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>
(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_45 (GameInputProcessor) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_hasPressed :initform nil)))
(JR.defmethod jm_processEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_45) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 0) this _allbinaryLayerManager _gameKeyEvent))

(JR.defmethod jm_processReleasedEvent_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_45) _allbinaryLayerManager _gameKeyEvent) (funcall (aref (slot-value this 'jcallbacks) 1) this _allbinaryLayerManager _gameKeyEvent))

(JR.defmethod jm_process_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_45) _allbinaryLayerManager _keyAsInteger) (funcall (aref (slot-value this 'jcallbacks) 2) this _allbinaryLayerManager _keyAsInteger))

(JR.defmethod jm_processReleased_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_45) _allbinaryLayerManager _keyAsInteger) (funcall (aref (slot-value this 'jcallbacks) 3) this _allbinaryLayerManager _keyAsInteger))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_46 (GDNode) ((jcallbacks :initform #()) (f_groupLayerManagerListener :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20054 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_46)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_46) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_46) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processC_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_46)) (funcall (aref (slot-value this 'jcallbacks) 3) this))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_46) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_46) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_47 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20149 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_47)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_47) _index3) (funcall (aref (slot-value this 'jcallbacks) 1) this _index3))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_47) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_47) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_47) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_47) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_48 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20263 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_48)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_48) _index3) (funcall (aref (slot-value this 'jcallbacks) 1) this _index3))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_48) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_48) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_48) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_48) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_49 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20359 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_49)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_49) _index3) (funcall (aref (slot-value this 'jcallbacks) 1) this _index3))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_49) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_49) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_49) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_49) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_50 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20460 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_50)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_50) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_50) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_50) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_50) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_51 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_gdExtensionGDNodes :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20548 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_51)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_51) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_51) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_51) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_51) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_52 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20608 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_52)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_52) _index3) (funcall (aref (slot-value this 'jcallbacks) 1) this _index3))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_52) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_52) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_52) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>
(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_52) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_53 (GDNode) ((jcallbacks :initform #()) (f_gameTickTimeDelayHelper :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_resources :initform nil) (f_EVENT_AS_STRING_20722 :initform nil) (f_CONDITION_AS_STRING_20727 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_53)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_53) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_53) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_53) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_53) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_54 (GDNode) ((jcallbacks :initform #()) (f_groupLayerManagerListener :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20749 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_54)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_54) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_54) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processC_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_54)) (funcall (aref (slot-value this 'jcallbacks) 3) this))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_54) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_54) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_55 (GDNode) ((jcallbacks :initform #()) (f_CONDITION_AS_STRING_20833 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_55)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_55) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_55) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_55) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_55) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_56 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_20882 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_56)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_56) _index3) (funcall (aref (slot-value this 'jcallbacks) 1) this _index3))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_56) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_56) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_56) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_56) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_57 (GDNode) ((jcallbacks :initform #()) (f_groupLayerManagerListener :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_21019 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_57)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_57) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_57) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processC_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_57)) (funcall (aref (slot-value this 'jcallbacks) 3) this))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_57) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_57) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_21177 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processSub_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58)) (funcall (aref (slot-value this 'jcallbacks) 3) this))

(JR.defmethod jm_processMotionSub_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 4) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processArraySub_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 5) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 6) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_58) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 7) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_59 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_21179 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_59)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_59) _index3) (funcall (aref (slot-value this 'jcallbacks) 1) this _index3))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_59) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_59) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_59) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_59) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_60 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_21198 :initform nil)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_60)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processIndex_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_60) _index3) (funcall (aref (slot-value this 'jcallbacks) 1) this _index3))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_60) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 2) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_60) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_60) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD0SpecialAnimationConditionGDNodes_60) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))

</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutCondition name=Title
(defclass GD1SpecialAnimationConditionGDNodes (SpecialAnimation)
  ((f_nullUtil :initform nil)
   (f_arrayUtil :initform nil)
   (f_stringUtil :initform nil)
   (f_EMPTY_STRING :initform nil)
   (f_touchScreenFactory :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_groupLayerManagerListener :initform nil)
   (f_gameGlobalsFactory :initform nil)
   (f_gdNodes :initform nil)
   (f_objectStrings :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_gdObjectsFactory :initform nil)
   (f_imageResources :initform nil)
   (f_resources :initform nil)))

(defvar GD1SpecialAnimationConditionGDNodes.jcell_instance :jnone)
(defun GD1SpecialAnimationConditionGDNodes.jstatic_instance ()
  (when (eq GD1SpecialAnimationConditionGDNodes.jcell_instance :jnone) (setf GD1SpecialAnimationConditionGDNodes.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1SpecialAnimationConditionGDNodes.jcell_instance)
(defun (setf GD1SpecialAnimationConditionGDNodes.jstatic_instance) (value) (setf GD1SpecialAnimationConditionGDNodes.jcell_instance value))

    
(defun GD1SpecialAnimationConditionGDNodes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1SpecialAnimationConditionGDNodes.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1SpecialAnimationConditionGDNodes.jstatic_instance) (GD1SpecialAnimationConditionGDNodes.jnew_0))))
        (return-from jreturn (GD1SpecialAnimationConditionGDNodes.jstatic_instance)))))

    
(defun GD1SpecialAnimationConditionGDNodes.jnew_0 ()
  (let ((this (make-instance 'GD1SpecialAnimationConditionGDNodes)))
    (GD1SpecialAnimationConditionGDNodes.jinit_0 this)
    this))

(defun GD1SpecialAnimationConditionGDNodes.jinit_0 (this)
  (declare (ignorable this))
  (let (_scale _scaleLayout _scaleTouchButtons _gdObject _NODE_22255 _NODE_22392 _NODE_22429)
  (declare (ignorable _scale _scaleLayout _scaleTouchButtons _gdObject _NODE_22255 _NODE_22392 _NODE_22429))
    (block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this (AnimationBehavior.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_arrayUtil) (ArrayUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_touchScreenFactory) (TouchScreenFactory.jm_getInstance_0))
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_groupLayerManagerListener) (GroupLayerManagerListener.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodes) (jm_getOrCreateInstance_1 (GDNodeUtil.jm_getInstance_0) 1))
    (setf (slot-value this 'f_objectStrings) (GDObjectStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdObjectsFactory) (GD1GDObjectsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageResources) (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (setf (slot-value this 'f_resources) (GD1SpecialAnimationGDResources.jm_getInstance_0)) nil)
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _scale (slot-value (GD1LayoutUtil.jm_getInstance_0) 'f_scale))
            (setf _scaleLayout 1)
            (setf _scaleTouchButtons (jm_getGameScale_3 (GDConfig.jm_getInstance_0) 1.0f0 1.0f0 1.0f0))
            (setf _NODE_22255 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_1))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (if (slot-value (JR.lexicalField this 'f_gameGlobalsFactory) 'f_newCanvas)
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_CONDITION_AS_STRING_22255) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                        (return-from jreturn t)))
                    (return-from jreturn nil))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_22255)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 22255) (let ((this janon)) (setf (slot-value this 'f_gameGlobalsFactory) (GameGlobalsFactory.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_22255) "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22255))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22255"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22255)) _NODE_22255)
            (setf _NODE_22392 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_2))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22406)))
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (if (eq (jm_getMotionGesture_0 _motionGestureEvent) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_RELEASED))
                        (progn
                        (setf (JR.lexicalField this 'f_released) t)
                        (return-from jreturn nil)))
                    (if (eq (jm_getMotionGesture_0 _motionGestureEvent) (slot-value (JR.lexicalField this 'f_touchMotionGestureFactory) 'f_PRESSED))
                        (progn
                        (setf (JR.lexicalField this 'f_released) nil)))
                    (if (JR.lexicalField this 'f_released)
                        (progn
                        (return-from jreturn nil)))
                    (jm_processMotion_2 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22406)) _motionGestureEvent _lastMotionGestureInput)
                    (return-from jreturn t))))) (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (jm_processReleasedStats_0 this)
                    (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22406)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>                    (return-from jreturn t))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_22392)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 22392) (let ((this janon)) (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_22392) "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,") (setf (slot-value this 'f_released) t) ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22392))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22392"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22392)) _NODE_22392)
            (setf _NODE_22429 (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_3))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processStats_0) janonSelf)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_CONDITION_AS_STRING_22429) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                    (setf (aref (slot-value (JR.lexicalField this 'f_globals) 'f_anyKeyProcessorArray) 0) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_4))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _allbinaryLayerManager _keyAsInteger) (declare (ignorable janonSelf _allbinaryLayerManager _keyAsInteger)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                            (jm_process_2 (JR.lexicalField this 'f_releasedGameInputProcessor) _allbinaryLayerManager _keyAsInteger)
                            (jm_process_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22440))))))) (lambda (janonSelf _allbinaryLayerManager _keyAsInteger) (declare (ignorable janonSelf _allbinaryLayerManager _keyAsInteger)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                            (jm_processReleased_0 (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22440)))
                            (jm_processReleased_2 (JR.lexicalField this 'f_releasedGameInputProcessor) _allbinaryLayerManager _keyAsInteger))))))) (JR.superInit "GDRGameInputProcessor" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0)) ) janon))
                    (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22429)) (GDNode.jnew_1 22429))
                    (return-from jreturn t))))) (lambda (janonSelf _motionGestureEvent _lastMotionGestureInput) (declare (ignorable janonSelf _motionGestureEvent _lastMotionGestureInput)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processMotionStats_1) janonSelf _motionGestureEvent)
                    (return-from jreturn (jm_process_0 this)))))) (lambda (janonSelf _gameLayerArray) (declare (ignorable janonSelf _gameLayerArray)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.superCall (quote GDNode) (function jm_processGDStats_1) janonSelf _gameLayerArray)
                    (handler-case (progn
                        (return-from jreturn (jm_process_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                        (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (JR.lexicalField this 'f_CONDITION_AS_STRING_22429)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) _e))) (t (error jcaught)))))
                    (return-from jreturn t))))) (lambda (janonSelf _gameLayer _x _y) (declare (ignorable janonSelf _gameLayer _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
                    (setf _gdObject (slot-value _gameLayer 'f_gdObject))
                    (jm_processGDObject_3 this _gdObject _x _y))))) (lambda (janonSelf _gdObject _x _y) (declare (ignorable janonSelf _gdObject _x _y)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                    (JR.throw (JR.newException "RuntimeException")))))))) (JR.superInit "GDNode" 1 janon 22429) (let ((this janon)) (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0)) (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0)) (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0)) (setf (slot-value this 'f_CONDITION_AS_STRING_22429) "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,") ) janon))
            (if (not (null (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22429))))
                (progn
                (JR.throw (JR.newException "RuntimeException" "22429"))))
            (setf (aref (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_nodeArray) (slot-value (JR.lexicalField this 'f_gameGlobals) 'f_NODE_22429)) _NODE_22429)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught)))))))
  this)
(JR.inheritStatics "GD1SpecialAnimationConditionGDNodes" "SpecialAnimation")


(JR.classPackage "GD1SpecialAnimationConditionGDNodes" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_1 (GDNode) ((jcallbacks :initform #()) (f_gameGlobalsFactory :initform nil) (f_CONDITION_AS_STRING_22255 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_1) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_1) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_1) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_1) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_2 (GDNode) ((jcallbacks :initform #()) (f_touchMotionGestureFactory :initform nil) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_22392 :initform nil) (f_released :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_2)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_2) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processReleased_0 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_2)) (funcall (aref (slot-value this 'jcallbacks) 2) this))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_2) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_2) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_2) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 5) this _gdObject _x _y))
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>
(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_3 (GDNode) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil) (f_CONDITION_AS_STRING_22429 :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_3)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_processMotion_2 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_3) _motionGestureEvent _lastMotionGestureInput) (funcall (aref (slot-value this 'jcallbacks) 1) this _motionGestureEvent _lastMotionGestureInput))

(JR.defmethod jm_processGD_1 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_3) _gameLayerArray) (funcall (aref (slot-value this 'jcallbacks) 2) this _gameLayerArray))

(JR.defmethod jm_processGDGameLayer_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_3) _gameLayer _x _y) (funcall (aref (slot-value this 'jcallbacks) 3) this _gameLayer _x _y))

(JR.defmethod jm_processGDObject_3 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_3) _gdObject _x _y) (funcall (aref (slot-value this 'jcallbacks) 4) this _gdObject _x _y))

(defclass JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_4 (GDRGameInputProcessor) ((jcallbacks :initform #()) (f_gdUtil :initform nil) (f_gameGlobals :initform nil) (f_globals :initform nil)))
(JR.defmethod jm_process_2 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_4) _allbinaryLayerManager _keyAsInteger) (funcall (aref (slot-value this 'jcallbacks) 0) this _allbinaryLayerManager _keyAsInteger))

(JR.defmethod jm_processReleased_2 ((this JAnonymous_org_allbinary_game_canvas_GD1SpecialAnimationConditionGDNodes_4) _allbinaryLayerManager _keyAsInteger) (funcall (aref (slot-value this 'jcallbacks) 1) this _allbinaryLayerManager _keyAsInteger))

</xsl:text>
</xsl:template>
</xsl:stylesheet>
