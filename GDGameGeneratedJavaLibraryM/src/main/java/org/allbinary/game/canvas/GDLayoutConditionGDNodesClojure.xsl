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
<xsl:when test="$index = 0"><xsl:text>;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutCondition name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationConditionGDNodes)

(JR/register 'GD0SpecialAnimationConditionGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :EMPTY_STRING nil)
  (JR/fdefault this :touchScreenFactory nil)
  (JR/fdefault this :touchMotionGestureFactory nil)
  (JR/fdefault this :rectangleCollisionUtil nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :groupLayerManagerListener nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdNodes nil)
  (JR/fdefault this :objectStrings nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :resources nil)
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :EMPTY_STRING (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING))
    (JR/fset this :touchScreenFactory (JR/scall 'TouchScreenFactory :jm_getInstance_0))
    (JR/fset this :touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0))
    (JR/fset this :rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :groupLayerManagerListener (JR/scall 'GroupLayerManagerListener :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdNodes (JR/invoke (JR/scall 'GDNodeUtil :jm_getInstance_0) :jm_getOrCreateInstance_1 0))
    (JR/fset this :objectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD0GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD0SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :resources (JR/scall 'GD0SpecialAnimationGDResources :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD0SpecialAnimationConditionGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0SpecialAnimationConditionGDNodes/jstatic_set_instance (GD0SpecialAnimationConditionGDNodes/jnew_0))))
        (GD0SpecialAnimationConditionGDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_NODE_17119 (volatile! nil) l_NODE_17961 (volatile! nil) l_NODE_17981 (volatile! nil) l_NODE_18246 (volatile! nil) l_NODE_18306 (volatile! nil) l_NODE_18380 (volatile! nil) l_NODE_18461 (volatile! nil) l_NODE_18463 (volatile! nil) l_NODE_18481 (volatile! nil) l_NODE_18615 (volatile! nil) l_NODE_18617 (volatile! nil) l_NODE_18635 (volatile! nil) l_NODE_18775 (volatile! nil) l_NODE_18777 (volatile! nil) l_NODE_18795 (volatile! nil) l_NODE_18975 (volatile! nil) l_NODE_19034 (volatile! nil) l_NODE_19077 (volatile! nil) l_NODE_19171 (volatile! nil) l_NODE_19241 (volatile! nil) l_NODE_19301 (volatile! nil) l_NODE_19361 (volatile! nil) l_NODE_19421 (volatile! nil) l_NODE_19481 (volatile! nil) l_NODE_19564 (volatile! nil) l_NODE_19657 (volatile! nil) l_NODE_19681 (volatile! nil) l_NODE_19724 (volatile! nil) l_NODE_19748 (volatile! nil) l_NODE_19791 (volatile! nil) l_NODE_19815 (volatile! nil) l_NODE_19911 (volatile! nil) l_NODE_19930 (volatile! nil) l_NODE_19973 (volatile! nil) l_NODE_19992 (volatile! nil) l_NODE_20035 (volatile! nil) l_NODE_20054 (volatile! nil) l_NODE_20149 (volatile! nil) l_NODE_20263 (volatile! nil) l_NODE_20359 (volatile! nil) l_NODE_20460 (volatile! nil) l_NODE_20548 (volatile! nil) l_NODE_20608 (volatile! nil) l_NODE_20727 (volatile! nil) l_NODE_20749 (volatile! nil) l_NODE_20833 (volatile! nil) l_NODE_20882 (volatile! nil) l_NODE_21019 (volatile! nil) l_NODE_21177 (volatile! nil) l_NODE_21179 (volatile! nil) l_NODE_21198 (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_NODE_17119 (let [ l_gameGlobalsFactory (volatile! nil) l_CONDITION_AS_STRING_17119 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (JR/fget (JR/fget jthis :gameGlobalsFactory) :newCanvas)
                        (do
                        (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (JR/fget jthis :CONDITION_AS_STRING_17119) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                        (JR/jreturn true)))
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_17119))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [17119])] (vreset! l_gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_17119 "Condition nodeId=N82655 - 17119 type=DepartScene parameters=,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17119)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17119"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17119) @l_NODE_17119)
            (vreset! l_NODE_17961 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_17961 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :invader1Count) 9)
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]</xsl:text>
<xsl:text>
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :invader1Count) 9)
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_17961))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [17961])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_17961 "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17961)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17961"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17961) @l_NODE_17961)
            (vreset! l_NODE_17981 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_17981 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :invader1Count) 9)
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :invader1Count) 9)
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_17981))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [17981])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_17981 "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17981)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17981"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17981) @l_NODE_17981)
            (vreset! l_NODE_18246 (let [ l_gameTickTimeDelayHelper (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18246 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (if (== (JR/fget (JR/fget jthis :gameGlobals) :controlsTimeoutTime) (unchecked-negate 1))
                        (do
                        (vreset! l_result true))
                        (do
                        nil))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result))
                :jm_processIndex_1 (fn [jthis p_index] (let [ l_index p_index]
                    (JR/invoke-super 'GDNode jthis :jm_processIndexStats_1 l_index)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18246))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18246])] (vreset! l_gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18246 "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18246)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18246"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18246) @l_NODE_18246)
            (vreset! l_NODE_18306 (let [ l_gameTickTimeDelayHelper (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18306 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (if (&lt; (JR/fget (JR/fget jthis :gameGlobals) :controlsTimeoutTime) (- (JR/fget @l_gameTickTimeDelayHelper :startTime) 3000))
                        (do
                        (vreset! l_result true))
                        (do
                        nil))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result))
                :jm_processIndex_1 (fn [jthis p_index] (let [ l_index p_index]
                    (JR/invoke-super 'GDNode jthis :jm_processIndexStats_1 l_index)</xsl:text>
<xsl:text>
                    (JR/invoke jthis :jm_process_0)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18306))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18306])] (vreset! l_gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18306 "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18306)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18306"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18306) @l_NODE_18306)
            (vreset! l_NODE_18380 (let [ l_gameTickTimeDelayHelper (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_resources (volatile! nil) l_EVENT_AS_STRING_18375 (volatile! nil) l_CONDITION_AS_STRING_18380 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/fset (JR/fget (JR/fget jthis :globals) :</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[1]/parameters[2],'&quot;','')"/><xsl:text>TimeDelayHelper) :delay (JR/i32 (JR/div (* 1000 (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :delayNominator))) (JR/invoke (JR/fget jthis :gdUtil) :jm_GlobalVariable_1 (JR/fget (JR/fget jthis :gameGlobals) :defaultDenominator)))))
                    (if (JR/invoke (JR/fget (JR/fget jthis :globals) :</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[1]/parameters[2],'&quot;','')"/><xsl:text>TimeDelayHelper) :jm_isTime_1 (JR/fget (JR/fget jthis :gameTickTimeDelayHelper) :startTime))
                        (do
                        true)
                        (do
                        false))))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18380))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18380])] (vreset! l_gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_resources (JR/scall 'GD0SpecialAnimationGDResources :jm_getInstance_0)) (vreset! l_EVENT_AS_STRING_18375 "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=") (vreset! l_CONDITION_AS_STRING_18380 "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[1]/parameters[2],'&quot;','')"/><xsl:text>,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18380)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18380"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18380) @l_NODE_18380)
            (vreset! l_NODE_18461 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18461 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result true)
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18463)) :jm_process_0))
                        (do
                        (vreset! l_result false)))
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18481)) :jm_process_0))
                        (do
                        (vreset! l_result false)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processSub_0)))
                    @l_result))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (vreset! l_result true)
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18463)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput))
                        (do
                        (vreset! l_result false)))
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18481)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput))
                        (do
                        (vreset! l_result false)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processMotionSub_2 l_motionGestureEvent l_lastMotionGestureInput)))
                    @l_result))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (vreset! l_result true)
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18463)) :jm_processGD_1 l_gameLayerArray))
                        (do
                        (vreset! l_result false)))
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18481)) :jm_processGD_1 l_gameLayerArray))
                        (do
                        (vreset! l_result false)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processArraySub_1 l_gameLayerArray)))</xsl:text>
