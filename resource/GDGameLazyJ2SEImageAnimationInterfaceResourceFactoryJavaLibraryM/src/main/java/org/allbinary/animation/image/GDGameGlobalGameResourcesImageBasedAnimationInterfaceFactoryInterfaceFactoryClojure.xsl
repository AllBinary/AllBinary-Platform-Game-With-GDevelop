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
<xsl:text>;;instancesAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(ns GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)

(JR/register 'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory 'BaseResourceAnimationInterfaceFactoryInterfaceFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :specialAnimationResources nil)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :NaN 0)
  (JR/fdefault this :angleIncrement 0)
  (JR/fdefault this :sequenceArray nil)
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :specialAnimationResources (JR/scall 'GDGlobalSpecialAnimationResources :jm_getInstance_0))
    (JR/fset this :scale (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
    (JR/fset this :NaN 0)
    (JR/fset this :angleIncrement 1)
    (JR/fset this :sequenceArray (JR/afrom "INT" 1 [(unchecked-int (unchecked-negate (JR/c2i 1)))]))
  this)

    
(defn jinit_0 [this]
  (let []
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory/jinit_4 this "Game Image Animations" (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0) (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0) (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0)) (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)] (jinit_0 o) o))

    
(defn jm_init_1 [this p_level]
  (let [ l_level p_level]
        (JR/invoke this :jm_init_2 (JR/scall 'ImageCacheFactory :jm_getInstance_0) l_level)))
(JR/signature 'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_1 "I" 'jm_init_1)

    
(defn jm_init_2 [this p_imageCache p_level]
  (let [ l_imageCache p_imageCache l_level p_level l_e (volatile! nil)](JR/method
        (if (JR/invoke this :jm_isInitialized_0)
            (do
            (JR/jreturn)))
        (try (do
            nil)
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_init_1 l_level))))
(JR/signature 'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_2 "Lorg/allbinary/image/ImageCache;I" 'jm_init_2)

    
(defn jm_isLoadingLevel_1 [this p_level]
  (let [ l_level p_level]
        (if (JR/eq l_level (JR/invoke (JR/fget (JR/scall 'ResourceLoadingLevelFactory :jm_getInstance_0) :LOAD_GAME) :jm_getLevel_0))
            (do
            true)
            (do
            (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_isLoadingLevel_1 l_level)))))
(JR/signature 'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_isLoadingLevel_1 "I" 'jm_isLoadingLevel_1)

    
(defn jm_isFeature_0 [this]
  (let [ l_features (volatile! nil)]
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (if (and (and (JR/invoke @l_features :jm_isFeature_1 (JR/fget (JR/scall 'GraphicsFeatureFactory :jm_getInstance_0) :IMAGE_GRAPHICS)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget (JR/scall 'GraphicsFeatureFactory :jm_getInstance_0) :IMAGE_TO_ARRAY_GRAPHICS))) (not (JR/invoke @l_features :jm_isDefault_1 (JR/fget (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0) :OPENGL))))
            (do
            true)
            (do
            false))))

    
(defn jm_addRectangles_0 [this]
  (let []
        nil))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
