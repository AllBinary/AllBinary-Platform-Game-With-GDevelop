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

;;LayoutExternalCondition name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationExternalConditionGDNodes)

(JR/register 'GD0SpecialAnimationExternalConditionGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :rectangleCollisionUtil nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :touchScreenFactory nil)
  (JR/fdefault this :touchMotionGestureFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :groupLayerManagerListener nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdNodes nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :touchScreenFactory (JR/scall 'TouchScreenFactory :jm_getInstance_0))
    (JR/fset this :touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :groupLayerManagerListener (JR/scall 'GroupLayerManagerListener :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdNodes (JR/invoke (JR/scall 'GDNodeUtil :jm_getInstance_0) :jm_getOrCreateInstance_1 0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD0GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD0SpecialAnimationImageResources :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD0SpecialAnimationExternalConditionGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0SpecialAnimationExternalConditionGDNodes/jstatic_set_instance (GD0SpecialAnimationExternalConditionGDNodes/jnew_0))))
        (GD0SpecialAnimationExternalConditionGDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationExternalConditionGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutExternalCondition name=Title
(ns GD1SpecialAnimationExternalConditionGDNodes)

(JR/register 'GD1SpecialAnimationExternalConditionGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :rectangleCollisionUtil nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :touchScreenFactory nil)
  (JR/fdefault this :touchMotionGestureFactory nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :groupLayerManagerListener nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdNodes nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :touchScreenFactory (JR/scall 'TouchScreenFactory :jm_getInstance_0))
    (JR/fset this :touchMotionGestureFactory (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :groupLayerManagerListener (JR/scall 'GroupLayerManagerListener :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdNodes (JR/invoke (JR/scall 'GDNodeUtil :jm_getInstance_0) :jm_getOrCreateInstance_1 1))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD1SpecialAnimationImageResources :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD1SpecialAnimationExternalConditionGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1SpecialAnimationExternalConditionGDNodes/jstatic_set_instance (GD1SpecialAnimationExternalConditionGDNodes/jnew_0))))
        (GD1SpecialAnimationExternalConditionGDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationExternalConditionGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