<xsl:text>
                    @l_result))
                :jm_processSub_0 (fn [jthis] (let []
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18506)) :jm_processCreate_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18528)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18506)) :jm_processEnd_0)))
                :jm_processMotionSub_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18506)) :jm_processCreate_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18528)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18506)) :jm_processEnd_0)))
                :jm_processArraySub_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray]
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18506)) :jm_processGD_1 (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray))
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18528)) :jm_processGD_1 l_gameLayerArray)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18506)) :jm_processEnd_0)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18461])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18461 "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18461)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18461"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18461) @l_NODE_18461)
            (vreset! l_NODE_18463 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18463 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :bombCount) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :BOMB_MAX)))
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_Invader1GDGameLayer (volatile! nil) l_Invader1 (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_Invader1GDGameLayer (JR/aget* l_gameLayerArray 4))
                        (vreset! l_Invader1 (JR/fget @l_Invader1GDGameLayer :gdObject))
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :bombCount) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :BOMB_MAX)))
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18463))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18463])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18463 "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18463)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18463"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18463) @l_NODE_18463)
            (vreset! l_NODE_18481 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18481 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :randomValue) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :bombFrequency)))
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_Invader1GDGameLayer (volatile! nil) l_Invader1 (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_Invader1GDGameLayer (JR/aget* l_gameLayerArray 4))
                        (vreset! l_Invader1 (JR/fget @l_Invader1GDGameLayer :gdObject))
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :randomValue) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :bombFrequency)))
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18481))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18481])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18481 "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ") jthis))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18481)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18481"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18481) @l_NODE_18481)
            (vreset! l_NODE_18615 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18615 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result true)
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18617)) :jm_process_0))
                        (do
                        (vreset! l_result false)))
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18635)) :jm_process_0))
                        (do
                        (vreset! l_result false)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processSub_0)))
                    @l_result))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (vreset! l_result true)
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18617)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput))
                        (do
                        (vreset! l_result false)))
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18635)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput))
                        (do
                        (vreset! l_result false)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processMotionSub_2 l_motionGestureEvent l_lastMotionGestureInput)))
                    @l_result))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (vreset! l_result true)
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18617)) :jm_processGD_1 l_gameLayerArray))
                        (do
                        (vreset! l_result false)))
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18635)) :jm_processGD_1 l_gameLayerArray))
                        (do
                        (vreset! l_result false)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processArraySub_1 l_gameLayerArray)))
                    @l_result))
                :jm_processSub_0 (fn [jthis] (let []
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18660)) :jm_processCreate_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18682)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18660)) :jm_processEnd_0)))
                :jm_processMotionSub_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18660)) :jm_processCreate_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18682)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18660)) :jm_processEnd_0)))
                :jm_processArraySub_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray]
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18660)) :jm_processGD_1 (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray))
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18682)) :jm_processGD_1 l_gameLayerArray)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18660)) :jm_processEnd_0)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18615])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18615 "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18615)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18615"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18615) @l_NODE_18615)
            (vreset! l_NODE_18617 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18617 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :bombCount) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :BOMB_MAX)))
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_Invader2GDGameLayer (volatile! nil) l_Invader2 (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_Invader2GDGameLayer (JR/aget* l_gameLayerArray 5))
                        (vreset! l_Invader2 (JR/fget @l_Invader2GDGameLayer :gdObject))
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :bombCount) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :BOMB_MAX)))
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18617))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18617])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18617 "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18617)))</xsl:text>
<xsl:text>
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18617"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18617) @l_NODE_18617)
            (vreset! l_NODE_18635 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18635 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :randomValue) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :bombFrequency)))
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_Invader2GDGameLayer (volatile! nil) l_Invader2 (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_Invader2GDGameLayer (JR/aget* l_gameLayerArray 5))
                        (vreset! l_Invader2 (JR/fget @l_Invader2GDGameLayer :gdObject))
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :randomValue) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :bombFrequency)))
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18635))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18635])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18635 "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18635)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18635"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18635) @l_NODE_18635)
            (vreset! l_NODE_18775 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18775 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result true)
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18777)) :jm_process_0))
                        (do
                        (vreset! l_result false)))
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18795)) :jm_process_0))
                        (do
                        (vreset! l_result false)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processSub_0)))
                    @l_result))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (vreset! l_result true)
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18777)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput))
                        (do
                        (vreset! l_result false)))
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18795)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput))
                        (do
                        (vreset! l_result false)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processMotionSub_2 l_motionGestureEvent l_lastMotionGestureInput)))
                    @l_result))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (vreset! l_result true)
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18777)) :jm_processGD_1 l_gameLayerArray))
                        (do
                        (vreset! l_result false)))
                    (if (not (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18795)) :jm_processGD_1 l_gameLayerArray))
                        (do
                        (vreset! l_result false)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processArraySub_1 l_gameLayerArray)))
                    @l_result))
                :jm_processSub_0 (fn [jthis] (let []
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18820)) :jm_processCreate_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18842)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18860)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18820)) :jm_processEnd_0)))
                :jm_processMotionSub_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18820)) :jm_processCreate_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18842)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18860)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18820)) :jm_processEnd_0)))
                :jm_processArraySub_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray]
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18820)) :jm_processGD_1 (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray))
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18842)) :jm_processGD_1 l_gameLayerArray)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18860)) :jm_processGD_1 l_gameLayerArray)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_18820)) :jm_processEnd_0)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18775])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18775 "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=") jthis))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18775)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18775"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18775) @l_NODE_18775)
            (vreset! l_NODE_18777 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18777 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :bombCount) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :BOMB_MAX)))
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_Invader3GDGameLayer (volatile! nil) l_Invader3 (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_Invader3GDGameLayer (JR/aget* l_gameLayerArray 6))
                        (vreset! l_Invader3 (JR/fget @l_Invader3GDGameLayer :gdObject))
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :bombCount) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :BOMB_MAX)))
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18777))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18777])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18777 "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18777)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18777"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18777) @l_NODE_18777)
            (vreset! l_NODE_18795 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18795 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :randomValue) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :bombFrequency)))
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_Invader3GDGameLayer (volatile! nil) l_Invader3 (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_Invader3GDGameLayer (JR/aget* l_gameLayerArray 6))
                        (vreset! l_Invader3 (JR/fget @l_Invader3GDGameLayer :gdObject))
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :randomValue) (JR/invoke (JR/fget jthis :gdUtil) :jm_Variable_1 (JR/fget (JR/fget jthis :globals) :bombFrequency)))
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18795))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18795])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18795 "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18795)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18795"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18795) @l_NODE_18795)
            (vreset! l_NODE_18975 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_18975 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_EnemyGDGameLayer (volatile! nil) l_Enemy (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_EnemyGDGameLayer (JR/aget* l_gameLayerArray 0))
                        (vreset! l_Enemy (JR/fget @l_EnemyGDGameLayer :gdObject))
                        (if (&lt; (JR/invoke @l_EnemyGDGameLayer :jm_getXP_0) 60)
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_18975))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [18975])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_18975 "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,") jthis))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18975)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18975"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18975) @l_NODE_18975)
            (vreset! l_NODE_19034 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19034 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&gt; (double (JR/c2i (JR/fget (JR/fget jthis :globals) :delayNominator))) 0.1)
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_EnemyGDGameLayer (volatile! nil) l_Enemy (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_EnemyGDGameLayer (JR/aget* l_gameLayerArray 0))
                        (vreset! l_Enemy (JR/fget @l_EnemyGDGameLayer :gdObject))
                        (if (&gt; (double (JR/c2i (JR/fget (JR/fget jthis :globals) :delayNominator))) 0.1)
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19034))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19034])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19034 "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19034)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19034"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19034) @l_NODE_19034)
            (vreset! l_NODE_19077 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19077 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_EnemyGDGameLayer (volatile! nil) l_Enemy (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_EnemyGDGameLayer (JR/aget* l_gameLayerArray 0))
                        (vreset! l_Enemy (JR/fget @l_EnemyGDGameLayer :gdObject))
                        (if (&gt; (JR/invoke @l_EnemyGDGameLayer :jm_getXP_0) (JR/invoke (JR/fget jthis :gdUtil) :jm_SceneWindowWidth_0))
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19077))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19077])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19077 "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19077)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19077"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19077) @l_NODE_19077)
            (vreset! l_NODE_19171 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19171 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil) l_EnemySize2 (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index2 (volatile! nil) l_initialSize2 (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil) l_EnemyIndex2 (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_EnemySize2 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
                    (do (vreset! l_EnemyIndex2 0)
                        (JR/jfor false false (&lt; @l_EnemyIndex2 @l_EnemySize2) (do (JR/vinc l_EnemyIndex2 1 :int false))
                        (vreset! l_gdGameLayerList2 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_EnemyIndex2))
                        (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BaseGDGameLayerList))
                        (vreset! l_index2 0)
                        (JR/jwhile false false (&lt; @l_index2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (vreset! l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 @l_index2))
                            (vreset! l_index 0)
                            (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                                (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                    (do
                                    (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                        (do
                                        (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_19171)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                        (JR/jreturn @l_result)))
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)</xsl:text>
<xsl:text>
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 44 @l_gameLayer)
                                    (vreset! l_result true)))
                                (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                    (do
                                    (JR/vinc l_index -1 :int false)))
                                (JR/vinc l_index 1 :int false))
                            (if (&gt; @l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                                (do
                                (JR/vinc l_index2 -1 :int false)))
                            (JR/vinc l_index2 1 :int false))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processIndex_1 (fn [jthis p_index3] (let [ l_index3 p_index3 l_result (volatile! nil) l_EnemySize2 (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil) l_EnemyIndex2 (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_EnemySize2 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
                    (do (vreset! l_EnemyIndex2 0)
                        (JR/jfor false false (&lt; @l_EnemyIndex2 @l_EnemySize2) (do (JR/vinc l_EnemyIndex2 1 :int false))
                        (vreset! l_gdGameLayerList2 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_EnemyIndex2))
                        (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BaseGDGameLayerList))
                        (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 l_index3))
                        (vreset! l_index 0)
                        (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                            (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                (do
                                (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_19171)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 44 @l_gameLayer)
                                (vreset! l_result true)))
                            (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (do
                                (JR/vinc l_index -1 :int false)))
                            (JR/vinc l_index 1 :int false))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil) l_BaseGDGameLayerList (volatile! nil) l_BaseGDGameLayer25 (volatile! nil) l_Base25 (volatile! nil) l_sizeG (volatile! nil) l_EnemyGDGameLayerList (volatile! nil) l_EnemyGDGameLayer (volatile! nil) l_Enemy (volatile! nil) l_indexG (volatile! nil) l_e (volatile! nil)](JR/method
                    (vreset! l_result false)
                    (try (do
                        (vreset! l_BaseGDGameLayerList (JR/fget (JR/fget jthis :globals) :BaseGDGameLayerList))
                        (if (== (JR/invoke @l_BaseGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BaseGDGameLayer25 (JR/invoke @l_BaseGDGameLayerList :jm_get_1 0))
                        (vreset! l_Base25 (JR/fget @l_BaseGDGameLayer25 :gdObject))
                        (vreset! l_sizeG (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
                        (do (vreset! l_indexG 0)
                            (JR/jfor false false (&lt; @l_indexG @l_sizeG) (do (JR/vinc l_indexG 1 :int false))
                            (vreset! l_EnemyGDGameLayerList (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_indexG))
                            (if (== (JR/invoke @l_EnemyGDGameLayerList :jm_size_0) 0)
                                (do
                                (JR/jreturn false)))
                            (vreset! l_EnemyGDGameLayer (JR/invoke @l_EnemyGDGameLayerList :jm_get_1 0))
                            (vreset! l_Enemy (JR/fget @l_EnemyGDGameLayer :gdObject))
                            (if (JR/invoke (JR/invoke @l_BaseGDGameLayer25 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_BaseGDGameLayer25 @l_EnemyGDGameLayer)
                                (do
                                (if (JR/invoke @l_BaseGDGameLayer25 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_19171)) (JR/s " GD Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* l_gameLayerArray 0 @l_EnemyGDGameLayer)
                                (JR/aset* l_gameLayerArray 44 @l_BaseGDGameLayer25)
                                (vreset! l_result true))))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19171))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    @l_result)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19171])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19171 "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19171)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19171"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19171) @l_NODE_19171)
            (vreset! l_NODE_19241 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19241 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 3)
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 3)
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond</xsl:text>
<xsl:text>
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19241))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19241])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19241 "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19241)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19241"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19241) @l_NODE_19241)
            (vreset! l_NODE_19301 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19301 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 7)
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 7)
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19301))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19301])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19301 "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19301)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19301"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19301) @l_NODE_19301)
            (vreset! l_NODE_19361 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19361 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 12)
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 12)
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19361))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19361])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19361 "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19361)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19361"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19361) @l_NODE_19361)
            (vreset! l_NODE_19421 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19421 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 18)
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 18)
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19421))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))</xsl:text>
<xsl:text>
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19421])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19421 "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19421)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19421"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19421) @l_NODE_19421)
            (vreset! l_NODE_19481 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19481 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 23)
                        (do
                        (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                        (JR/jreturn true)))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if (&lt; (JR/fget (JR/fget jthis :globals) :enemyCount) 23)
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19481))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19481])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19481 "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19481)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19481"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19481) @l_NODE_19481)
            (vreset! l_NODE_19564 (let [ l_touchMotionGestureFactory (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19564 (volatile! nil) l_released (volatile! false) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19578)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19592)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19606)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19620)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19634)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19652)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19719)) :jm_process_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19786)) :jm_process_0)
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (if (JR/eq (JR/invoke l_motionGestureEvent :jm_getMotionGesture_0) (JR/fget (JR/fget jthis :touchMotionGestureFactory) :RELEASED))
                        (do
                        (JR/fset jthis :released true)
                        (JR/jreturn false)))
                    (if (JR/eq (JR/invoke l_motionGestureEvent :jm_getMotionGesture_0) (JR/fget (JR/fget jthis :touchMotionGestureFactory) :PRESSED))
                        (do
                        (JR/fset jthis :released false)))
                    (if (JR/fget jthis :released)
                        (do
                        (JR/jreturn false)))
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19578)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19592)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19606)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19620)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19634)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19652)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19719)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19786)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    true)))
                :jm_processReleased_0 (fn [jthis] (let []
                    (JR/invoke jthis :jm_processReleasedStats_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19578)) :jm_processReleased_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19592)) :jm_processReleased_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19606)) :jm_processReleased_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19620)) :jm_processReleased_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19634)) :jm_processReleased_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19652)) :jm_processReleased_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19719)) :jm_processReleased_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19786)) :jm_processReleased_0)
                    true))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method</xsl:text>
