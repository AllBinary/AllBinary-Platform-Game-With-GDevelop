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

;;LayoutOtherEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationOtherEventGDNodes)

(JR/register 'GD0SpecialAnimationOtherEventGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :objectStrings nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :resources nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :objectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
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
        (if (JR/eq (GD0SpecialAnimationOtherEventGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0SpecialAnimationOtherEventGDNodes/jstatic_set_instance (GD0SpecialAnimationOtherEventGDNodes/jnew_0))))
        (GD0SpecialAnimationOtherEventGDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17091)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17091"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17091) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_17091))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17114)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17114"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17114) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_17114))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17416)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17416"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17416) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_17416))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17461)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17461"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17461) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_17461))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17506)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17506"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17506) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_17506))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17551)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17551"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17551) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_17551))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17626)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17626"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17626) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_17626))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17688)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17688"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17688) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_17688))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17722)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17722"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17722) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_17722))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17773)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17773"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17773) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_17773))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17831)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17831"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17831) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_17831))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17859)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17859"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17859) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_17859))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17910)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17910"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17910) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_17910))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17956)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17956"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17956) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_17956))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17979)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17979"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17979) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_17979))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18127)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18127"))))</xsl:text>
<xsl:text>
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18127) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_18127))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18188)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18188"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18188) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_18188))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18241)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18241"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18241) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_18241))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18301)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18301"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18301) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_18301))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18375)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18375"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18375) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_18375))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18397)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18397"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18397) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_18397))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18456)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18456"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18456) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_18456))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18551)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18551"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18551) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_18551))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18610)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18610"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18610) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_18610))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18701)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18701"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18701) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_18701))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18711)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18711"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18711) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_18711))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18770)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18770"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18770) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_18770))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18890)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18890"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18890) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_18890))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18965)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18965"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18965) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_18965))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18970)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18970"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18970) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_18970))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19029)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19029"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19029) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19029))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19072)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19072"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19072) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_19072))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19166)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19166"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19166) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19166))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19236)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19236"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19236) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19236))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19296)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19296"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19296) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19296))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19356)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19356"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19356) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19356))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19416)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19416"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19416) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19416))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19476)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19476"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19476) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19476))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19536)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19536"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19536) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19536))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19559)))</xsl:text>
<xsl:text>
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19559"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19559) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19559))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19652)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19652"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19652) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_19652))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19676)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19676"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19676) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19676))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19719)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19719"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19719) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19719))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19743)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19743"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19743) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_19743))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19786)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19786"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19786) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19786))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19810)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19810"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19810) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_19810))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19883)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19883"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19883) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_19883))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19906)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19906"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19906) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19906))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19925)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19925"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19925) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19925))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19968)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19968"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19968) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19968))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19987)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19987"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19987) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_19987))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20030)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20030"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20030) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20030))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20049)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20049"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20049) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_20049))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20121)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20121"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20121) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20121))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20144)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20144"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20144) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20144))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20258)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20258"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20258) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_20258))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20354)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20354"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20354) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20354))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20432)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20432"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20432) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20432))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20455)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20455"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20455) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_20455))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20497)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20497"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20497) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_20497))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20520)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20520"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20520) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20520))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20543)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20543"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20543) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20543))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20603)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20603"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20603) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20603))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20699)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20699"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20699) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_20699))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20722)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20722"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20722) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20722))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20744)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20744"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20744) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20744))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20805)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20805"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20805) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_20805))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20828)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20828"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20828) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_20828))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20877)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20877"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20877) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_20877))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20991)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20991"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20991) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_20991))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21014)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21014"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21014) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_21014))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21072)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21072"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21072) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_21072))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21095)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21095"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21095) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_21095))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21119)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21119"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21119) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_21119))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21172)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21172"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21172) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_21172))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21241)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21241"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21241) (JR/fget (JR/scall 'GD0BuiltIn0GDNodes :jm_getInstance_0) :NODE_21241))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21267)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21267"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21267) (JR/fget (JR/scall 'GD0BuiltIn1GDNodes :jm_getInstance_0) :NODE_21267))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationOtherEventGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutOtherEvent name=Title
(ns GD1SpecialAnimationOtherEventGDNodes)

(JR/register 'GD1SpecialAnimationOtherEventGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :gameTickDisplayInfoSingleton nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :objectStrings nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
  (JR/fdefault this :imageResources nil)
  (JR/fdefault this :resources nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :objectStrings (JR/scall 'GDObjectStrings :jm_getInstance_0))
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
        (if (JR/eq (GD1SpecialAnimationOtherEventGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1SpecialAnimationOtherEventGDNodes/jstatic_set_instance (GD1SpecialAnimationOtherEventGDNodes/jnew_0))))
        (GD1SpecialAnimationOtherEventGDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22250)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22250"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22250) (JR/fget (JR/scall 'GD1BuiltIn0GDNodes :jm_getInstance_0) :NODE_22250))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22387)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22387"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22387) (JR/fget (JR/scall 'GD1BuiltIn1GDNodes :jm_getInstance_0) :NODE_22387))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22424)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22424"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22424) (JR/fget (JR/scall 'GD1BuiltIn0GDNodes :jm_getInstance_0) :NODE_22424))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationOtherEventGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
