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

;;LayoutAction name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationActionGDNodes)

(JR/register 'GD0SpecialAnimationActionGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :abeClientInformation nil)
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :abeClientInformation (JR/sget 'GDGameSoftwareInfo "TEMP_HACK_CLIENT_INFORMATION"))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD0SpecialAnimationActionGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0SpecialAnimationActionGDNodes/jstatic_set_instance (GD0SpecialAnimationActionGDNodes/jnew_0))))
        (GD0SpecialAnimationActionGDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_globalImageResources (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_globalImageResources (JR/scall 'GDGlobalSpecialAnimationImageResources :jm_getInstanceOrCreate_0))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17130)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17130"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17130) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17130))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17144)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17144"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17144) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17144))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17158)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17158"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17158) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17158))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17176)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17176"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17176) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17176))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17194)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17194"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17194) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17194))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17212)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17212"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17212) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17212))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17230)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17230"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17230) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17230))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17248)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17248"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17248) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17248))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17266)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17266"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17266) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17266))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17284)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17284"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17284) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17284))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17302)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17302"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17302) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17302))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17320)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17320"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17320) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17320))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17338)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17338"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17338) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17338))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17421)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17421"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17421) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17421))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17439)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17439"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17439) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17439))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17466)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17466"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17466) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17466))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17484)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17484"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17484) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17484))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17511)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17511"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17511) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17511))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17529)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17529"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17529) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17529))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17556)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17556"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17556) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17556))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17574)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17574"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17574) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17574))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17634)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17634"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17634) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17634))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17699)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17699"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17699) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17699))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17727)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17727"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17727) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17727))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17748)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17748"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17748) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17748))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17778)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17778"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17778) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17778))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17836)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17836"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17836) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17836))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17864)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17864"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17864) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17864))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17885)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17885"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17885) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17885))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17915)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17915"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17915) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_17915))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17933)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "17933"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_17933) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_17933))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18005"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18005) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18005))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18027)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18027"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18027) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18027))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18045"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18045) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18045))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18067)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18067"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18067) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18067))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18085"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18085) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18085))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18107)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18107"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18107) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18107))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18132)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18132"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18132) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18132))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18150)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18150"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18150) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18150))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18168)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18168"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18168) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18168))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18264)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18264"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18264) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18264))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18282)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18282"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18282) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18282))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18324)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18324"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18324) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18324))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18338)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18338"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18338) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18338))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18350)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18350"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18350) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18350))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18362)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18362"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18362) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18362))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18402)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18402"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18402) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18402))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18420)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18420"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18420) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18420))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18438)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18438"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18438) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18438))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18506)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18506"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18506) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18506))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18528)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18528"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18528) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18528))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18556)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18556"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18556) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18556))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18574)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18574"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18574) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18574))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18592)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18592"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18592) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18592))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18660)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18660"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18660) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18660))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18682)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18682"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18682) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18682))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18716)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18716"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18716) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18716))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18734)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18734"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18734) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18734))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18752)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18752"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18752) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18752))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18820)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18820"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18820) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18820))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18842)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18842"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18842) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18842))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18860)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18860"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18860) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18860))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18895)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18895"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18895) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18895))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18909)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18909"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18909) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_18909))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18993)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "18993"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_18993) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_18993))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19011)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19011"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19011) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_19011))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19052)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19052"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19052) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_19052))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19095)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19095"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19095) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19095))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19113)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19113"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19113) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_19113))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19190)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19190"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19190) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_19190))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19259)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19259"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19259) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19259))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19277)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19277"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19277) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19277))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19319)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19319"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19319) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19319))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19337)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19337"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19337) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19337))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19379)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19379"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19379) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19379))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19397)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19397"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19397) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19397))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19439)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19439"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19439) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19439))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19457)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19457"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19457) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19457))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19499)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19499"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19499) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19499))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19517)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19517"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19517) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19517))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19578)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19578"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19578) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19578))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19592)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19592"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19592) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_19592))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19606)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19606"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19606) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19606))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19620)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19620"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19620) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_19620))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19634)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19634"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19634) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_19634))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19699)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19699"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19699) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19699))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19766)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19766"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19766) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19766))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19833"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19833) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_19833))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19855)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19855"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19855) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19855))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19948)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "19948"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_19948) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_19948))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20010)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20010"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20010) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20010))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20072"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20072) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20072))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20094)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20094"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20094) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20094))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20168)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20168"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20168) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20168))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20182)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20182"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20182) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20182))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20196)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20196"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20196) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20196))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20214)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20214"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20214) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20214))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20232)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20232"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20232) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20232))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20282)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20282"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20282) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20282))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20296)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20296"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20296) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20296))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20310)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20310"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20310) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20310))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20328)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20328"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20328) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20328))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20378)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20378"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20378) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20378))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20392)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20392"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20392) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20392))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20406)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20406"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20406) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20406))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20437)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20437"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20437) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20437))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20478)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20478"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20478) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20478))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20525)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20525"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20525) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20525))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20566)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20566"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20566) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20566))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20580)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20580"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20580) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20580))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20627)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20627"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20627) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20627))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20641)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20641"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20641) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20641))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20655)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20655"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20655) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20655))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20673)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20673"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20673) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20673))</xsl:text>
<xsl:text>
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20767"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20767) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20767))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20789)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20789"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20789) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20789))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20810)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20810"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20810) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20810))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20847)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20847"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20847) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20847))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20901)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20901"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20901) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_20901))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20915)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20915"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20915) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20915))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20929)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20929"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20929) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20929))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20947)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20947"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20947) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20947))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20965)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "20965"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_20965) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_20965))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21037)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21037"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21037) (JR/fget (JR/scall 'GD0Action1GDNodes :jm_getInstance_0) :NODE_21037))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21053)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21053"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21053) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_21053))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21100)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21100"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21100) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_21100))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21224)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21224"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21224) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_21224))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21272)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21272"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21272) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_21272))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21290)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "21290"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_21290) (JR/fget (JR/scall 'GD0Action0GDNodes :jm_getInstance_0) :NODE_21290))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationActionGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutAction name=Title
(ns GD1SpecialAnimationActionGDNodes)

