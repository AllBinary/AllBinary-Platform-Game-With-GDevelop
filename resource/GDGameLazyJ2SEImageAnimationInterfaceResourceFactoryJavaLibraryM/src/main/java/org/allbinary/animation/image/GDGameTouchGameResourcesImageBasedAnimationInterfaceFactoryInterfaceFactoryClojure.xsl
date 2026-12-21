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
<xsl:when test="$index = 0"><xsl:text>;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(ns GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)

(JR/register 'GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory 'BaseResourceAnimationInterfaceFactoryInterfaceFactory '[])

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
  (JR/fdefault this :halfScale 0.0)
  (JR/fdefault this :scaleTouchButtons 0.0)
  (JR/fdefault this :animationScale 0)
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :specialAnimationResources (JR/scall 'GD0SpecialAnimationResources :jm_getInstance_0))
    (JR/fset this :scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
    (JR/fset this :halfScale (/ (double (JR/fget this :scale)) 2.0))
    (JR/fset this :scaleTouchButtons 1.0)
    (JR/fset this :animationScale 1)
  this)

    
(defn jinit_3 [this p_hashtable p_rectangleHashtable p_rectangleArrayHashtable]
  (let [ l_hashtable p_hashtable l_rectangleHashtable p_rectangleHashtable l_rectangleArrayHashtable p_rectangleArrayHashtable]
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory/jinit_4 this "Game Image Animations" l_hashtable l_rectangleHashtable l_rectangleArrayHashtable) (jinitfields this))
  this)

(defn jnew_3 [p_hashtable p_rectangleHashtable p_rectangleArrayHashtable ]
  (let [o (JR/alloc 'GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)] (jinit_3 o p_hashtable p_rectangleHashtable p_rectangleArrayHashtable) o))

    
(defn jm_init_1 [this p_level]
  (let [ l_level p_level]
        (JR/invoke this :jm_init_2 (JR/scall 'ImageCacheFactory :jm_getInstance_0) l_level)))
(JR/signature 'GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_1 "I" 'jm_init_1)

    
(defn jm_init_2 [this p_imageCache p_level]
  (let [ l_imageCache p_imageCache l_level p_level l_NaN (volatile! nil) l_angleIncrement (volatile! nil) l_e (volatile! nil)](JR/method
        (if (JR/invoke this :jm_isInitialized_0)
            (do
            (JR/jreturn)))
        (try (do
            (vreset! l_NaN 0)
            (vreset! l_angleIncrement 1))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_init_1 l_level))))
(JR/signature 'GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_2 "Lorg/allbinary/image/ImageCache;I" 'jm_init_2)

    
(defn jm_isLoadingLevel_1 [this p_level]
  (let [ l_level p_level](JR/method
        (if (== l_level 1)
            (do
            (JR/jreturn true)))
        false)))
(JR/signature 'GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_isLoadingLevel_1 "I" 'jm_isLoadingLevel_1)

    
(defn jm_isFeature_0 [this]
  (let [ l_features (volatile! nil) l_graphicsFeatureFactory (volatile! nil) l_openGLFeatureFactory (volatile! nil)]
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (vreset! l_graphicsFeatureFactory (JR/scall 'GraphicsFeatureFactory :jm_getInstance_0))
        (vreset! l_openGLFeatureFactory (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0))
        (if (and (and (and (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_graphicsFeatureFactory :IMAGE_GRAPHICS)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_graphicsFeatureFactory :IMAGE_TO_ARRAY_GRAPHICS))) (JR/invoke @l_features :jm_isDefault_1 (JR/fget @l_openGLFeatureFactory :OPENGL))) (or (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_2D_AND_3D)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_3D))))
            (do
            true)
            (do
            false))))

    
(defn jm_addRectangles_0 [this]
  (let []
        nil))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(ns GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)

(JR/register 'GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory 'BaseResourceAnimationInterfaceFactoryInterfaceFactory '[])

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
  (JR/fdefault this :halfScale 0.0)
  (JR/fdefault this :scaleTouchButtons 0.0)
  (JR/fdefault this :animationScale 0)
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :specialAnimationResources (JR/scall 'GD1SpecialAnimationResources :jm_getInstance_0))
    (JR/fset this :scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
    (JR/fset this :halfScale (/ (double (JR/fget this :scale)) 2.0))
    (JR/fset this :scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
    (JR/fset this :animationScale 1)
  this)

    
(defn jinit_3 [this p_hashtable p_rectangleHashtable p_rectangleArrayHashtable]
  (let [ l_hashtable p_hashtable l_rectangleHashtable p_rectangleHashtable l_rectangleArrayHashtable p_rectangleArrayHashtable]
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory/jinit_4 this "Game Image Animations" l_hashtable l_rectangleHashtable l_rectangleArrayHashtable) (jinitfields this))
  this)

(defn jnew_3 [p_hashtable p_rectangleHashtable p_rectangleArrayHashtable ]
  (let [o (JR/alloc 'GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)] (jinit_3 o p_hashtable p_rectangleHashtable p_rectangleArrayHashtable) o))

    
(defn jm_init_1 [this p_level]
  (let [ l_level p_level]
        (JR/invoke this :jm_init_2 (JR/scall 'ImageCacheFactory :jm_getInstance_0) l_level)))
(JR/signature 'GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_1 "I" 'jm_init_1)

    
(defn jm_init_2 [this p_imageCache p_level]
  (let [ l_imageCache p_imageCache l_level p_level l_NaN (volatile! nil) l_angleIncrement (volatile! nil) l_e (volatile! nil)](JR/method
        (if (JR/invoke this :jm_isInitialized_0)
            (do
            (JR/jreturn)))
        (try (do
            (vreset! l_NaN 0)
            (vreset! l_angleIncrement 1))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_init_1 l_level))))
(JR/signature 'GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_2 "Lorg/allbinary/image/ImageCache;I" 'jm_init_2)

    
(defn jm_isLoadingLevel_1 [this p_level]
  (let [ l_level p_level](JR/method
        (if (== l_level 1)
            (do
            (JR/jreturn true)))
        false)))
(JR/signature 'GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_isLoadingLevel_1 "I" 'jm_isLoadingLevel_1)

    
(defn jm_isFeature_0 [this]
  (let [ l_features (volatile! nil) l_graphicsFeatureFactory (volatile! nil) l_openGLFeatureFactory (volatile! nil)]
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (vreset! l_graphicsFeatureFactory (JR/scall 'GraphicsFeatureFactory :jm_getInstance_0))
        (vreset! l_openGLFeatureFactory (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0))
        (if (and (and (and (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_graphicsFeatureFactory :IMAGE_GRAPHICS)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_graphicsFeatureFactory :IMAGE_TO_ARRAY_GRAPHICS))) (JR/invoke @l_features :jm_isDefault_1 (JR/fget @l_openGLFeatureFactory :OPENGL))) (or (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_2D_AND_3D)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_3D))))
            (do
            true)
            (do
            false))))

    
(defn jm_addRectangles_0 [this]
  (let []
        nil))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
