<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/image/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "jnew_0" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- NullAnimationFactory/jm_getFactoryInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- GDCustomGameLayerFactory/jnew_10 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/GDCustomGameLayerFactory" "jnew_10" args))
(defn- GDAnimationBehaviorBaseFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDRotationBehaviorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/GDRotationBehaviorFactory" "jm_getInstance" args))
(defn- NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/NullGDGameLayerFactory" "jstatic_NULL_GD_GAME_LAYER_FACTORY" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))

#LayoutGDResources name=Phase1
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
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
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" :f_pointFactory nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_globals nil :f_specialAnimationResources nil :f_animationInterfaceFactoryInterfaceFactory nil :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory nil} jproto))
    (label jreturn
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    (put this :f_specialAnimationResources (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance))
    (put this :f_animationInterfaceFactoryInterfaceFactory (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0))
    (put this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList (BasicArrayListD/jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (var _scale (JR/invoke (GDConfig/jm_getInstance) :jm_getScaleThreed ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale)))
        (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_init 0)
        (var _colorAsInt 0)
        (var _basicColor nil)
        (var _size 0)
        (var _animationInterfaceFactoryInterfaceComposite1 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INVADER1_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite1 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite1 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INVADER1_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite1 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_INVADER1_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_INVADER1_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite2 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INVADER2_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite2 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite2 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INVADER2_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite2 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_INVADER2_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_INVADER2_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite3 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INVADER3_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite3 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite3 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INVADER3_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite3 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_INVADER3_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_INVADER3_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite4 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_SHIP_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite4 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite4 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_SHIP_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite4 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_SHIP_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_SHIP_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite5 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BACKGROUND_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite5 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite5 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BACKGROUND_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite5 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_BACKGROUND_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_BACKGROUND_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite6 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BULLET_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite6 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite6 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BULLET_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite6 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_BULLET_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_BULLET_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite7 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_LEFT_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite7 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite7 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_LEFT_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite7 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_LEFT_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_LEFT_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite8 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_RIGHT_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite8 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite8 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_RIGHT_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite8 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_RIGHT_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_RIGHT_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite9 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_FIRE_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite9 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite9 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_FIRE_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite9 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_FIRE_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_FIRE_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite10 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_SCORETEXT_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite10 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite10 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_SCORETEXT_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite10 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_SCORETEXT_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_SCORETEXT_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set _colorAsInt (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 255 255 255))
        (set _basicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate _colorAsInt))
        (var _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory ((this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) 0))
        (set (_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory :f_basicColor) _basicColor)
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo) :jm_setWidth (/ (JR/invoke _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo) :jm_setHeight (JR/invoke _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory :jm_getHeight))
        (set (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory) (let [janonymousThis (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory/jm_getInstance))] (put janonymousThis :f_pointFactory (PointFactory/jm_getInstance)) (put janonymousThis :jm_init_3 (fn [janonymousThis _gdObject _scaleX _scaleY]
    (label jreturn
                (var _customTextAnimationFactory ((this :f_animationInterfaceFactoryInterfaceArray) 0))
                (set (_gdObject :f_width) (/ (JR/invoke _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
                (set (_gdObject :f_height) (JR/invoke _customTextAnimationFactory :jm_getHeight))
                (var _rectangle (Rectangle/jnew_3 ((this :f_pointFactory) :f_ZERO_ZERO) (JR/invoke (this :f_layerInfo) :jm_getWidth) (JR/invoke (this :f_layerInfo) :jm_getHeight)))
                (return jreturn _rectangle)))) (put janonymousThis :jm_init (get janonymousThis :jm_init_3)) janonymousThis))
        (var _animationInterfaceFactoryInterfaceComposite11 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_SCORENUM_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite11 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite11 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_SCORENUM_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite11 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_SCORENUM_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_SCORENUM_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set _colorAsInt (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 255 255 255))
        (set _basicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate _colorAsInt))
        (var _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory ((this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) 0))
        (set (_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory :f_basicColor) _basicColor)
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo) :jm_setWidth (/ (JR/invoke _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo) :jm_setHeight (JR/invoke _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory :jm_getHeight))
        (set (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory) (let [janonymousThis (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory/jm_getInstance))] (put janonymousThis :f_pointFactory (PointFactory/jm_getInstance)) (put janonymousThis :jm_init_3 (fn [janonymousThis _gdObject _scaleX _scaleY]
    (label jreturn
                (var _customTextAnimationFactory ((this :f_animationInterfaceFactoryInterfaceArray) 0))
                (set (_gdObject :f_width) (/ (JR/invoke _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
                (set (_gdObject :f_height) (JR/invoke _customTextAnimationFactory :jm_getHeight))
                (var _rectangle (Rectangle/jnew_3 ((this :f_pointFactory) :f_ZERO_ZERO) (JR/invoke (this :f_layerInfo) :jm_getWidth) (JR/invoke (this :f_layerInfo) :jm_getHeight)))
                (return jreturn _rectangle)))) (put janonymousThis :jm_init (get janonymousThis :jm_init_3)) janonymousThis))
        (var _animationInterfaceFactoryInterfaceComposite12 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite12 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite12 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite12 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite13 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BOMB_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite13 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite13 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BOMB_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite13 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_BOMB_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_BOMB_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite14 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_COUNT_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite14 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite14 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_COUNT_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite14 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_COUNT_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_COUNT_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set _colorAsInt (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 255 255 255))
        (set _basicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate _colorAsInt))
        (var _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory ((this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) 0))
        (set (_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory :f_basicColor) _basicColor)
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo) :jm_setWidth (/ (JR/invoke _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo) :jm_setHeight (JR/invoke _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory :jm_getHeight))
        (set (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory) (let [janonymousThis (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory/jm_getInstance))] (put janonymousThis :f_pointFactory (PointFactory/jm_getInstance)) (put janonymousThis :jm_init_3 (fn [janonymousThis _gdObject _scaleX _scaleY]
    (label jreturn
                (var _customTextAnimationFactory ((this :f_animationInterfaceFactoryInterfaceArray) 0))
                (set (_gdObject :f_width) (/ (JR/invoke _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
                (set (_gdObject :f_height) (JR/invoke _customTextAnimationFactory :jm_getHeight))
                (var _rectangle (Rectangle/jnew_3 ((this :f_pointFactory) :f_ZERO_ZERO) (JR/invoke (this :f_layerInfo) :jm_getWidth) (JR/invoke (this :f_layerInfo) :jm_getHeight)))
                (return jreturn _rectangle)))) (put janonymousThis :jm_init (get janonymousThis :jm_init_3)) janonymousThis))
        (var _animationInterfaceFactoryInterfaceComposite15 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BOMBTEXTNUM_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite15 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite15 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite15 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_BOMBTEXTNUM_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_BOMBTEXTNUM_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set _colorAsInt (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 255 255 255))
        (set _basicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate _colorAsInt))
        (var _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory ((this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) 0))
        (set (_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory :f_basicColor) _basicColor)
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo) :jm_setWidth (/ (JR/invoke _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo) :jm_setHeight (JR/invoke _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory :jm_getHeight))
        (set (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory) (let [janonymousThis (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory/jm_getInstance))] (put janonymousThis :f_pointFactory (PointFactory/jm_getInstance)) (put janonymousThis :jm_init_3 (fn [janonymousThis _gdObject _scaleX _scaleY]
    (label jreturn
                (var _customTextAnimationFactory ((this :f_animationInterfaceFactoryInterfaceArray) 0))
                (set (_gdObject :f_width) (/ (JR/invoke _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
                (set (_gdObject :f_height) (JR/invoke _customTextAnimationFactory :jm_getHeight))
                (var _rectangle (Rectangle/jnew_3 ((this :f_pointFactory) :f_ZERO_ZERO) (JR/invoke (this :f_layerInfo) :jm_getWidth) (JR/invoke (this :f_layerInfo) :jm_getHeight)))
                (return jreturn _rectangle)))) (put janonymousThis :jm_init (get janonymousThis :jm_init_3)) janonymousThis))
        (var _animationInterfaceFactoryInterfaceComposite16 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BASE_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite16 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite16 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BASE_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite16 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_BASE_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_BASE_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList) :jm_add (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" :java-interfaces [] } SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/image/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "jnew_0" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)
(defn- NullAnimationFactory/jm_getFactoryInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- GDCustomGameLayerFactory/jnew_10 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/GDCustomGameLayerFactory" "jnew_10" args))
(defn- GDAnimationBehaviorBaseFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDRotationBehaviorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/GDRotationBehaviorFactory" "jm_getInstance" args))
(defn- NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/NullGDGameLayerFactory" "jstatic_NULL_GD_GAME_LAYER_FACTORY" args))
(defn- NullUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))

#LayoutGDResources name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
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
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" :f_pointFactory nil :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_globals nil :f_specialAnimationResources nil :f_animationInterfaceFactoryInterfaceFactory nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays nil :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory nil :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory nil} jproto))
    (label jreturn
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_globals (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals/jm_getInstance))
    (put this :f_specialAnimationResources (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance))
    (put this :f_animationInterfaceFactoryInterfaceFactory (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
    (put this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory (NullGDGameLayerFactory/jstatic_NULL_GD_GAME_LAYER_FACTORY))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (var _scale (JR/invoke (GDConfig/jm_getInstance) :jm_getScaleThreed ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale)))
        (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_init 1)
        (var _colorAsInt 0)
        (var _basicColor nil)
        (var _size 0)
        (var _animationInterfaceFactoryInterfaceComposite1 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BACKGROUND_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite1 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite1 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_BACKGROUND_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite1 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_BACKGROUND_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_BACKGROUND_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory) (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays) (GDRotationBehaviorFactory/jm_getInstance)))
        (var _animationInterfaceFactoryInterfaceComposite2 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_TITLE_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite2 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite2 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_TITLE_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite2 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_TITLE_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_TITLE_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set _colorAsInt (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 178 0 0))
        (set _basicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate _colorAsInt))
        (var _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory ((this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) 0))
        (set (_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory :f_basicColor) _basicColor)
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo) :jm_setWidth (/ (JR/invoke _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo) :jm_setHeight (JR/invoke _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory :jm_getHeight))
        (set (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory) (let [janonymousThis (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory/jm_getInstance))] (put janonymousThis :f_pointFactory (PointFactory/jm_getInstance)) (put janonymousThis :jm_init_3 (fn [janonymousThis _gdObject _scaleX _scaleY]
    (label jreturn
                (var _customTextAnimationFactory ((this :f_animationInterfaceFactoryInterfaceArray) 0))
                (set (_gdObject :f_width) (/ (JR/invoke _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
                (set (_gdObject :f_height) (JR/invoke _customTextAnimationFactory :jm_getHeight))
                (var _rectangle (Rectangle/jnew_3 ((this :f_pointFactory) :f_ZERO_ZERO) (JR/invoke (this :f_layerInfo) :jm_getWidth) (JR/invoke (this :f_layerInfo) :jm_getHeight)))
                (return jreturn _rectangle)))) (put janonymousThis :jm_init (get janonymousThis :jm_init_3)) janonymousThis))
        (var _animationInterfaceFactoryInterfaceComposite3 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INSTRUCTION1_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite3 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite3 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite3 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_INSTRUCTION1_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_INSTRUCTION1_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set _colorAsInt (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 250 251 133))
        (set _basicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate _colorAsInt))
        (var _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory ((this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) 0))
        (set (_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory :f_basicColor) _basicColor)
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo) :jm_setWidth (/ (JR/invoke _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo) :jm_setHeight (JR/invoke _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory :jm_getHeight))
        (set (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory) (let [janonymousThis (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory/jm_getInstance))] (put janonymousThis :f_pointFactory (PointFactory/jm_getInstance)) (put janonymousThis :jm_init_3 (fn [janonymousThis _gdObject _scaleX _scaleY]
    (label jreturn
                (var _customTextAnimationFactory ((this :f_animationInterfaceFactoryInterfaceArray) 0))
                (set (_gdObject :f_width) (/ (JR/invoke _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
                (set (_gdObject :f_height) (JR/invoke _customTextAnimationFactory :jm_getHeight))
                (var _rectangle (Rectangle/jnew_3 ((this :f_pointFactory) :f_ZERO_ZERO) (JR/invoke (this :f_layerInfo) :jm_getWidth) (JR/invoke (this :f_layerInfo) :jm_getHeight)))
                (return jreturn _rectangle)))) (put janonymousThis :jm_init (get janonymousThis :jm_init_3)) janonymousThis))
        (var _animationInterfaceFactoryInterfaceComposite4 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INSTRUCTION2_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite4 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite4 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite4 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_INSTRUCTION2_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_INSTRUCTION2_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set _colorAsInt (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 145 218 76))
        (set _basicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate _colorAsInt))
        (var _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory ((this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) 0))
        (set (_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory :f_basicColor) _basicColor)
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo) :jm_setWidth (/ (JR/invoke _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo) :jm_setHeight (JR/invoke _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory :jm_getHeight))
        (set (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory) (let [janonymousThis (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory/jm_getInstance))] (put janonymousThis :f_pointFactory (PointFactory/jm_getInstance)) (put janonymousThis :jm_init_3 (fn [janonymousThis _gdObject _scaleX _scaleY]
    (label jreturn
                (var _customTextAnimationFactory ((this :f_animationInterfaceFactoryInterfaceArray) 0))
                (set (_gdObject :f_width) (/ (JR/invoke _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
                (set (_gdObject :f_height) (JR/invoke _customTextAnimationFactory :jm_getHeight))
                (var _rectangle (Rectangle/jnew_3 ((this :f_pointFactory) :f_ZERO_ZERO) (JR/invoke (this :f_layerInfo) :jm_getWidth) (JR/invoke (this :f_layerInfo) :jm_getHeight)))
                (return jreturn _rectangle)))) (put janonymousThis :jm_init (get janonymousThis :jm_init_3)) janonymousThis))
        (var _animationInterfaceFactoryInterfaceComposite5 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INSTRUCTION1B_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (JR/invoke _animationInterfaceFactoryInterfaceComposite5 :jm_getAnimationInterfaceFactoryInterfaceArray))
        (var _baseAnimationInterfaceFactoryInterfaceComposite5 (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getBasicAnimationInterfaceFactoryInstance ((this :f_specialAnimationResources) :f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (JR/invoke _baseAnimationInterfaceFactoryInterfaceComposite5 :jm_getBasicAnimationInterfaceFactoryInterfaceArray))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangle ((this :f_specialAnimationResources) :f_INSTRUCTION1B_RECTANGLE_NAME)))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays) (JR/invoke (this :f_animationInterfaceFactoryInterfaceFactory) :jm_getRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_INSTRUCTION1B_ANIMATION_NAME)))
        (var _</xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList (BasicArrayListD/jnew_0))
        (set _colorAsInt (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 250 251 133))
        (set _basicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate _colorAsInt))
        (var _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory ((this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) 0))
        (set (_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory :f_basicColor) _basicColor)
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo) :jm_setWidth (/ (JR/invoke _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
        (JR/invoke (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo) :jm_setHeight (JR/invoke _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory :jm_getHeight))
        (set (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory) (let [janonymousThis (GDCustomGameLayerFactory/jnew_10 (NullAnimationFactory/jm_getFactoryInstance) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList) ((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList) @[((this :f_globals) :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface)] _</xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray) (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo) (this :f_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays) (GDAnimationBehaviorBaseFactory/jm_getInstance))] (put janonymousThis :f_pointFactory (PointFactory/jm_getInstance)) (put janonymousThis :jm_init_3 (fn [janonymousThis _gdObject _scaleX _scaleY]
    (label jreturn
                (var _customTextAnimationFactory ((this :f_animationInterfaceFactoryInterfaceArray) 0))
                (set (_gdObject :f_width) (/ (JR/invoke _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory :jm_getWidth) _scale))
                (set (_gdObject :f_height) (JR/invoke _customTextAnimationFactory :jm_getHeight))
                (var _rectangle (Rectangle/jnew_3 ((this :f_pointFactory) :f_ZERO_ZERO) (JR/invoke (this :f_layerInfo) :jm_getWidth) (JR/invoke (this :f_layerInfo) :jm_getHeight)))
                (return jreturn _rectangle)))) (put janonymousThis :jm_init (get janonymousThis :jm_init_3)) janonymousThis))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_CONSTRUCTOR)))
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" :java-interfaces [] } SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
