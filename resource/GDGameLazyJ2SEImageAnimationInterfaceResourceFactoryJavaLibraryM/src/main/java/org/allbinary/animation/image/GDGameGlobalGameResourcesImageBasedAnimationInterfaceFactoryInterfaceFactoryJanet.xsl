<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.animation.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory :as BaseResourceAnimationInterfaceFactoryInterfaceFactory)
(defn- GDGlobalSpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDGlobalSpecialAnimationResources" "jm_getInstance" args))
(defn- ResourceLoadingLevelFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GraphicsFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- ImageCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))

# Java class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_init_1 nil)
(var jm_init_2 nil)
(var jm_isLoadingLevel nil)
(var jm_isFeature nil)
(var jm_addRectangles nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :f_pointFactory nil :f_specialAnimationResources nil :f_scale 0.0 :f_NaN 0 :f_angleIncrement 0 :f_sequenceArray nil} jproto))
        (JR/initReceiver this BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto BaseResourceAnimationInterfaceFactoryInterfaceFactory/jnew_4 "Game Image Animations" (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable) (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable) (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_specialAnimationResources (GDGlobalSpecialAnimationResources/jm_getInstance))
    (put this :f_scale (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>))
    (put this :f_NaN 0)
    (put this :f_angleIncrement 1)
    (put this :f_sequenceArray @[(JR/i32 (- 1))])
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
            nil)
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_init _level))))
    
(set jm_isLoadingLevel (fn jm_isLoadingLevel [this _level]
        (if (= _level (JR/invoke ((ResourceLoadingLevelFactory/jm_getInstance) :f_LOAD_GAME) :jm_getLevel))
            (do
            (break true))
            (do
            (break (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_isLoadingLevel _level))))))
    
(set jm_isFeature (fn jm_isFeature [this]
        (var _features (Features/jm_getInstance))
        (if (and (and (JR/invoke _features :jm_isFeature ((GraphicsFeatureFactory/jm_getInstance) :f_IMAGE_GRAPHICS)) (JR/invoke _features :jm_isFeature ((GraphicsFeatureFactory/jm_getInstance) :f_IMAGE_TO_ARRAY_GRAPHICS))) (not (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_addRectangles (fn jm_addRectangles [this]
    nil))

(set jproto (table/setproto @{:java-type "GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_init_1 jm_init_1 :jm_init_2 jm_init_2 :types_jm_init_2 ["Any" "ImageCache" "INT" ]  :jm_isLoadingLevel jm_isLoadingLevel :jm_isLoadingLevel_1 jm_isLoadingLevel :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature :jm_addRectangles jm_addRectangles :jm_addRectangles_0 jm_addRectangles} BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
