<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/><xsl:template match="/"><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:text>;;objectsGroupsAsString=,,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.action

;;LayoutExternalAction name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0ExternalAction0GDNodes)

(JR/register 'GD0ExternalAction0GDNodes nil '[])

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
  (JR/fdefault this :EMPTY_STRING nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :resources nil)
  (JR/fdefault this :abeClientInformation nil)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :halfScale 0.0)
  (JR/fdefault this :scaleTouchButtons 0.0)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :EMPTY_STRING (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD0GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD0SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :resources (JR/scall 'GD0SpecialAnimationGDResources :jm_getInstance_0))
    (JR/fset this :abeClientInformation (JR/sget 'GDGameSoftwareInfo "TEMP_HACK_CLIENT_INFORMATION"))
    (JR/fset this :scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
    (JR/fset this :halfScale (/ (double (JR/fget this :scale)) 2.0))
    (JR/fset this :scaleTouchButtons 1.0)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GD0ExternalAction0GDNodes)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD0ExternalAction0GDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0ExternalAction0GDNodes/jstatic_set_instance (GD0ExternalAction0GDNodes/jnew_0))))
        (GD0ExternalAction0GDNodes/jstatic_instance)))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:text>;;objectsGroupsAsString=,,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.action

;;LayoutExternalAction name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0ExternalAction1GDNodes)

(JR/register 'GD0ExternalAction1GDNodes nil '[])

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
  (JR/fdefault this :EMPTY_STRING nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :resources nil)
  (JR/fdefault this :abeClientInformation nil)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :halfScale 0.0)
  (JR/fdefault this :scaleTouchButtons 0.0)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :EMPTY_STRING (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD0GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD0SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :resources (JR/scall 'GD0SpecialAnimationGDResources :jm_getInstance_0))
    (JR/fset this :abeClientInformation (JR/sget 'GDGameSoftwareInfo "TEMP_HACK_CLIENT_INFORMATION"))
    (JR/fset this :scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
    (JR/fset this :halfScale (/ (double (JR/fget this :scale)) 2.0))
    (JR/fset this :scaleTouchButtons 1.0)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GD0ExternalAction1GDNodes)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD0ExternalAction1GDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0ExternalAction1GDNodes/jstatic_set_instance (GD0ExternalAction1GDNodes/jnew_0))))
        (GD0ExternalAction1GDNodes/jstatic_instance)))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:text>;;objectsGroupsAsString=,,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.action

;;LayoutExternalAction name=Title
(ns GD1ExternalAction0GDNodes)

(JR/register 'GD1ExternalAction0GDNodes nil '[])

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
  (JR/fdefault this :EMPTY_STRING nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :resources nil)
  (JR/fdefault this :abeClientInformation nil)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :halfScale 0.0)
  (JR/fdefault this :scaleTouchButtons 0.0)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :EMPTY_STRING (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD1SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :resources (JR/scall 'GD1SpecialAnimationGDResources :jm_getInstance_0))
    (JR/fset this :abeClientInformation (JR/sget 'GDGameSoftwareInfo "TEMP_HACK_CLIENT_INFORMATION"))
    (JR/fset this :scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
    (JR/fset this :halfScale (/ (double (JR/fget this :scale)) 2.0))
    (JR/fset this :scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GD1ExternalAction0GDNodes)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD1ExternalAction0GDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1ExternalAction0GDNodes/jstatic_set_instance (GD1ExternalAction0GDNodes/jnew_0))))
        (GD1ExternalAction0GDNodes/jstatic_instance)))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:text>;;objectsGroupsAsString=,,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.action

;;LayoutExternalAction name=Title
(ns GD1ExternalAction1GDNodes)

(JR/register 'GD1ExternalAction1GDNodes nil '[])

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
  (JR/fdefault this :EMPTY_STRING nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :gameTickTimeDelayHelper nil)
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :gameGlobalsFactory nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :resources nil)
  (JR/fdefault this :abeClientInformation nil)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :halfScale 0.0)
  (JR/fdefault this :scaleTouchButtons 0.0)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :EMPTY_STRING (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :gameTickTimeDelayHelper (JR/scall 'GameTickTimeDelayHelperFactory :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :gameGlobalsFactory (JR/scall 'GameGlobalsFactory :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
    (JR/fset this :imageResources (JR/scall 'GD1SpecialAnimationImageResources :jm_getInstance_0))
    (JR/fset this :resources (JR/scall 'GD1SpecialAnimationGDResources :jm_getInstance_0))
    (JR/fset this :abeClientInformation (JR/sget 'GDGameSoftwareInfo "TEMP_HACK_CLIENT_INFORMATION"))
    (JR/fset this :scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
    (JR/fset this :halfScale (/ (double (JR/fget this :scale)) 2.0))
    (JR/fset this :scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GD1ExternalAction1GDNodes)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD1ExternalAction1GDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1ExternalAction1GDNodes/jstatic_set_instance (GD1ExternalAction1GDNodes/jnew_0))))
        (GD1ExternalAction1GDNodes/jstatic_instance)))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
