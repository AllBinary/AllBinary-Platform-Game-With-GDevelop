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

;;LayoutBuilder name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationBuilder)

(JR/register 'GD0SpecialAnimationBuilder 'SpecialAnimation '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :objectStrings nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdGlobalsObjectsFactory nil)
  (JR/fdefault this :gdObjectsFactory nil)
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :objectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdGlobalsObjectsFactory (JR/scall 'GDGlobalsGDObjectsFactory :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD0GDObjectsFactory :jm_getInstance_0))
  this)

    
(defn jm_createSpecialAnimationImageResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD0SpecialAnimationImageResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL)) (JR/s "GD0SpecialAnimationImageResources")) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createSpecialAnimationTouchImageResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD0SpecialAnimationTouchImageResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL)) (JR/s "GD0SpecialAnimationTouchImageResources")) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createSpecialAnimationGDResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD0SpecialAnimationGDResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createGlobalSpecialAnimationImageResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GDGlobalSpecialAnimationImageResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL)) (JR/s "GDGlobalSpecialAnimationImageResources")) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createGlobalsSpecialAnimationGDResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GDGlobalsGDResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_externalEventNodes (volatile! nil) l_externalLayoutNodes (volatile! nil) l_externalActionNodes (volatile! nil) l_externalConditionNodes (volatile! nil) l_externalOtherEventNodes (volatile! nil) l_externalObjectEventNodes (volatile! nil) l_actionNodes (volatile! nil) l_conditionNodes (volatile! nil) l_otherEventNodes (volatile! nil) l_objectEventNodes (volatile! nil) l_nodeArray (volatile! nil) l_size (volatile! nil) l_globalImageResources (volatile! nil) l_imageResources (volatile! nil) l_touchImageResources (volatile! nil) l_globalResources (volatile! nil) l_resources (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons 1.0)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append_1 (JR/fget (JR/fget this :commonStrings) :START)) :jm_append_1 ":GD0SpecialAnimationBuilder scale: ") :jm_appendfloat_1 @l_scale)) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        nil
        (JR/fset (JR/fget this :globals) :eventListenerInterfaceLastPoint (GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener/jnew_0))
        (JR/fset (JR/fget this :globals) :lastPointGDNode (let [ l_touchMotionGestureFactory (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) jthis (JR/anon 'GDNode this {
            :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                true))} [(unchecked-int (unchecked-negate (JR/c2i 14489)))])] (vreset! l_touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) jthis))
        (JR/fset (JR/fget this :globals) :mouseButtonGDNode_19564 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) jthis (JR/anon 'GDNode this {
            :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19564)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            :jm_processReleased_0 (fn [jthis] (let []
                (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_19564)) :jm_processReleased_0)))} [(unchecked-int (unchecked-negate (JR/c2i 19564)))])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) jthis))
        (vreset! l_externalEventNodes nil)
        (vreset! l_externalLayoutNodes nil)
        (vreset! l_externalActionNodes nil)
        (vreset! l_externalConditionNodes nil)
        (vreset! l_externalOtherEventNodes nil)
        (vreset! l_externalObjectEventNodes nil)
        (vreset! l_actionNodes nil)
        (vreset! l_conditionNodes nil)
        (vreset! l_otherEventNodes nil)
        (vreset! l_objectEventNodes nil)
        (vreset! l_nodeArray (JR/fget (JR/fget this :gameGlobals) :nodeArray))
        (vreset! l_size (JR/alen @l_nodeArray))
        (vreset! l_globalImageResources (JR/invoke this :jm_createGlobalSpecialAnimationImageResources_0))
        (vreset! l_imageResources (GD0SpecialAnimationBuilder/jm_createSpecialAnimationImageResources_0 this))
        (vreset! l_touchImageResources (GD0SpecialAnimationBuilder/jm_createSpecialAnimationTouchImageResources_0 this))
        (vreset! l_globalResources (JR/invoke this :jm_createGlobalsSpecialAnimationGDResources_0))
        (vreset! l_resources (GD0SpecialAnimationBuilder/jm_createSpecialAnimationGDResources_0 this))
        (vreset! l_externalEventNodes (JR/scall 'GD0SpecialAnimationExternalEventGDNodes :jm_getInstance_0))
        (vreset! l_externalLayoutNodes (JR/scall 'GD0SpecialAnimationExternalLayoutGDNodes :jm_getInstance_0))</xsl:text>
<xsl:text>
        (vreset! l_externalActionNodes (JR/scall 'GD0SpecialAnimationExternalActionGDNodes :jm_getInstance_0))
        (vreset! l_externalConditionNodes (JR/scall 'GD0SpecialAnimationExternalConditionGDNodes :jm_getInstance_0))
        (vreset! l_externalOtherEventNodes (JR/scall 'GD0SpecialAnimationExternalOtherEventGDNodes :jm_getInstance_0))
        (vreset! l_externalObjectEventNodes (JR/scall 'GD0SpecialAnimationExternalObjectEventGDNodes :jm_getInstance_0))
        (vreset! l_actionNodes (JR/scall 'GD0SpecialAnimationActionGDNodes :jm_getInstance_0))
        (vreset! l_conditionNodes (JR/scall 'GD0SpecialAnimationConditionGDNodes :jm_getInstance_0))
        (vreset! l_otherEventNodes (JR/scall 'GD0SpecialAnimationOtherEventGDNodes :jm_getInstance_0))
        (vreset! l_objectEventNodes (JR/scall 'GD0SpecialAnimationObjectEventGDNodes :jm_getInstance_0))
        (try (do
            (JR/invoke (JR/scall 'GD0Game0CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD0Game1CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD0Game2CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD0Game3CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD0Game4CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD0Game5CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD0Game6CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD0Game7CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD0Game8CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        (JR/invoke this :jm_build_0)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationBuilder)] (jinit_0 o) o))

    
(defn jm_build_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_tempGameLayerUtil (volatile! nil) l_nodeList19171 (volatile! nil) l_nodeList20149 (volatile! nil) l_nodeList20263 (volatile! nil) l_nodeList20359 (volatile! nil) l_nodeList20608 (volatile! nil) l_nodeList20882 (volatile! nil) l_e (volatile! nil)]
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :PROCESS))
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_tempGameLayerUtil (JR/scall 'TempGameLayerUtil :jm_getInstance_0))
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17114)) :jm_process_0)
            (vreset! l_nodeList19171 (BasicArrayListD/jnew_0))
            (vreset! l_nodeList20149 (BasicArrayListD/jnew_0))
            (vreset! l_nodeList20263 (BasicArrayListD/jnew_0))
            (vreset! l_nodeList20359 (BasicArrayListD/jnew_0))
            (vreset! l_nodeList20608 (BasicArrayListD/jnew_0))
            (vreset! l_nodeList20882 (BasicArrayListD/jnew_0))
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19911)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19973)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20035)) :jm_process_0)
            (if (nil? (JR/aget* (JR/fget (JR/fget this :globals) :anyKeyProcessorArray) 0))
                (do
                (JR/aset* (JR/fget (JR/fget this :globals) :anyKeyProcessorArray) 0 (JR/scall 'GameInputProcessor :jm_getInstance_0))))
            (JR/scall 'GameInputProcessorUtil :jm_init_1 (JR/fget (JR/fget this :globals) :inputProcessorArray))
            (JR/scall 'GameInputProcessorUtil :jm_init_1 (JR/fget (JR/fget this :globals) :unmappedInputProcessorArray))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "DepartScene - completed newCanvas is now false" this (JR/fget (JR/fget this :commonStrings) :PROCESS))
            (JR/fset (JR/fget this :gameGlobalsFactory) :newCanvas false)
            (JR/fset (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint) :initialized true))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :PROCESS))))



(ns GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener)

(JR/register 'GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener 'GDMotionGestureEventListener '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :globals nil)
            (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
            (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  (GDMotionGestureEventListener/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener)] (jinit_0 o) o))

            
(defn jm_onMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent l_logUtil (volatile! nil) l_commonStrings (volatile! nil) l_e (volatile! nil)](JR/method
                (try (do
                    (if (not (JR/fget this :initialized))
                        (do
                        (JR/jreturn)))
                    (JR/fset (JR/fget this :gameGlobalsFactory) :point (JR/invoke l_motionGestureEvent :jm_getCurrentPoint_0))
                    (JR/invoke (JR/aget* (JR/fget (JR/fget this :globals) :motionEventListOfList) (JR/fget (JR/fget this :globals) :inUseMotionEventListIndex)) :jm_add_1 l_motionGestureEvent))
                    (catch Throwable jt (let [je (JR/caught jt)] (cond
                        (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                    (vreset! l_logUtil (JR/scall 'LogUtil :jm_getInstance_0))
                    (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
                    (JR/invoke @l_logUtil :jm_put_4 (JR/fget @l_commonStrings :EXCEPTION) this (JR/fget @l_commonStrings :PROCESS) @l_e)) :else (throw jt))))))))
(JR/signature 'GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener :jm_onMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onMotionGestureEvent_1)

            
(defn jm_onScrolledMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :globals) :scrollingMotionEventListOfList) (JR/fget (JR/fget this :globals) :inUseScrollingMotionEventListIndex)) :jm_add_1 l_motionGestureEvent)))
(JR/signature 'GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener :jm_onScrolledMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onScrolledMotionGestureEvent_1)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutBuilder name=Title
(ns GD1SpecialAnimationBuilder)

(JR/register 'GD1SpecialAnimationBuilder 'SpecialAnimation '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :objectStrings nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdGlobalsObjectsFactory nil)
  (JR/fdefault this :gdObjectsFactory nil)
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :objectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdGlobalsObjectsFactory (JR/scall 'GDGlobalsGDObjectsFactory :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
  this)

    
(defn jm_createSpecialAnimationImageResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD1SpecialAnimationImageResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL)) (JR/s "GD1SpecialAnimationImageResources")) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createSpecialAnimationTouchImageResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD1SpecialAnimationTouchImageResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL)) (JR/s "GD1SpecialAnimationTouchImageResources")) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createSpecialAnimationGDResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD1SpecialAnimationGDResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createGlobalSpecialAnimationImageResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GDGlobalSpecialAnimationImageResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL)) (JR/s "GDGlobalSpecialAnimationImageResources")) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createGlobalsSpecialAnimationGDResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GDGlobalsGDResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_externalEventNodes (volatile! nil) l_externalLayoutNodes (volatile! nil) l_externalActionNodes (volatile! nil) l_externalConditionNodes (volatile! nil) l_externalOtherEventNodes (volatile! nil) l_externalObjectEventNodes (volatile! nil) l_actionNodes (volatile! nil) l_conditionNodes (volatile! nil) l_otherEventNodes (volatile! nil) l_objectEventNodes (volatile! nil) l_nodeArray (volatile! nil) l_size (volatile! nil) l_globalImageResources (volatile! nil) l_imageResources (volatile! nil) l_touchImageResources (volatile! nil) l_globalResources (volatile! nil) l_resources (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append_1 (JR/fget (JR/fget this :commonStrings) :START)) :jm_append_1 ":GD1SpecialAnimationBuilder scale: ") :jm_appendfloat_1 @l_scale)) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        nil
        (JR/fset (JR/fget this :globals) :eventListenerInterfaceLastPoint (GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener/jnew_0))
        (JR/fset (JR/fget this :globals) :lastPointGDNode (let [ l_touchMotionGestureFactory (volatile! nil) l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) jthis (JR/anon 'GDNode this {
            :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                true))} [(unchecked-int (unchecked-negate (JR/c2i 21310)))])] (vreset! l_touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0)) (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) jthis))
        (JR/fset (JR/fget this :globals) :mouseButtonGDNode_22392 (let [ l_gdUtil (volatile! nil) l_gameGlobals (volatile! nil) jthis (JR/anon 'GDNode this {
            :jm_processMotion_2 (fn [jthis p_motionGestureEvent p_lastMotionGestureInput] (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
                (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_22392)) :jm_processMotion_2 l_motionGestureEvent l_lastMotionGestureInput)))
            :jm_processReleased_0 (fn [jthis] (let []
                (JR/invoke (JR/aget* (JR/fget (JR/fget jthis :gameGlobals) :nodeArray) (JR/fget (JR/fget jthis :gameGlobals) :NODE_22392)) :jm_processReleased_0)))} [(unchecked-int (unchecked-negate (JR/c2i 22392)))])] (vreset! l_gdUtil (JR/scall 'GDUtil :jm_getInstance_0)) (vreset! l_gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0)) jthis))
        (vreset! l_externalEventNodes nil)
        (vreset! l_externalLayoutNodes nil)
        (vreset! l_externalActionNodes nil)
        (vreset! l_externalConditionNodes nil)
        (vreset! l_externalOtherEventNodes nil)
        (vreset! l_externalObjectEventNodes nil)
        (vreset! l_actionNodes nil)
        (vreset! l_conditionNodes nil)
        (vreset! l_otherEventNodes nil)
        (vreset! l_objectEventNodes nil)
        (vreset! l_nodeArray (JR/fget (JR/fget this :gameGlobals) :nodeArray))
        (vreset! l_size (JR/alen @l_nodeArray))
        (vreset! l_globalImageResources (JR/invoke this :jm_createGlobalSpecialAnimationImageResources_0))
        (vreset! l_imageResources (GD1SpecialAnimationBuilder/jm_createSpecialAnimationImageResources_0 this))
        (vreset! l_touchImageResources (GD1SpecialAnimationBuilder/jm_createSpecialAnimationTouchImageResources_0 this))
        (vreset! l_globalResources (JR/invoke this :jm_createGlobalsSpecialAnimationGDResources_0))
        (vreset! l_resources (GD1SpecialAnimationBuilder/jm_createSpecialAnimationGDResources_0 this))
        (vreset! l_externalEventNodes (JR/scall 'GD1SpecialAnimationExternalEventGDNodes :jm_getInstance_0))
        (vreset! l_externalLayoutNodes (JR/scall 'GD1SpecialAnimationExternalLayoutGDNodes :jm_getInstance_0))</xsl:text>
<xsl:text>
        (vreset! l_externalActionNodes (JR/scall 'GD1SpecialAnimationExternalActionGDNodes :jm_getInstance_0))
        (vreset! l_externalConditionNodes (JR/scall 'GD1SpecialAnimationExternalConditionGDNodes :jm_getInstance_0))
        (vreset! l_externalOtherEventNodes (JR/scall 'GD1SpecialAnimationExternalOtherEventGDNodes :jm_getInstance_0))
        (vreset! l_externalObjectEventNodes (JR/scall 'GD1SpecialAnimationExternalObjectEventGDNodes :jm_getInstance_0))
        (vreset! l_actionNodes (JR/scall 'GD1SpecialAnimationActionGDNodes :jm_getInstance_0))
        (vreset! l_conditionNodes (JR/scall 'GD1SpecialAnimationConditionGDNodes :jm_getInstance_0))
        (vreset! l_otherEventNodes (JR/scall 'GD1SpecialAnimationOtherEventGDNodes :jm_getInstance_0))
        (vreset! l_objectEventNodes (JR/scall 'GD1SpecialAnimationObjectEventGDNodes :jm_getInstance_0))
        (try (do
            (JR/invoke (JR/scall 'GD1Game0CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD1Game1CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD1Game2CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD1Game3CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/scall 'GD1Game4CreateInstance :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        (JR/invoke this :jm_build_0)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationBuilder)] (jinit_0 o) o))

    
(defn jm_build_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_tempGameLayerUtil (volatile! nil) l_e (volatile! nil)]
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :PROCESS))
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (vreset! l_tempGameLayerUtil (JR/scall 'TempGameLayerUtil :jm_getInstance_0))
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22250)) :jm_process_0)
            (JR/invoke (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22429)) :jm_process_0)
            (if (nil? (JR/aget* (JR/fget (JR/fget this :globals) :anyKeyProcessorArray) 0))
                (do
                (JR/aset* (JR/fget (JR/fget this :globals) :anyKeyProcessorArray) 0 (JR/scall 'GameInputProcessor :jm_getInstance_0))))
            (JR/scall 'GameInputProcessorUtil :jm_init_1 (JR/fget (JR/fget this :globals) :inputProcessorArray))
            (JR/scall 'GameInputProcessorUtil :jm_init_1 (JR/fget (JR/fget this :globals) :unmappedInputProcessorArray))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "DepartScene - completed newCanvas is now false" this (JR/fget (JR/fget this :commonStrings) :PROCESS))
            (JR/fset (JR/fget this :gameGlobalsFactory) :newCanvas false)
            (JR/fset (JR/fget (JR/fget this :globals) :eventListenerInterfaceLastPoint) :initialized true))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :PROCESS) @l_e)) :else (throw jt)))))
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :PROCESS))))



(ns GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener)

(JR/register 'GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener 'GDMotionGestureEventListener '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :globals nil)
            (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
            (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  (GDMotionGestureEventListener/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener)] (jinit_0 o) o))

            
(defn jm_onMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent l_logUtil (volatile! nil) l_commonStrings (volatile! nil) l_e (volatile! nil)](JR/method
                (try (do
                    (if (not (JR/fget this :initialized))
                        (do
                        (JR/jreturn)))
                    (JR/fset (JR/fget this :gameGlobalsFactory) :point (JR/invoke l_motionGestureEvent :jm_getCurrentPoint_0))
                    (JR/invoke (JR/aget* (JR/fget (JR/fget this :globals) :motionEventListOfList) (JR/fget (JR/fget this :globals) :inUseMotionEventListIndex)) :jm_add_1 l_motionGestureEvent))
                    (catch Throwable jt (let [je (JR/caught jt)] (cond
                        (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
                    (vreset! l_logUtil (JR/scall 'LogUtil :jm_getInstance_0))
                    (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
                    (JR/invoke @l_logUtil :jm_put_4 (JR/fget @l_commonStrings :EXCEPTION) this (JR/fget @l_commonStrings :PROCESS) @l_e)) :else (throw jt))))))))
(JR/signature 'GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener :jm_onMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onMotionGestureEvent_1)

            
(defn jm_onScrolledMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
                (JR/invoke (JR/aget* (JR/fget (JR/fget this :globals) :scrollingMotionEventListOfList) (JR/fget (JR/fget this :globals) :inUseScrollingMotionEventListIndex)) :jm_add_1 l_motionGestureEvent)))
(JR/signature 'GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener :jm_onScrolledMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onScrolledMotionGestureEvent_1)



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