<xsl:text>
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19564))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19564])] (vreset! l_touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19564 "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,") (vreset! l_released true) jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19564)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19564"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19564) @l_NODE_19564)
            (vreset! l_NODE_19657 (let [ l_touchMotionGestureFactory (volatile! nil) l_rectangleCollisionUtil (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19657 (volatile! nil) l_runnable (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/fset jthis :currentRunnable @l_runnable)
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput l_size (volatile! nil) l_gameLayer (volatile! nil) l_point (volatile! nil) l_index (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (vreset! l_size (JR/invoke (JR/fget (JR/fget jthis :globals) :LeftGDGameLayerList) :jm_size_0))
                    (vreset! l_gameLayer nil)
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget jthis :globals) :LeftGDGameLayerList) :jm_get_1 @l_index))
                        (vreset! l_point (JR/invoke l_motionGestureEvent :jm_getCurrentPoint_0))
                        (if (JR/invoke (JR/fget jthis :rectangleCollisionUtil) :jm_isInside_6 (JR/invoke @l_gameLayer :jm_getXP_0) (- (JR/invoke @l_gameLayer :jm_getYP_0) 2) (JR/invoke @l_gameLayer :jm_getX2_0) (JR/add (JR/invoke @l_gameLayer :jm_getY2_0) 2) (JR/invoke @l_point :jm_getX_0) (JR/invoke @l_point :jm_getY_0))
                            (do
                            (if (JR/eq l_lastMotionGestureInput (JR/fget (JR/fget jthis :touchMotionGestureFactory) :PRESSED))
                                (do
                                (JR/jreturn (JR/invoke jthis :jm_process_0)))
                                (if (JR/eq l_lastMotionGestureInput (JR/fget (JR/fget jthis :touchMotionGestureFactory) :RELEASED))
                                (do
                                (JR/invoke jthis :jm_processReleased_0)))))
                            (do
                            (JR/invoke jthis :jm_processReleased_0)))))
                    false)))
                :jm_processReleased_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processReleasedStats_0)
                    (if (not (JR/eq (JR/fget jthis :currentRunnable) (JR/scall 'NullRunnable :jm_getInstance_0)))
                        (do
                        (JR/fset jthis :currentRunnable (JR/scall 'NullRunnable :jm_getInstance_0))
                        (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19676)) :jm_processReleased_0))
                        (do
                        nil))
                    true))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19657))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19657])] (vreset! l_touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0)) (vreset! l_rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19657 "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,") (vreset! l_runnable (let [ l_globals (volatile! nil) l_logUtil (volatile! nil) l_commonStrings (volatile! nil) l_gdNodeStatsFactory (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) jthis (JR/anon 'ABRunnable jthis {
                    :jm_run_0 (fn [jthis] (let [ l_e (volatile! nil)]
                        (try (do
                            (JR/invoke (JR/fget jthis :gdNodeStatsFactory) :jm_push_2 0 19657)
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19676)) :jm_process_0)
                            (JR/invoke (JR/fget jthis :gdNodeStatsFactory) :jm_push_2 1 19657))
                            (catch Throwable jt (let [je (JR/caught jt)] (cond
                                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                            (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s "Runnable")) jthis (JR/fget (JR/fget jthis :commonStrings) :RUN) @l_e)) :else (throw jt)))))))} [])] (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_logUtil (JR/scall 'LogUtil :jm_getInstance_0)) (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0)) (vreset! l_gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) jthis)) jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19657)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19657"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19657) @l_NODE_19657)
            (JR/invoke (JR/fget (JR/fget this :gdNodes) :runnableList) :jm_add_1 (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19657)))
            (vreset! l_NODE_19681 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19681 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_size (volatile! nil) l_ShipGDGameLayer (volatile! nil) l_Ship (volatile! nil) l_index (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_size (JR/invoke (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList) :jm_size_0))
                    (vreset! l_ShipGDGameLayer nil)
                    (vreset! l_Ship nil)
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (vreset! l_ShipGDGameLayer (JR/invoke (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList) :jm_get_1 @l_index))
                        (vreset! l_Ship (JR/fget @l_ShipGDGameLayer :gdObject))
                        (if (&gt; (JR/invoke @l_ShipGDGameLayer :jm_getXP_0) 50)</xsl:text>
<xsl:text>
                            (do
                            (JR/jreturn true)))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if true
                            (do
                            (JR/jthrow (JR/jvm-new java.lang.RuntimeException)))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19681))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19681])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19681 "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19681)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19681"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19681) @l_NODE_19681)
            (vreset! l_NODE_19724 (let [ l_touchMotionGestureFactory (volatile! nil) l_rectangleCollisionUtil (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19724 (volatile! nil) l_runnable (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/fset jthis :currentRunnable @l_runnable)
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput l_size (volatile! nil) l_gameLayer (volatile! nil) l_point (volatile! nil) l_index (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (vreset! l_size (JR/invoke (JR/fget (JR/fget jthis :globals) :RightGDGameLayerList) :jm_size_0))
                    (vreset! l_gameLayer nil)
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget jthis :globals) :RightGDGameLayerList) :jm_get_1 @l_index))
                        (vreset! l_point (JR/invoke l_motionGestureEvent :jm_getCurrentPoint_0))
                        (if (JR/invoke (JR/fget jthis :rectangleCollisionUtil) :jm_isInside_6 (JR/invoke @l_gameLayer :jm_getXP_0) (- (JR/invoke @l_gameLayer :jm_getYP_0) 2) (JR/invoke @l_gameLayer :jm_getX2_0) (JR/add (JR/invoke @l_gameLayer :jm_getY2_0) 2) (JR/invoke @l_point :jm_getX_0) (JR/invoke @l_point :jm_getY_0))
                            (do
                            (if (JR/eq l_lastMotionGestureInput (JR/fget (JR/fget jthis :touchMotionGestureFactory) :PRESSED))
                                (do
                                (JR/jreturn (JR/invoke jthis :jm_process_0)))
                                (if (JR/eq l_lastMotionGestureInput (JR/fget (JR/fget jthis :touchMotionGestureFactory) :RELEASED))
                                (do
                                (JR/invoke jthis :jm_processReleased_0)))))
                            (do
                            (JR/invoke jthis :jm_processReleased_0)))))
                    false)))
                :jm_processReleased_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processReleasedStats_0)
                    (if (not (JR/eq (JR/fget jthis :currentRunnable) (JR/scall 'NullRunnable :jm_getInstance_0)))
                        (do
                        (JR/fset jthis :currentRunnable (JR/scall 'NullRunnable :jm_getInstance_0))
                        (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19743)) :jm_processReleased_0))
                        (do
                        nil))
                    true))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19724))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19724])] (vreset! l_touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0)) (vreset! l_rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19724 "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,") (vreset! l_runnable (let [ l_globals (volatile! nil) l_logUtil (volatile! nil) l_commonStrings (volatile! nil) l_gdNodeStatsFactory (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) jthis (JR/anon 'ABRunnable jthis {
                    :jm_run_0 (fn [jthis] (let [ l_e (volatile! nil)]
                        (try (do
                            (JR/invoke (JR/fget jthis :gdNodeStatsFactory) :jm_push_2 0 19724)
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19743)) :jm_process_0)
                            (JR/invoke (JR/fget jthis :gdNodeStatsFactory) :jm_push_2 1 19724))
                            (catch Throwable jt (let [je (JR/caught jt)] (cond
                                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                            (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s "Runnable")) jthis (JR/fget (JR/fget jthis :commonStrings) :RUN) @l_e)) :else (throw jt)))))))} [])] (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_logUtil (JR/scall 'LogUtil :jm_getInstance_0)) (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0)) (vreset! l_gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) jthis)) jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19724)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19724"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19724) @l_NODE_19724)
            (JR/invoke (JR/fget (JR/fget this :gdNodes) :runnableList) :jm_add_1 (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19724)))
            (vreset! l_NODE_19748 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19748 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_size (volatile! nil) l_ShipGDGameLayer (volatile! nil) l_Ship (volatile! nil) l_index (volatile! nil)](JR/method</xsl:text>
<xsl:text>
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_size (JR/invoke (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList) :jm_size_0))
                    (vreset! l_ShipGDGameLayer nil)
                    (vreset! l_Ship nil)
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (vreset! l_ShipGDGameLayer (JR/invoke (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList) :jm_get_1 @l_index))
                        (vreset! l_Ship (JR/fget @l_ShipGDGameLayer :gdObject))
                        (if (&lt; (JR/invoke @l_ShipGDGameLayer :jm_getXP_0) (JR/invoke (JR/fget jthis :gdUtil) :jm_SceneWindowWidth_0))
                            (do
                            (JR/jreturn true)))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if true
                            (do
                            (JR/jthrow (JR/jvm-new java.lang.RuntimeException)))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19748))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19748])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19748 "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19748)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19748"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19748) @l_NODE_19748)
            (vreset! l_NODE_19791 (let [ l_touchMotionGestureFactory (volatile! nil) l_rectangleCollisionUtil (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19791 (volatile! nil) l_runnable (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/fset jthis :currentRunnable @l_runnable)
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput l_size (volatile! nil) l_gameLayer (volatile! nil) l_point (volatile! nil) l_index (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (vreset! l_size (JR/invoke (JR/fget (JR/fget jthis :globals) :FireGDGameLayerList) :jm_size_0))
                    (vreset! l_gameLayer nil)
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (vreset! l_gameLayer (JR/invoke (JR/fget (JR/fget jthis :globals) :FireGDGameLayerList) :jm_get_1 @l_index))
                        (vreset! l_point (JR/invoke l_motionGestureEvent :jm_getCurrentPoint_0))
                        (if (JR/invoke (JR/fget jthis :rectangleCollisionUtil) :jm_isInside_6 (JR/invoke @l_gameLayer :jm_getXP_0) (- (JR/invoke @l_gameLayer :jm_getYP_0) 2) (JR/invoke @l_gameLayer :jm_getX2_0) (JR/add (JR/invoke @l_gameLayer :jm_getY2_0) 2) (JR/invoke @l_point :jm_getX_0) (JR/invoke @l_point :jm_getY_0))
                            (do
                            (if (JR/eq l_lastMotionGestureInput (JR/fget (JR/fget jthis :touchMotionGestureFactory) :PRESSED))
                                (do
                                (JR/jreturn (JR/invoke jthis :jm_process_0)))
                                (if (JR/eq l_lastMotionGestureInput (JR/fget (JR/fget jthis :touchMotionGestureFactory) :RELEASED))
                                (do
                                (JR/invoke jthis :jm_processReleased_0)))))
                            (do
                            (JR/invoke jthis :jm_processReleased_0)))))
                    false)))
                :jm_processReleased_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processReleasedStats_0)
                    (if (not (JR/eq (JR/fget jthis :currentRunnable) (JR/scall 'NullRunnable :jm_getInstance_0)))
                        (do
                        (JR/fset jthis :currentRunnable (JR/scall 'NullRunnable :jm_getInstance_0))
                        (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19810)) :jm_processReleased_0))
                        (do
                        nil))
                    true))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19791))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19791])] (vreset! l_touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0)) (vreset! l_rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19791 "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,") (vreset! l_runnable (let [ l_globals (volatile! nil) l_logUtil (volatile! nil) l_commonStrings (volatile! nil) l_gdNodeStatsFactory (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) jthis (JR/anon 'ABRunnable jthis {
                    :jm_run_0 (fn [jthis] (let [ l_e (volatile! nil)]
                        (try (do
                            (JR/invoke (JR/fget jthis :gdNodeStatsFactory) :jm_push_2 0 19791)
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19810)) :jm_process_0)
                            (JR/invoke (JR/fget jthis :gdNodeStatsFactory) :jm_push_2 1 19791))
                            (catch Throwable jt (let [je (JR/caught jt)] (cond
                                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                            (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s "Runnable")) jthis (JR/fget (JR/fget jthis :commonStrings) :RUN) @l_e)) :else (throw jt)))))))} [])] (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_logUtil (JR/scall 'LogUtil :jm_getInstance_0)) (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0)) (vreset! l_gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) jthis)) jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19791)))</xsl:text>
<xsl:text>
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19791"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19791) @l_NODE_19791)
            (JR/invoke (JR/fget (JR/fget this :gdNodes) :runnableList) :jm_add_1 (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19791)))
            (vreset! l_NODE_19815 (let [ l_groupLayerManagerListener (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19815 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result (JR/invoke jthis :jm_processC_0))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19815))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processC_0 (fn [jthis] (let [ l_size (volatile! nil)]
                    (vreset! l_size (JR/invoke (JR/fget jthis :groupLayerManagerListener) :jm_getGroupSize_1 (JR/fget (JR/fget jthis :globals) :BulletGroupInterface)))
                    (if (&lt; @l_size 1)
                        (do
                        true)
                        (do
                        false))))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19815])] (vreset! l_groupLayerManagerListener (JR/scall 'GroupLayerManagerListener :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19815 "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19815)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19815"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19815) @l_NODE_19815)
            (vreset! l_NODE_19911 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19911 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_size (volatile! nil) l_index (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (JR/fget jthis :CONDITION_AS_STRING_19911) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                    (JR/aset* (JR/fget (JR/fget jthis :globals) :inputProcessorArray) (JR/sget 'Canvas "LEFT") (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_hasPressed (volatile! false) jthis (JR/anon 'GDRGameInputProcessor jthis {
                        :jm_processEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                            (JR/invoke (JR/fget jthis :releasedGameInputProcessor) :jm_processEvent_2 l_allbinaryLayerManager l_gameKeyEvent)
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19925)) :jm_process_0)))
                        :jm_processReleasedEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19925)) :jm_processReleased_0)
                            (JR/invoke (JR/fget jthis :releasedGameInputProcessor) :jm_processReleasedEvent_2 l_allbinaryLayerManager l_gameKeyEvent)))} [])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_hasPressed false) jthis))
                    (vreset! l_size (JR/fget (JR/scall 'InputFactory :jm_getInstance_0) :MAX))
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (if (not (JR/eq @l_index (JR/sget 'Canvas "LEFT")))
                            (do
                            (JR/aset* (JR/fget (JR/fget jthis :globals) :unmappedInputProcessorArray) @l_index (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_hasPressed (volatile! false) jthis (JR/anon 'GameInputProcessor jthis {
                                :jm_processEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                                    nil))
                                :jm_processReleasedEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                                    nil))
                                :jm_process_2 (fn [jthis p_allbinaryLayerManager p_keyAsInteger] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_keyAsInteger p_keyAsInteger]
                                    nil))
                                :jm_processReleased_2 (fn [jthis p_allbinaryLayerManager p_keyAsInteger] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_keyAsInteger p_keyAsInteger]
                                    nil))} [])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_hasPressed false) jthis))))))
                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19911) (GDNode/jnew_1 19911))
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19911))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19911])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19911 "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19911)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19911"))))</xsl:text>
<xsl:text>
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19911) @l_NODE_19911)
            (vreset! l_NODE_19930 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19930 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_size (volatile! nil) l_ShipGDGameLayer (volatile! nil) l_Ship (volatile! nil) l_index (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_size (JR/invoke (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList) :jm_size_0))
                    (vreset! l_ShipGDGameLayer nil)
                    (vreset! l_Ship nil)
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (vreset! l_ShipGDGameLayer (JR/invoke (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList) :jm_get_1 @l_index))
                        (vreset! l_Ship (JR/fget @l_ShipGDGameLayer :gdObject))
                        (if (&gt; (JR/invoke @l_ShipGDGameLayer :jm_getXP_0) 50)
                            (do
                            (JR/jreturn true)))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if true
                            (do
                            (JR/jthrow (JR/jvm-new java.lang.RuntimeException)))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19930))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19930])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19930 "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19930)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19930"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19930) @l_NODE_19930)
            (vreset! l_NODE_19973 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19973 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_size (volatile! nil) l_index (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (JR/fget jthis :CONDITION_AS_STRING_19973) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                    (JR/aset* (JR/fget (JR/fget jthis :globals) :inputProcessorArray) (JR/sget 'Canvas "RIGHT") (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_hasPressed (volatile! false) jthis (JR/anon 'GDRGameInputProcessor jthis {
                        :jm_processEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                            (JR/invoke (JR/fget jthis :releasedGameInputProcessor) :jm_processEvent_2 l_allbinaryLayerManager l_gameKeyEvent)
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19987)) :jm_process_0)))
                        :jm_processReleasedEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19987)) :jm_processReleased_0)
                            (JR/invoke (JR/fget jthis :releasedGameInputProcessor) :jm_processReleasedEvent_2 l_allbinaryLayerManager l_gameKeyEvent)))} [])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_hasPressed false) jthis))
                    (vreset! l_size (JR/fget (JR/scall 'InputFactory :jm_getInstance_0) :MAX))
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (if (not (JR/eq @l_index (JR/sget 'Canvas "RIGHT")))
                            (do
                            (JR/aset* (JR/fget (JR/fget jthis :globals) :unmappedInputProcessorArray) @l_index (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_hasPressed (volatile! false) jthis (JR/anon 'GameInputProcessor jthis {
                                :jm_processEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                                    nil))
                                :jm_processReleasedEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                                    nil))
                                :jm_process_2 (fn [jthis p_allbinaryLayerManager p_keyAsInteger] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_keyAsInteger p_keyAsInteger]
                                    nil))
                                :jm_processReleased_2 (fn [jthis p_allbinaryLayerManager p_keyAsInteger] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_keyAsInteger p_keyAsInteger]
                                    nil))} [])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_hasPressed false) jthis))))))
                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19973) (GDNode/jnew_1 19973))
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19973))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19973])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19973 "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19973)))</xsl:text>
<xsl:text>
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19973"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19973) @l_NODE_19973)
            (vreset! l_NODE_19992 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_19992 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_size (volatile! nil) l_ShipGDGameLayer (volatile! nil) l_Ship (volatile! nil) l_index (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_size (JR/invoke (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList) :jm_size_0))
                    (vreset! l_ShipGDGameLayer nil)
                    (vreset! l_Ship nil)
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (vreset! l_ShipGDGameLayer (JR/invoke (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList) :jm_get_1 @l_index))
                        (vreset! l_Ship (JR/fget @l_ShipGDGameLayer :gdObject))
                        (if (&lt; (JR/invoke @l_ShipGDGameLayer :jm_getXP_0) (unchecked-int (unchecked-subtract (JR/invoke (JR/fget jthis :gdUtil) :jm_SceneWindowWidth_0) 50)))
                            (do
                            (JR/jreturn true)))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (if true
                            (do
                            (JR/jthrow (JR/jvm-new java.lang.RuntimeException)))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_19992))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [19992])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_19992 "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19992)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19992"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19992) @l_NODE_19992)
            (vreset! l_NODE_20035 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20035 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_size (volatile! nil) l_index (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (JR/fget jthis :CONDITION_AS_STRING_20035) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                    (JR/aset* (JR/fget (JR/fget jthis :globals) :inputProcessorArray) (JR/sget 'Canvas "KEY_NUM0") (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_hasPressed (volatile! false) jthis (JR/anon 'GDRGameInputProcessor jthis {
                        :jm_processEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                            (JR/invoke (JR/fget jthis :releasedGameInputProcessor) :jm_processEvent_2 l_allbinaryLayerManager l_gameKeyEvent)
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_20049)) :jm_process_0)))
                        :jm_processReleasedEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_20049)) :jm_processReleased_0)
                            (JR/invoke (JR/fget jthis :releasedGameInputProcessor) :jm_processReleasedEvent_2 l_allbinaryLayerManager l_gameKeyEvent)))} [])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_hasPressed false) jthis))
                    (vreset! l_size (JR/fget (JR/scall 'InputFactory :jm_getInstance_0) :MAX))
                    (do (vreset! l_index 0)
                        (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                        (if (not (JR/eq @l_index (JR/sget 'Canvas "KEY_NUM0")))
                            (do
                            (JR/aset* (JR/fget (JR/fget jthis :globals) :unmappedInputProcessorArray) @l_index (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_hasPressed (volatile! false) jthis (JR/anon 'GameInputProcessor jthis {
                                :jm_processEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                                    nil))
                                :jm_processReleasedEvent_2 (fn [jthis p_allbinaryLayerManager p_gameKeyEvent] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_gameKeyEvent p_gameKeyEvent]
                                    nil))
                                :jm_process_2 (fn [jthis p_allbinaryLayerManager p_keyAsInteger] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_keyAsInteger p_keyAsInteger]
                                    nil))
                                :jm_processReleased_2 (fn [jthis p_allbinaryLayerManager p_keyAsInteger] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_keyAsInteger p_keyAsInteger]
                                    nil))} [])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_hasPressed false) jthis))))))
                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_20035) (GDNode/jnew_1 20035))
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20035))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20035])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20035 "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),") jthis))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20035)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20035"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20035) @l_NODE_20035)
            (vreset! l_NODE_20054 (let [ l_groupLayerManagerListener (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20054 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result (JR/invoke jthis :jm_processC_0))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20054))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processC_0 (fn [jthis] (let [ l_size (volatile! nil)]
                    (vreset! l_size (JR/invoke (JR/fget jthis :groupLayerManagerListener) :jm_getGroupSize_1 (JR/fget (JR/fget jthis :globals) :BulletGroupInterface)))
                    (if (&lt; @l_size 1)
                        (do
                        true)
                        (do
                        false))))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20054])] (vreset! l_groupLayerManagerListener (JR/scall 'GroupLayerManagerListener :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20054 "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20054)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20054"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20054) @l_NODE_20054)
            (vreset! l_NODE_20149 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20149 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_EnemySize3 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index2 (volatile! nil) l_initialSize2 (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil) l_EnemyIndex3 (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                    (vreset! l_EnemySize3 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
                    (do (vreset! l_EnemyIndex3 0)
                        (JR/jfor false false (&lt; @l_EnemyIndex3 @l_EnemySize3) (do (JR/vinc l_EnemyIndex3 1 :int false))
                        (vreset! l_gdGameLayerList (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_EnemyIndex3))
                        (vreset! l_index2 0)
                        (JR/jwhile false false (&lt; @l_index2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (vreset! l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 @l_index2))
                            (vreset! l_index 0)
                            (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                                (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                    (do
                                    (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                        (do
                                        (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20149)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                        (JR/jreturn @l_result)))
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 9 @l_gameLayer2)
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 25 @l_gameLayer)
                                    (vreset! l_result true)))
                                (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                    (do
                                    (JR/vinc l_index -1 :int false)))
                                (JR/vinc l_index 1 :int false))
                            (if (&gt; @l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                                (do
                                (JR/vinc l_index2 -1 :int false)))
                            (JR/vinc l_index2 1 :int false))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processIndex_1 (fn [jthis p_index3] (let [ l_index3 p_index3 l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_EnemySize3 (volatile! nil) l_gdGameLayerList (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil) l_EnemyIndex3 (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                    (vreset! l_EnemySize3 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
                    (do (vreset! l_EnemyIndex3 0)
                        (JR/jfor false false (&lt; @l_EnemyIndex3 @l_EnemySize3) (do (JR/vinc l_EnemyIndex3 1 :int false))
                        (vreset! l_gdGameLayerList (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_EnemyIndex3))
                        (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 l_index3))
                        (vreset! l_index 0)
                        (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                            (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                (do
                                (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20149)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 9 @l_gameLayer2)</xsl:text>
<xsl:text>
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 25 @l_gameLayer)
                                (vreset! l_result true)))
                            (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (do
                                (JR/vinc l_index -1 :int false)))
                            (JR/vinc l_index 1 :int false))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil) l_BulletGDGameLayerList (volatile! nil) l_BulletGDGameLayer (volatile! nil) l_Bullet (volatile! nil) l_sizeG25 (volatile! nil) l_EnemyGDGameLayerList25 (volatile! nil) l_EnemyGDGameLayer25 (volatile! nil) l_Enemy25 (volatile! nil) l_indexG25 (volatile! nil) l_e (volatile! nil)](JR/method
                    (vreset! l_result false)
                    (try (do
                        (vreset! l_BulletGDGameLayerList (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                        (if (== (JR/invoke @l_BulletGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BulletGDGameLayer (JR/invoke @l_BulletGDGameLayerList :jm_get_1 0))
                        (vreset! l_Bullet (JR/fget @l_BulletGDGameLayer :gdObject))
                        (vreset! l_sizeG25 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
                        (do (vreset! l_indexG25 0)
                            (JR/jfor false false (&lt; @l_indexG25 @l_sizeG25) (do (JR/vinc l_indexG25 1 :int false))
                            (vreset! l_EnemyGDGameLayerList25 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_indexG25))
                            (if (== (JR/invoke @l_EnemyGDGameLayerList25 :jm_size_0) 0)
                                (do
                                (JR/jreturn false)))
                            (vreset! l_EnemyGDGameLayer25 (JR/invoke @l_EnemyGDGameLayerList25 :jm_get_1 0))
                            (vreset! l_Enemy25 (JR/fget @l_EnemyGDGameLayer25 :gdObject))
                            (if (JR/invoke (JR/invoke @l_EnemyGDGameLayer25 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_EnemyGDGameLayer25 @l_BulletGDGameLayer)
                                (do
                                (if (JR/invoke @l_EnemyGDGameLayer25 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20149)) (JR/s " GD Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* l_gameLayerArray 9 @l_BulletGDGameLayer)
                                (JR/aset* l_gameLayerArray 25 @l_EnemyGDGameLayer25)
                                (vreset! l_result true))))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20149))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    @l_result)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20149])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20149 "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20149)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20149"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20149) @l_NODE_20149)
            (vreset! l_NODE_20263 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20263 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index2 (volatile! nil) l_initialSize2 (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BombGDGameLayerList))
                    (vreset! l_index2 0)
                    (JR/jwhile false false (&lt; @l_index2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 @l_index2))
                        (vreset! l_index 0)
                        (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                            (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                (do
                                (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20263)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 9 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 41 @l_gameLayer)
                                (vreset! l_result true)))
                            (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (do
                                (JR/vinc l_index -1 :int false)))
                            (JR/vinc l_index 1 :int false))
                        (if (&gt; @l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (do
                            (JR/vinc l_index2 -1 :int false)))
                        (JR/vinc l_index2 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processIndex_1 (fn [jthis p_index3] (let [ l_index3 p_index3 l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BombGDGameLayerList))
                    (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 l_index3))
                    (vreset! l_index 0)
                    (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                        (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                            (do
                            (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20263)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))</xsl:text>
<xsl:text>
                                (JR/jreturn @l_result)))
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 9 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 41 @l_gameLayer)
                            (vreset! l_result true)))
                        (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (do
                            (JR/vinc l_index -1 :int false)))
                        (JR/vinc l_index 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil) l_BulletGDGameLayerList (volatile! nil) l_BulletGDGameLayer (volatile! nil) l_Bullet (volatile! nil) l_BombGDGameLayerList (volatile! nil) l_BombGDGameLayer25 (volatile! nil) l_Bomb25 (volatile! nil) l_e (volatile! nil)](JR/method
                    (vreset! l_result false)
                    (try (do
                        (vreset! l_BulletGDGameLayerList (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                        (if (== (JR/invoke @l_BulletGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BulletGDGameLayer (JR/invoke @l_BulletGDGameLayerList :jm_get_1 0))
                        (vreset! l_Bullet (JR/fget @l_BulletGDGameLayer :gdObject))
                        (vreset! l_BombGDGameLayerList (JR/fget (JR/fget jthis :globals) :BombGDGameLayerList))
                        (if (== (JR/invoke @l_BombGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BombGDGameLayer25 (JR/invoke @l_BombGDGameLayerList :jm_get_1 0))
                        (vreset! l_Bomb25 (JR/fget @l_BombGDGameLayer25 :gdObject))
                        (if (JR/invoke (JR/invoke @l_BombGDGameLayer25 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_BombGDGameLayer25 @l_BulletGDGameLayer)
                            (do
                            (if (JR/invoke @l_BombGDGameLayer25 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20263)) (JR/s " GD Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                (JR/jreturn @l_result)))
                            (JR/aset* l_gameLayerArray 9 @l_BulletGDGameLayer)
                            (JR/aset* l_gameLayerArray 41 @l_BombGDGameLayer25)
                            (vreset! l_result true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20263))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    @l_result)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20263])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20263 "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20263)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20263"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20263) @l_NODE_20263)
            (vreset! l_NODE_20359 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20359 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index2 (volatile! nil) l_initialSize2 (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BaseGDGameLayerList))
                    (vreset! l_index2 0)
                    (JR/jwhile false false (&lt; @l_index2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 @l_index2))
                        (vreset! l_index 0)
                        (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                            (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                (do
                                (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20359)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 9 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 44 @l_gameLayer)
                                (vreset! l_result true)))
                            (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (do
                                (JR/vinc l_index -1 :int false)))
                            (JR/vinc l_index 1 :int false))
                        (if (&gt; @l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (do
                            (JR/vinc l_index2 -1 :int false)))
                        (JR/vinc l_index2 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processIndex_1 (fn [jthis p_index3] (let [ l_index3 p_index3 l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BaseGDGameLayerList))
                    (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 l_index3))
                    (vreset! l_index 0)
                    (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                        (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                            (do
                            (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20359)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))</xsl:text>
<xsl:text>
                                (JR/jreturn @l_result)))
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 9 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 44 @l_gameLayer)
                            (vreset! l_result true)))
                        (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (do
                            (JR/vinc l_index -1 :int false)))
                        (JR/vinc l_index 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil) l_BulletGDGameLayerList (volatile! nil) l_BulletGDGameLayer (volatile! nil) l_Bullet (volatile! nil) l_BaseGDGameLayerList (volatile! nil) l_BaseGDGameLayer25 (volatile! nil) l_Base25 (volatile! nil) l_e (volatile! nil)](JR/method
                    (vreset! l_result false)
                    (try (do
                        (vreset! l_BulletGDGameLayerList (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                        (if (== (JR/invoke @l_BulletGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BulletGDGameLayer (JR/invoke @l_BulletGDGameLayerList :jm_get_1 0))
                        (vreset! l_Bullet (JR/fget @l_BulletGDGameLayer :gdObject))
                        (vreset! l_BaseGDGameLayerList (JR/fget (JR/fget jthis :globals) :BaseGDGameLayerList))
                        (if (== (JR/invoke @l_BaseGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BaseGDGameLayer25 (JR/invoke @l_BaseGDGameLayerList :jm_get_1 0))
                        (vreset! l_Base25 (JR/fget @l_BaseGDGameLayer25 :gdObject))
                        (if (JR/invoke (JR/invoke @l_BaseGDGameLayer25 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_BaseGDGameLayer25 @l_BulletGDGameLayer)
                            (do
                            (if (JR/invoke @l_BaseGDGameLayer25 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20359)) (JR/s " GD Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                (JR/jreturn @l_result)))
                            (JR/aset* l_gameLayerArray 9 @l_BulletGDGameLayer)
                            (JR/aset* l_gameLayerArray 44 @l_BaseGDGameLayer25)
                            (vreset! l_result true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20359))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    @l_result)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20359])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20359 "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20359)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20359"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20359) @l_NODE_20359)
            (vreset! l_NODE_20460 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20460 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_BulletGDGameLayer (volatile! nil) l_Bullet (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_BulletGDGameLayer (JR/aget* l_gameLayerArray 9))
                        (vreset! l_Bullet (JR/fget @l_BulletGDGameLayer :gdObject))
                        (if (&lt; (JR/invoke @l_BulletGDGameLayer :jm_getYP_0) (unchecked-int (unchecked-negate (JR/c2i (JR/invoke @l_Bullet :jm_Height_1 nil)))))
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20460))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20460])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20460 "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20460)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20460"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20460) @l_NODE_20460)
            (vreset! l_NODE_20548 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_gdExtensionGDNodes (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20548 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    false))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_BombGDGameLayer (volatile! nil) l_Bomb (volatile! nil) l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (vreset! l_BombGDGameLayer (JR/aget* l_gameLayerArray 16))
                        (vreset! l_Bomb (JR/fget @l_BombGDGameLayer :gdObject))
                        (if (&gt; (JR/invoke @l_BombGDGameLayer :jm_getYP_0) (JR/invoke (JR/fget jthis :gdUtil) :jm_SceneWindowHeight_0))
                            (do
                            (JR/jreturn true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond</xsl:text>
<xsl:text>
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20548))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    false)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20548])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20548 "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20548)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20548"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20548) @l_NODE_20548)
            (vreset! l_NODE_20608 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20608 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index2 (volatile! nil) l_initialSize2 (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :BombGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BaseGDGameLayerList))
                    (vreset! l_index2 0)
                    (JR/jwhile false false (&lt; @l_index2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 @l_index2))
                        (vreset! l_index 0)
                        (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                            (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                (do
                                (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20608)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 16 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 44 @l_gameLayer)
                                (vreset! l_result true)))
                            (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (do
                                (JR/vinc l_index -1 :int false)))
                            (JR/vinc l_index 1 :int false))
                        (if (&gt; @l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (do
                            (JR/vinc l_index2 -1 :int false)))
                        (JR/vinc l_index2 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processIndex_1 (fn [jthis p_index3] (let [ l_index3 p_index3 l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :BombGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BaseGDGameLayerList))
                    (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 l_index3))
                    (vreset! l_index 0)
                    (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                        (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                            (do
                            (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20608)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                (JR/jreturn @l_result)))
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 16 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 44 @l_gameLayer)
                            (vreset! l_result true)))
                        (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (do
                            (JR/vinc l_index -1 :int false)))
                        (JR/vinc l_index 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil) l_BombGDGameLayerList (volatile! nil) l_BombGDGameLayer (volatile! nil) l_Bomb (volatile! nil) l_BaseGDGameLayerList (volatile! nil) l_BaseGDGameLayer25 (volatile! nil) l_Base25 (volatile! nil) l_e (volatile! nil)](JR/method
                    (vreset! l_result false)
                    (try (do
                        (vreset! l_BombGDGameLayerList (JR/fget (JR/fget jthis :globals) :BombGDGameLayerList))
                        (if (== (JR/invoke @l_BombGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BombGDGameLayer (JR/invoke @l_BombGDGameLayerList :jm_get_1 0))
                        (vreset! l_Bomb (JR/fget @l_BombGDGameLayer :gdObject))
                        (vreset! l_BaseGDGameLayerList (JR/fget (JR/fget jthis :globals) :BaseGDGameLayerList))
                        (if (== (JR/invoke @l_BaseGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BaseGDGameLayer25 (JR/invoke @l_BaseGDGameLayerList :jm_get_1 0))
                        (vreset! l_Base25 (JR/fget @l_BaseGDGameLayer25 :gdObject))
                        (if (JR/invoke (JR/invoke @l_BaseGDGameLayer25 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_BaseGDGameLayer25 @l_BombGDGameLayer)
                            (do
                            (if (JR/invoke @l_BaseGDGameLayer25 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20608)) (JR/s " GD Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                (JR/jreturn @l_result)))
                            (JR/aset* l_gameLayerArray 16 @l_BombGDGameLayer)
                            (JR/aset* l_gameLayerArray 44 @l_BaseGDGameLayer25)
                            (vreset! l_result true))))</xsl:text>
<xsl:text>
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20608))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    @l_result)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20608])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20608 "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20608)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20608"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20608) @l_NODE_20608)
            (vreset! l_NODE_20727 (let [ l_gameTickTimeDelayHelper (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_resources (volatile! nil) l_EVENT_AS_STRING_20722 (volatile! nil) l_CONDITION_AS_STRING_20727 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/fset (JR/fget (JR/fget jthis :globals) :</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[2]/parameters[2],'&quot;','')"/><xsl:text>TimeDelayHelper) :delay (unchecked-int (unchecked-multiply 1000 15)))
                    (if (JR/invoke (JR/fget (JR/fget jthis :globals) :</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[2]/parameters[2],'&quot;','')"/><xsl:text>TimeDelayHelper) :jm_isTime_1 (JR/fget (JR/fget jthis :gameTickTimeDelayHelper) :startTime))
                        (do
                        true)
                        (do
                        false))))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20727))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20727])] (vreset! l_gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_resources (JR/scall 'GD0SpecialAnimationGDResources :jm_getInstance_0)) (vreset! l_EVENT_AS_STRING_20722 "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=") (vreset! l_CONDITION_AS_STRING_20727 "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,</xsl:text><xsl:value-of select="translate((/game/layouts[1]//actions[type/value='ResetTimer'])[2]/parameters[2],'&quot;','')"/><xsl:text>,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20727)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20727"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20727) @l_NODE_20727)
            (vreset! l_NODE_20749 (let [ l_groupLayerManagerListener (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20749 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result (JR/invoke jthis :jm_processC_0))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20749))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processC_0 (fn [jthis] (let [ l_size (volatile! nil)]
                    (vreset! l_size (JR/invoke (JR/fget jthis :groupLayerManagerListener) :jm_getGroupSize_1 (JR/fget (JR/fget jthis :globals) :UFOGroupInterface)))
                    (if (&lt; @l_size 1)
                        (do
                        true)
                        (do
                        false))))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20749])] (vreset! l_groupLayerManagerListener (JR/scall 'GroupLayerManagerListener :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20749 "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20749)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20749"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20749) @l_NODE_20749)
            (vreset! l_NODE_20833 (let [ l_CONDITION_AS_STRING_20833 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond</xsl:text>
<xsl:text>
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20833))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20833])] (vreset! l_CONDITION_AS_STRING_20833 "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20833)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20833"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20833) @l_NODE_20833)
            (vreset! l_NODE_20882 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_20882 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index2 (volatile! nil) l_initialSize2 (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :UFOGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                    (vreset! l_index2 0)
                    (JR/jwhile false false (&lt; @l_index2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 @l_index2))
                        (vreset! l_index 0)
                        (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                            (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                (do
                                (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20882)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 15 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 34 @l_gameLayer)
                                (vreset! l_result true)))
                            (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (do
                                (JR/vinc l_index -1 :int false)))
                            (JR/vinc l_index 1 :int false))
                        (if (&gt; @l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (do
                            (JR/vinc l_index2 -1 :int false)))
                        (JR/vinc l_index2 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processIndex_1 (fn [jthis p_index3] (let [ l_index3 p_index3 l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :UFOGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                    (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 l_index3))
                    (vreset! l_index 0)
                    (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                        (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                            (do
                            (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20882)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                (JR/jreturn @l_result)))
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 15 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 34 @l_gameLayer)
                            (vreset! l_result true)))
                        (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (do
                            (JR/vinc l_index -1 :int false)))
                        (JR/vinc l_index 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil) l_BulletGDGameLayerList (volatile! nil) l_BulletGDGameLayer25 (volatile! nil) l_Bullet25 (volatile! nil) l_UFOGDGameLayerList (volatile! nil) l_UFOGDGameLayer (volatile! nil) l_UFO (volatile! nil) l_e (volatile! nil)](JR/method
                    (vreset! l_result false)
                    (try (do
                        (vreset! l_BulletGDGameLayerList (JR/fget (JR/fget jthis :globals) :BulletGDGameLayerList))
                        (if (== (JR/invoke @l_BulletGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BulletGDGameLayer25 (JR/invoke @l_BulletGDGameLayerList :jm_get_1 0))
                        (vreset! l_Bullet25 (JR/fget @l_BulletGDGameLayer25 :gdObject))
                        (vreset! l_UFOGDGameLayerList (JR/fget (JR/fget jthis :globals) :UFOGDGameLayerList))
                        (if (== (JR/invoke @l_UFOGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_UFOGDGameLayer (JR/invoke @l_UFOGDGameLayerList :jm_get_1 0))
                        (vreset! l_UFO (JR/fget @l_UFOGDGameLayer :gdObject))
                        (if (JR/invoke (JR/invoke @l_BulletGDGameLayer25 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_BulletGDGameLayer25 @l_UFOGDGameLayer)
                            (do
                            (if (JR/invoke @l_BulletGDGameLayer25 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_20882)) (JR/s " GD Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                (JR/jreturn @l_result)))
                            (JR/aset* l_gameLayerArray 15 @l_UFOGDGameLayer)
                            (JR/aset* l_gameLayerArray 34 @l_BulletGDGameLayer25)
                            (vreset! l_result true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_20882))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))</xsl:text>
<xsl:text>
                    @l_result)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [20882])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_20882 "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20882)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20882"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20882) @l_NODE_20882)
            (vreset! l_NODE_21019 (let [ l_groupLayerManagerListener (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_21019 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)]
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result (JR/invoke jthis :jm_processC_0))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_21019))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processC_0 (fn [jthis] (let [ l_size (volatile! nil)]
                    (vreset! l_size (JR/invoke (JR/fget jthis :groupLayerManagerListener) :jm_getGroupSize_1 (JR/fget (JR/fget jthis :globals) :EnemyGroupInterface)))
                    (if (== @l_size 0)
                        (do
                        true)
                        (do
                        false))))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [21019])] (vreset! l_groupLayerManagerListener (JR/scall 'GroupLayerManagerListener :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_21019 "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21019)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21019"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21019) @l_NODE_21019)
            (vreset! l_NODE_21177 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_21177 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (if (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_21179)) :jm_process_0)
                        (do
                        (vreset! l_result true)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processSub_0)
                        (JR/jreturn @l_result)))
                    (if (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_21198)) :jm_process_0)
                        (do
                        (vreset! l_result true)))
                    (if @l_result
                        (do
                        (JR/invoke jthis :jm_processSub_0)
                        (JR/jreturn @l_result)))
                    @l_result)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (if (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_21179)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                        (do
                        (JR/invoke jthis :jm_processMotionSub_2 l_motionGestureEvent l_lastMotionGestureInput)
                        (JR/jreturn true)))
                    (if (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_21198)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                        (do
                        (JR/invoke jthis :jm_processMotionSub_2 l_motionGestureEvent l_lastMotionGestureInput)
                        (JR/jreturn true)))
                    false)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (if (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_21179)) :jm_processGD_1 l_gameLayerArray)
                        (do
                        (JR/invoke jthis :jm_processArraySub_1 l_gameLayerArray)
                        (JR/jreturn true)))
                    (if (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_21198)) :jm_processGD_1 l_gameLayerArray)
                        (do
                        (JR/invoke jthis :jm_processArraySub_1 l_gameLayerArray)
                        (JR/jreturn true)))
                    false)))
                :jm_processSub_0 (fn [jthis] (let []
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_21224)) :jm_process_0)))
                :jm_processMotionSub_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_21224)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
                :jm_processArraySub_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray]
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_21224)) :jm_processGD_1 l_gameLayerArray)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [21177])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_21177 "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21177)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21177"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21177) @l_NODE_21177)</xsl:text>
<xsl:text>
            (vreset! l_NODE_21179 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_21179 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_EnemySize3 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index2 (volatile! nil) l_initialSize2 (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil) l_EnemyIndex3 (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList))
                    (vreset! l_EnemySize3 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
                    (do (vreset! l_EnemyIndex3 0)
                        (JR/jfor false false (&lt; @l_EnemyIndex3 @l_EnemySize3) (do (JR/vinc l_EnemyIndex3 1 :int false))
                        (vreset! l_gdGameLayerList (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_EnemyIndex3))
                        (vreset! l_index2 0)
                        (JR/jwhile false false (&lt; @l_index2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (vreset! l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 @l_index2))
                            (vreset! l_index 0)
                            (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                                (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                    (do
                                    (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                        (do
                                        (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_21179)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                        (JR/jreturn @l_result)))
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 7 @l_gameLayer2)
                                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 25 @l_gameLayer)
                                    (vreset! l_result true)))
                                (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                    (do
                                    (JR/vinc l_index -1 :int false)))
                                (JR/vinc l_index 1 :int false))
                            (if (&gt; @l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                                (do
                                (JR/vinc l_index2 -1 :int false)))
                            (JR/vinc l_index2 1 :int false))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processIndex_1 (fn [jthis p_index3] (let [ l_index3 p_index3 l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_EnemySize3 (volatile! nil) l_gdGameLayerList (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil) l_EnemyIndex3 (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList))
                    (vreset! l_EnemySize3 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
                    (do (vreset! l_EnemyIndex3 0)
                        (JR/jfor false false (&lt; @l_EnemyIndex3 @l_EnemySize3) (do (JR/vinc l_EnemyIndex3 1 :int false))
                        (vreset! l_gdGameLayerList (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_EnemyIndex3))
                        (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 l_index3))
                        (vreset! l_index 0)
                        (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                            (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                (do
                                (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_21179)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 7 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 25 @l_gameLayer)
                                (vreset! l_result true)))
                            (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (do
                                (JR/vinc l_index -1 :int false)))
                            (JR/vinc l_index 1 :int false))))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil) l_ShipGDGameLayerList (volatile! nil) l_ShipGDGameLayer (volatile! nil) l_Ship (volatile! nil) l_sizeG25 (volatile! nil) l_EnemyGDGameLayerList25 (volatile! nil) l_EnemyGDGameLayer25 (volatile! nil) l_Enemy25 (volatile! nil) l_indexG25 (volatile! nil) l_e (volatile! nil)](JR/method
                    (vreset! l_result false)
                    (try (do
                        (vreset! l_ShipGDGameLayerList (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList))
                        (if (== (JR/invoke @l_ShipGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_ShipGDGameLayer (JR/invoke @l_ShipGDGameLayerList :jm_get_1 0))
                        (vreset! l_Ship (JR/fget @l_ShipGDGameLayer :gdObject))
                        (vreset! l_sizeG25 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_size_0))
                        (do (vreset! l_indexG25 0)
                            (JR/jfor false false (&lt; @l_indexG25 @l_sizeG25) (do (JR/vinc l_indexG25 1 :int false))
                            (vreset! l_EnemyGDGameLayerList25 (JR/invoke (JR/fget (JR/fget jthis :globals) :EnemyGDGameLayerListOfList) :jm_get_1 @l_indexG25))
                            (if (== (JR/invoke @l_EnemyGDGameLayerList25 :jm_size_0) 0)
                                (do
                                (JR/jreturn false)))
                            (vreset! l_EnemyGDGameLayer25 (JR/invoke @l_EnemyGDGameLayerList25 :jm_get_1 0))
                            (vreset! l_Enemy25 (JR/fget @l_EnemyGDGameLayer25 :gdObject))
                            (if (JR/invoke (JR/invoke @l_EnemyGDGameLayer25 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_EnemyGDGameLayer25 @l_ShipGDGameLayer)
                                (do
                                (if (JR/invoke @l_EnemyGDGameLayer25 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_21179)) (JR/s " GD Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* l_gameLayerArray 7 @l_ShipGDGameLayer)
                                (JR/aset* l_gameLayerArray 25 @l_EnemyGDGameLayer25)
                                (vreset! l_result true))))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_21179))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))</xsl:text>
<xsl:text>
                    @l_result)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [21179])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_21179 "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21179)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21179"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21179) @l_NODE_21179)
            (vreset! l_NODE_21198 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_21198 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [ l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_index2 (volatile! nil) l_initialSize2 (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BombGDGameLayerList))
                    (vreset! l_index2 0)
                    (JR/jwhile false false (&lt; @l_index2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                        (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 @l_index2))
                        (vreset! l_index 0)
                        (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                            (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                                (do
                                (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                    (do
                                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_21198)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                    (JR/jreturn @l_result)))
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 7 @l_gameLayer2)
                                (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 41 @l_gameLayer)
                                (vreset! l_result true)))
                            (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                                (do
                                (JR/vinc l_index -1 :int false)))
                            (JR/vinc l_index 1 :int false))
                        (if (&gt; @l_initialSize2 (JR/invoke @l_gdGameLayerList2 :jm_size_0))
                            (do
                            (JR/vinc l_index2 -1 :int false)))
                        (JR/vinc l_index2 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processIndex_1 (fn [jthis p_index3] (let [ l_index3 p_index3 l_result (volatile! nil) l_gdGameLayerList2 (volatile! nil) l_gdGameLayerList (volatile! nil) l_gameLayer2 (volatile! nil) l_index (volatile! nil) l_initialSize (volatile! nil) l_gameLayer (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (vreset! l_result false)
                    (vreset! l_gdGameLayerList2 (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList))
                    (vreset! l_gdGameLayerList (JR/fget (JR/fget jthis :globals) :BombGDGameLayerList))
                    (vreset! l_gameLayer2 (JR/invoke @l_gdGameLayerList2 :jm_get_1 l_index3))
                    (vreset! l_index 0)
                    (JR/jwhile false false (&lt; @l_index (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                        (vreset! l_gameLayer (JR/invoke @l_gdGameLayerList :jm_get_1 @l_index))
                        (if (JR/invoke (JR/invoke @l_gameLayer2 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_gameLayer2 @l_gameLayer)
                            (do
                            (if (JR/invoke @l_gameLayer2 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_21198)) (JR/s " Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                (JR/jreturn @l_result)))
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 0 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 1 @l_gameLayer)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 7 @l_gameLayer2)
                            (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :tempGameLayerArray) 41 @l_gameLayer)
                            (vreset! l_result true)))
                        (if (&gt; @l_initialSize (JR/invoke @l_gdGameLayerList :jm_size_0))
                            (do
                            (JR/vinc l_index -1 :int false)))
                        (JR/vinc l_index 1 :int false))
                    (JR/invoke-super 'GDNode jthis :jm_processStatsE_0)
                    @l_result)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_result (volatile! nil) l_ShipGDGameLayerList (volatile! nil) l_ShipGDGameLayer (volatile! nil) l_Ship (volatile! nil) l_BombGDGameLayerList (volatile! nil) l_BombGDGameLayer25 (volatile! nil) l_Bomb25 (volatile! nil) l_e (volatile! nil)](JR/method
                    (vreset! l_result false)
                    (try (do
                        (vreset! l_ShipGDGameLayerList (JR/fget (JR/fget jthis :globals) :ShipGDGameLayerList))
                        (if (== (JR/invoke @l_ShipGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_ShipGDGameLayer (JR/invoke @l_ShipGDGameLayerList :jm_get_1 0))
                        (vreset! l_Ship (JR/fget @l_ShipGDGameLayer :gdObject))
                        (vreset! l_BombGDGameLayerList (JR/fget (JR/fget jthis :globals) :BombGDGameLayerList))
                        (if (== (JR/invoke @l_BombGDGameLayerList :jm_size_0) 0)
                            (do
                            (JR/jreturn false)))
                        (vreset! l_BombGDGameLayer25 (JR/invoke @l_BombGDGameLayerList :jm_get_1 0))
                        (vreset! l_Bomb25 (JR/fget @l_BombGDGameLayer25 :gdObject))
                        (if (JR/invoke (JR/invoke @l_BombGDGameLayer25 :jm_getCollidableInferface_0) :jm_isCollision_2 @l_BombGDGameLayer25 @l_ShipGDGameLayer)
                            (do
                            (if (JR/invoke @l_BombGDGameLayer25 :jm_isDestroyed_0)
                                (do
                                (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (str (JR/s (JR/fget jthis :CONDITION_AS_STRING_21198)) (JR/s " GD Collision not allowed is already destroyed")) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                                (JR/jreturn @l_result)))
                            (JR/aset* l_gameLayerArray 7 @l_ShipGDGameLayer)
                            (JR/aset* l_gameLayerArray 41 @l_BombGDGameLayer25)
                            (vreset! l_result true))))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_21198))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    @l_result)))</xsl:text>
<xsl:text>
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [21198])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_21198 "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21198)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21198"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21198) @l_NODE_21198)
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationConditionGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutCondition name=Title
(ns GD1SpecialAnimationConditionGDNodes)

(JR/register 'GD1SpecialAnimationConditionGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :EMPTY_STRING nil)
  (JR/fdefault this :touchScreenFactory nil)
  (JR/fdefault this :touchMotionGestureFactory nil)
  (JR/fdefault this :rectangleCollisionUtil nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :groupLayerManagerListener nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdNodes nil)
  (JR/fdefault this :objectStrings nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :resources nil)
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :EMPTY_STRING (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING))
    (JR/fset this :touchScreenFactory (JR/scall 'TouchScreenFactory :jm_getInstance_0))
    (JR/fset this :touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0))
    (JR/fset this :rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :groupLayerManagerListener (JR/scall 'GroupLayerManagerListener :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdNodes (JR/invoke (JR/scall 'GDNodeUtil :jm_getInstance_0) :jm_getOrCreateInstance_1 1))
    (JR/fset this :objectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD1SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :resources (JR/scall 'GD1SpecialAnimationGDResources :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD1SpecialAnimationConditionGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1SpecialAnimationConditionGDNodes/jstatic_set_instance (GD1SpecialAnimationConditionGDNodes/jnew_0))))
        (GD1SpecialAnimationConditionGDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_NODE_22255 (volatile! nil) l_NODE_22392 (volatile! nil) l_NODE_22429 (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (vreset! l_NODE_22255 (let [ l_gameGlobalsFactory (volatile! nil) l_CONDITION_AS_STRING_22255 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let [](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (if (JR/fget (JR/fget jthis :gameGlobalsFactory) :newCanvas)
                        (do
                        (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (JR/fget jthis :CONDITION_AS_STRING_22255) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                        (JR/jreturn true)))
                    false)))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_22255))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [22255])] (vreset! l_gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_22255 "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22255)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22255"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22255) @l_NODE_22255)
            (vreset! l_NODE_22392 (let [ l_touchMotionGestureFactory (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_22392 (volatile! nil) l_released (volatile! false) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_22406)) :jm_process_0)
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (if (JR/eq (JR/invoke l_motionGestureEvent :jm_getMotionGesture_0) (JR/fget (JR/fget jthis :touchMotionGestureFactory) :RELEASED))
                        (do
                        (JR/fset jthis :released true)
                        (JR/jreturn false)))
                    (if (JR/eq (JR/invoke l_motionGestureEvent :jm_getMotionGesture_0) (JR/fget (JR/fget jthis :touchMotionGestureFactory) :PRESSED))
                        (do
                        (JR/fset jthis :released false)))
                    (if (JR/fget jthis :released)
                        (do
                        (JR/jreturn false)))
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_22406)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)
                    true)))
                :jm_processReleased_0 (fn [jthis] (let []
                    (JR/invoke jthis :jm_processReleasedStats_0)
                    (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_22406)) :jm_processReleased_0)
                    true))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))</xsl:text>
