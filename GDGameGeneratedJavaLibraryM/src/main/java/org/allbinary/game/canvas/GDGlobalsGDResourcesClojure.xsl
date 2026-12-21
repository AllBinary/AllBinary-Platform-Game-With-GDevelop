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
<xsl:text>;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(ns GDGlobalsGDResources)

(JR/register 'GDGlobalsGDResources 'SpecialAnimation '[])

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
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :gdExtensionGDNodes nil)
  (JR/fdefault this :specialAnimationResources nil)
  (JR/fdefault this :animationInterfaceFactoryInterfaceFactory nil)
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :gdExtensionGDNodes (JR/scall 'GDExtensionGDNodes :jm_getInstance_0))
    (JR/fset this :specialAnimationResources (JR/scall 'GDGlobalSpecialAnimationResources :jm_getInstance_0))
    (JR/fset this :animationInterfaceFactoryInterfaceFactory (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0))
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (if (JR/eq (GDGlobalsGDResources/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GDGlobalsGDResources/jstatic_set_instance (GDGlobalsGDResources/jnew_0))))
        (GDGlobalsGDResources/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDGlobalsGDResources/jstatic_instance)))

    
(defn jinit_0 [this]
  (let [ l_features (volatile! nil) l_openGLFeatureFactory (volatile! nil) l_isThreed (volatile! nil) l_scale (volatile! nil) l_colorAsInt (volatile! nil) l_basicColor (volatile! nil) l_size (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (vreset! l_openGLFeatureFactory (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0))
        (vreset! l_isThreed false)
        (if (or (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_2D_AND_3D)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_3D)))
            (do
            (vreset! l_isThreed true)))
        (JR/invoke (JR/fget this :animationInterfaceFactoryInterfaceFactory) :jm_init_1 (unchecked-int (unchecked-negate (JR/c2i 1))))
        (vreset! l_scale (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
        (vreset! l_colorAsInt 0)
        (vreset! l_basicColor nil)
        (vreset! l_size 0)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGlobalsGDResources)] (jinit_0 o) o))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
