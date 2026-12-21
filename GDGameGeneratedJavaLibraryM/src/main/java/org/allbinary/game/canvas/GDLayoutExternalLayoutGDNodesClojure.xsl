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
<xsl:when test="$index = 0"><xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutExternalEvent name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationExternalLayoutGDNodes)

(JR/register 'GD0SpecialAnimationExternalLayoutGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :globals nil)
  (JR/fdefault this :layoutNameList nil)
  (JR/fdefault this :layoutGDNodeList nil)
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :layoutNameList (BasicArrayListD/jnew_0))
    (JR/fset this :layoutGDNodeList (BasicArrayListD/jnew_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD0SpecialAnimationExternalLayoutGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0SpecialAnimationExternalLayoutGDNodes/jstatic_set_instance (GD0SpecialAnimationExternalLayoutGDNodes/jnew_0))))
        (GD0SpecialAnimationExternalLayoutGDNodes/jstatic_instance)))

    
(defn jm_createSpecialAnimationImageResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD0SpecialAnimationImageResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL)) (JR/s "GD0SpecialAnimationImageResources")) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createSpecialAnimationGDResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD0SpecialAnimationGDResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jinit_0 [this]
  (let [ l_imageResources (volatile! nil) l_resources (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_imageResources (GD0SpecialAnimationExternalLayoutGDNodes/jm_createSpecialAnimationImageResources_0 this))
            (vreset! l_resources (GD0SpecialAnimationExternalLayoutGDNodes/jm_createSpecialAnimationGDResources_0 this))
            (JR/invoke (JR/scall 'GD0Game0ExternalLinkLayoutGDNode :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/fget this :layoutNameList) :jm_add_1 "LandscapeBases")
            (JR/invoke (JR/fget this :layoutGDNodeList) :jm_add_1 (JR/fget (JR/fget this :globals) :LandscapeBasesGDNode))
            (JR/invoke (JR/scall 'GD0Game1ExternalLinkLayoutGDNode :jm_getInstance_0) :jm_init_2 @l_imageResources @l_resources)
            (JR/invoke (JR/fget this :layoutNameList) :jm_add_1 "PortraitBases")
            (JR/invoke (JR/fget this :layoutGDNodeList) :jm_add_1 (JR/fget (JR/fget this :globals) :PortraitBasesGDNode))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationExternalLayoutGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;LayoutExternalEvent name=Title
(ns GD1SpecialAnimationExternalLayoutGDNodes)

(JR/register 'GD1SpecialAnimationExternalLayoutGDNodes 'SpecialAnimation '[])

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
  (JR/fdefault this :globals nil)
  (JR/fdefault this :layoutNameList nil)
  (JR/fdefault this :layoutGDNodeList nil)
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :layoutNameList (BasicArrayListD/jnew_0))
    (JR/fset this :layoutGDNodeList (BasicArrayListD/jnew_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD1SpecialAnimationExternalLayoutGDNodes/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1SpecialAnimationExternalLayoutGDNodes/jstatic_set_instance (GD1SpecialAnimationExternalLayoutGDNodes/jnew_0))))
        (GD1SpecialAnimationExternalLayoutGDNodes/jstatic_instance)))

    
(defn jm_createSpecialAnimationImageResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD1SpecialAnimationImageResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (str (JR/s (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL)) (JR/s "GD1SpecialAnimationImageResources")) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jm_createSpecialAnimationGDResources_0 [this]
  (let [ l_e (volatile! nil)](JR/method
        (try (do
            (JR/jreturn (JR/scall 'GD1SpecialAnimationGDResources :jm_getInstanceOrCreate_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        nil)))

    
(defn jinit_0 [this]
  (let [ l_imageResources (volatile! nil) l_resources (volatile! nil) l_e (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_imageResources (GD1SpecialAnimationExternalLayoutGDNodes/jm_createSpecialAnimationImageResources_0 this))
            (vreset! l_resources (GD1SpecialAnimationExternalLayoutGDNodes/jm_createSpecialAnimationGDResources_0 this))
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt))))))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationExternalLayoutGDNodes)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
