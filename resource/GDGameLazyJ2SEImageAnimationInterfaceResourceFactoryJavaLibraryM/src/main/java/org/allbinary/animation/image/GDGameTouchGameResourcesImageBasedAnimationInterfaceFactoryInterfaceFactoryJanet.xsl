<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts[position()-1 = <GD_CURRENT_INDEX>]"><xsl:variable name="index" select="count(preceding-sibling::layouts)"/><xsl:text></xsl:text><xsl:choose><xsl:when test="$index=0"><xsl:text># Generated Code Do Not Modify
# package org.allbinary.animation.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory :as BaseResourceAnimationInterfaceFactoryInterfaceFactory)
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GraphicsFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- ImageCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))

# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jnew_3 nil)
(var jm_init_1 nil)
(var jm_init_2 nil)
(var jm_isLoadingLevel nil)
(var jm_isFeature nil)
(var jm_addRectangles nil)

    
(set jnew_3 (fn jnew_3 [_hashtable _rectangleHashtable _rectangleArrayHashtable]
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :f_pointFactory nil :f_specialAnimationResources nil :f_scale 0.0 :f_halfScale 0.0 :f_scaleTouchButtons 0.0 :f_animationScale 0} jproto))
        (JR/initReceiver this BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto BaseResourceAnimationInterfaceFactoryInterfaceFactory/jnew_4 "Game Image Animations" _hashtable _rectangleHashtable _rectangleArrayHashtable)
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_specialAnimationResources (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance))
    (put this :f_scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
    (put this :f_halfScale (/ (this :f_scale) 2))
    (put this :f_scaleTouchButtons 1)
    (put this :f_animationScale 1)
    this))
    
(set jm_init_1 (fn jm_init_1 [this _level]
        (JR/invoke this :jm_init (ImageCacheFactory/jm_getInstance) _level)))
    
(set jm_init_2 (fn jm_init_2 [this _imageCache _level]
    (label jreturn
        (if (JR/invoke this :jm_isInitialized)
            (do
            (return jreturn)))
        (try
            (do
            (var _NaN 0)
            (var _angleIncrement 1))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_init _level))))
    
(set jm_isLoadingLevel (fn jm_isLoadingLevel [this _level]
        (if (= _level 1)
            (do
            (break true)))
        (break false)))
    
(set jm_isFeature (fn jm_isFeature [this]
        (var _features (Features/jm_getInstance))
        (var _graphicsFeatureFactory (GraphicsFeatureFactory/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (if (and (and (and (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_IMAGE_GRAPHICS)) (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_IMAGE_TO_ARRAY_GRAPHICS))) (JR/invoke _features :jm_isDefault (_openGLFeatureFactory :f_OPENGL))) (or (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_3D))))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_addRectangles (fn jm_addRectangles [this]
    nil))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_init_1 jm_init_1 :jm_init_2 jm_init_2 :types_jm_init_2 ["Any" "ImageCache" "INT" ]  :jm_isLoadingLevel jm_isLoadingLevel :jm_isLoadingLevel_1 jm_isLoadingLevel :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature :jm_addRectangles jm_addRectangles :jm_addRectangles_0 jm_addRectangles} BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto))


</xsl:text></xsl:when><xsl:otherwise><xsl:text># Generated Code Do Not Modify
# package org.allbinary.animation.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory :as BaseResourceAnimationInterfaceFactoryInterfaceFactory)
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GraphicsFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- ImageCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))

# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jnew_3 nil)
(var jm_init_1 nil)
(var jm_init_2 nil)
(var jm_isLoadingLevel nil)
(var jm_isFeature nil)
(var jm_addRectangles nil)

    
(set jnew_3 (fn jnew_3 [_hashtable _rectangleHashtable _rectangleArrayHashtable]
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :f_pointFactory nil :f_specialAnimationResources nil :f_scale 0.0 :f_halfScale 0.0 :f_scaleTouchButtons 0.0 :f_animationScale 0} jproto))
        (JR/initReceiver this BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto BaseResourceAnimationInterfaceFactoryInterfaceFactory/jnew_4 "Game Image Animations" _hashtable _rectangleHashtable _rectangleArrayHashtable)
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_specialAnimationResources (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance))
    (put this :f_scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
    (put this :f_halfScale (/ (this :f_scale) 2))
    (put this :f_scaleTouchButtons (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>))
    (put this :f_animationScale 1)
    this))
    
(set jm_init_1 (fn jm_init_1 [this _level]
        (JR/invoke this :jm_init (ImageCacheFactory/jm_getInstance) _level)))
    
(set jm_init_2 (fn jm_init_2 [this _imageCache _level]
    (label jreturn
        (if (JR/invoke this :jm_isInitialized)
            (do
            (return jreturn)))
        (try
            (do
            (var _NaN 0)
            (var _angleIncrement 1))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_init _level))))
    
(set jm_isLoadingLevel (fn jm_isLoadingLevel [this _level]
        (if (= _level 1)
            (do
            (break true)))
        (break false)))
    
(set jm_isFeature (fn jm_isFeature [this]
        (var _features (Features/jm_getInstance))
        (var _graphicsFeatureFactory (GraphicsFeatureFactory/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (if (and (and (and (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_IMAGE_GRAPHICS)) (JR/invoke _features :jm_isFeature (_graphicsFeatureFactory :f_IMAGE_TO_ARRAY_GRAPHICS))) (JR/invoke _features :jm_isDefault (_openGLFeatureFactory :f_OPENGL))) (or (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_3D))))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_addRectangles (fn jm_addRectangles [this]
    nil))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_init_1 jm_init_1 :jm_init_2 jm_init_2 :types_jm_init_2 ["Any" "ImageCache" "INT" ]  :jm_isLoadingLevel jm_isLoadingLevel :jm_isLoadingLevel_1 jm_isLoadingLevel :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature :jm_addRectangles jm_addRectangles :jm_addRectangles_0 jm_addRectangles} BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto))


</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
