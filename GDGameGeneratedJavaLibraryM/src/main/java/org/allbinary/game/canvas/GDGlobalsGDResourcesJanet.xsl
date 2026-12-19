<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(defn- GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "jnew_0" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- GDExtensionGDNodes/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))
(defn- GDGlobalSpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "./GDGlobalSpecialAnimationResources" "jm_getInstance" args))

# Java class GDGlobalsGDResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstanceOrCreate nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstanceOrCreate (fn jm_getInstanceOrCreate []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGlobalsGDResources" :jname "org.allbinary.game.canvas.GDGlobalsGDResources" :f_basicColorUtil nil :f_pointFactory nil :f_smallBasicColorCacheFactory nil :f_gdUtil nil :f_gameGlobals nil :f_gdExtensionGDNodes nil :f_specialAnimationResources nil :f_animationInterfaceFactoryInterfaceFactory nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_gdExtensionGDNodes (GDExtensionGDNodes/jm_getInstance))
    (put this :f_specialAnimationResources (GDGlobalSpecialAnimationResources/jm_getInstance))
    (put this :f_animationInterfaceFactoryInterfaceFactory (GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (var _isThreed false)
        (if (or (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_3D)))
            (do
            (set _isThreed true)))
        (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_init (JR/i32 (- 1)))
        (var _scale (JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale 1.0 1.0 1.0))
        (var _colorAsInt 0)
        (var _basicColor nil)
        (var _size 0)
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR))
    this))

(set jproto (table/setproto @{:java-type "GDGlobalsGDResources" :java-interfaces [] } SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