(JR/register 'GD1SpecialAnimationActionGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :abeClientInformation nil)
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :abeClientInformation (JR/sget 'GDGameSoftwareInfo "TEMP_HACK_CLIENT_INFORMATION"))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD1SpecialAnimationActionGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1SpecialAnimationActionGDNodes/jstatic_set_instance (GD1SpecialAnimationActionGDNodes/jnew_0))))
        (GD1SpecialAnimationActionGDNodes/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_globalImageResources (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (vreset! l_globalImageResources (JR/scall 'GDGlobalSpecialAnimationImageResources :jm_getInstanceOrCreate_0))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22266)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22266"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22266) (JR/fget (JR/scall 'GD1Action1GDNodes :jm_getInstance_0) :NODE_22266))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22284)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22284"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22284) (JR/fget (JR/scall 'GD1Action0GDNodes :jm_getInstance_0) :NODE_22284))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22302)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22302"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22302) (JR/fget (JR/scall 'GD1Action0GDNodes :jm_getInstance_0) :NODE_22302))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22320)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22320"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22320) (JR/fget (JR/scall 'GD1Action0GDNodes :jm_getInstance_0) :NODE_22320))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22338)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22338"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22338) (JR/fget (JR/scall 'GD1Action1GDNodes :jm_getInstance_0) :NODE_22338))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22406)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22406"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22406) (JR/fget (JR/scall 'GD1Action1GDNodes :jm_getInstance_0) :NODE_22406))
            (if (some? (JR/aget* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22440)))
                (do
                (JR/jthrow (JR/jvm-new java.lang.RuntimeException "22440"))))
            (JR/aset* (JR/fget (JR/fget this :gameGlobals) :nodeArray) (JR/fget (JR/fget this :gameGlobals) :NODE_22440) (JR/fget (JR/scall 'GD1Action0GDNodes :jm_getInstance_0) :NODE_22440))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationActionGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