<xsl:text>
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_22392))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [22392])] (vreset! l_touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_22392 "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,") (vreset! l_released true) jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22392)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22392"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22392) @l_NODE_22392)
            (vreset! l_NODE_22429 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) l_CONDITION_AS_STRING_22429 (volatile! nil) jthis (JR/anon 'GDNode this {
                :jm_process_0 (fn [jthis] (let []
                    (JR/invoke-super 'GDNode jthis :jm_processStats_0)
                    (JR/invoke (JR/fget jthis :logUtil) :jm_putF_3 (JR/fget jthis :CONDITION_AS_STRING_22429) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS))
                    (JR/aset* (JR/fget (JR/fget jthis :globals) :anyKeyProcessorArray) 0 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) l_globals (volatile! nil) jthis (JR/anon 'GDRGameInputProcessor jthis {
                        :jm_process_2 (fn [jthis p_allbinaryLayerManager p_keyAsInteger] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_keyAsInteger p_keyAsInteger]
                            (JR/invoke (JR/fget jthis :releasedGameInputProcessor) :jm_process_2 l_allbinaryLayerManager l_keyAsInteger)
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_22440)) :jm_process_0)))
                        :jm_processReleased_2 (fn [jthis p_allbinaryLayerManager p_keyAsInteger] (let [ l_allbinaryLayerManager p_allbinaryLayerManager l_keyAsInteger p_keyAsInteger]
                            (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_22440)) :jm_processReleased_0)
                            (JR/invoke (JR/fget jthis :releasedGameInputProcessor) :jm_processReleased_2 l_allbinaryLayerManager l_keyAsInteger)))} [])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0)) jthis))
                    (JR/aset* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_22429) (GDNode/jnew_1 22429))
                    true))
                :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                    (JR/invoke-super 'GDNode jthis :jm_processMotionStats_1 l_motionGestureEvent)
                    (JR/invoke jthis :jm_process_0)))
                :jm_processGD_1 (fn [jthis p_gameLayerArray] (let [ l_gameLayerArray p_gameLayerArray l_e (volatile! nil)](JR/method
                    (JR/invoke-super 'GDNode jthis :jm_processGDStats_1 l_gameLayerArray)
                    (try (do
                        (JR/jreturn (JR/invoke jthis :jm_process_0)))
                        (catch Throwable jt (let [je (JR/caught jt)] (cond
                            (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                        (JR/invoke (JR/fget jthis :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget jthis :commonStrings) :EXCEPTION_LABEL)) (JR/s (JR/fget jthis :CONDITION_AS_STRING_22429))) jthis (JR/fget (JR/fget jthis :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
                    true)))
                :jm_processGDGameLayer_3 (fn [jthis p_gameLayer p_x p_y] (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y l_gdObject (volatile! nil)]
                    (vreset! l_gdObject (JR/fget l_gameLayer :gdObject))
                    (JR/invoke jthis :jm_processGDObject_3 @l_gdObject l_x l_y)))
                :jm_processGDObject_3 (fn [jthis p_gdObject p_x p_y] (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
                    (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))} [22429])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) (vreset! l_globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0)) (vreset! l_CONDITION_AS_STRING_22429 "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,") jthis))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22429)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22429"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22429) @l_NODE_22429)
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationConditionGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
