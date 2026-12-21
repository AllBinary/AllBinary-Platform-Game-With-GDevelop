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
<xsl:text>;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(ns GDCustomGameLayerFactory)

(JR/register 'GDCustomGameLayerFactory 'GDGameLayerFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :primitiveDrawingAnimationFactory nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  this)

    
(defn jinit_10 [this p_primitiveDrawingAnimationFactory p_gameLayerList p_gameLayerDestroyedList p_groupInterface p_behaviorList p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_animationBehaviorFactory]
  (let [ l_primitiveDrawingAnimationFactory p_primitiveDrawingAnimationFactory l_gameLayerList p_gameLayerList l_gameLayerDestroyedList p_gameLayerDestroyedList l_groupInterface p_groupInterface l_behaviorList p_behaviorList l_animationInterfaceFactoryInterfaceArray p_animationInterfaceFactoryInterfaceArray l_proceduralAnimationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray l_layerInfo p_layerInfo l_rectangleArrayOfArrays p_rectangleArrayOfArrays l_animationBehaviorFactory p_animationBehaviorFactory]
        (GDGameLayerFactory/jinit_10 this l_gameLayerList l_gameLayerDestroyedList l_groupInterface l_behaviorList l_animationInterfaceFactoryInterfaceArray l_proceduralAnimationInterfaceFactoryInterfaceArray l_layerInfo l_rectangleArrayOfArrays l_animationBehaviorFactory true) (jinitfields this)
        (JR/fset this :primitiveDrawingAnimationFactory l_primitiveDrawingAnimationFactory)
        (JR/fset this :width (JR/invoke l_layerInfo :jm_getWidth_0))
        (JR/fset this :height (JR/invoke l_layerInfo :jm_getHeight_0)))
  this)

(defn jnew_10 [p_primitiveDrawingAnimationFactory p_gameLayerList p_gameLayerDestroyedList p_groupInterface p_behaviorList p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_animationBehaviorFactory ]
  (let [o (JR/alloc 'GDCustomGameLayerFactory)] (jinit_10 o p_primitiveDrawingAnimationFactory p_gameLayerList p_gameLayerDestroyedList p_groupInterface p_behaviorList p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_animationBehaviorFactory) o))

    
(defn jm_create_6 [this p_layoutIndex p_name p_gdObject p_scaleX p_scaleY p_collidableBehavior]
  (let [ l_layoutIndex p_layoutIndex l_name p_name l_gdObject p_gdObject l_scaleX p_scaleX l_scaleY p_scaleY l_collidableBehavior p_collidableBehavior l_stringUtil (volatile! nil) l_gdObjectWidth (volatile! nil) l_gdObjectHeight (volatile! nil) l_rectangle (volatile! nil) l_gameLayer (volatile! nil)]
        (if (not (JR/invoke l_name :jm_startsWith_1 (JR/fget l_gdObject :name)))
            (do
            (vreset! l_stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append_1 l_name) :jm_append_1 " 0GDObject name: ") :jm_append_1 (JR/fget l_gdObject :name)) :jm_append_1 " animationInterfaceFactoryInterfaceArray size: ") :jm_appendint_1 (JR/alen (JR/fget this :animationInterfaceFactoryInterfaceArray))) :jm_append_1 " animationInterfaceFactoryInterfaceArray[0]: ") :jm_append_1 (JR/invoke @l_stringUtil :jm_toString_1 (JR/aget* (JR/fget this :animationInterfaceFactoryInterfaceArray) 0)))) this "create" (JR/jvm-new java.lang.Exception))))
        (vreset! l_gdObjectWidth (JR/invoke l_gdObject :jm_Width_1 nil))
        (vreset! l_gdObjectHeight (JR/invoke l_gdObject :jm_Height_1 nil))
        (if (and (and (not (== @l_gdObjectWidth 0)) (not (== @l_gdObjectHeight 0))) (or (not (== (JR/fget this :width) @l_gdObjectWidth)) (not (== (JR/fget this :height) @l_gdObjectHeight))))
            (do
            (JR/invoke (JR/fget this :layerInfo) :jm_setWidth_1 @l_gdObjectWidth)
            (JR/invoke (JR/fget this :layerInfo) :jm_setHeight_1 @l_gdObjectHeight))
            (do
            (JR/invoke (JR/fget this :layerInfo) :jm_setWidth_1 (JR/fget this :width))
            (JR/invoke (JR/fget this :layerInfo) :jm_setHeight_1 (JR/fget this :height))))
        (vreset! l_rectangle (JR/invoke this :jm_init_3 l_gdObject l_scaleX l_scaleY))
        (vreset! l_gameLayer (GDCustomGameLayer/jnew_15 l_layoutIndex (JR/invoke (JR/fget this :primitiveDrawingAnimationFactory) :jm_getInstance_1 0) (JR/fget this :gameLayerList) (JR/fget this :gameLayerDestroyedList) (JR/fget this :behaviorList) (JR/sget 'RemoteInfo "REMOTE_INFO") (JR/fget this :groupInterface) l_name (JR/fget this :animationInterfaceFactoryInterfaceArray) (JR/fget this :proceduralAnimationInterfaceFactoryInterfaceArray) @l_rectangle (JR/fget this :rectangleArrayOfArrays) l_gdObject (JR/invoke (JR/fget this :animationBehaviorFactory) :jm_create_0) (JR/fget this :resetAnimationBehavior)))
        (if (JR/invoke @l_gameLayer :jm_hasCollisionMask_0)
            (do
            (JR/invoke @l_gameLayer :jm_setCollidableInferface_1 (GDCustomMaskCollidableBehavior/jnew_2 l_collidableBehavior true)))
            (do
            (JR/invoke @l_gameLayer :jm_setCollidableInferface_1 (GDCustomCollidableBehavior/jnew_2 l_collidableBehavior true))))
        @l_gameLayer))
(JR/signature 'GDCustomGameLayerFactory :jm_create_6 "ILjava/lang/String;Lorg/allbinary/game/layout/GDObject;FFLorg/allbinary/game/layer/special/GDConditionWithGroupActions;" 'jm_create_6)

    
(defn jm_init_3 [this p_gdObject p_scaleX p_scaleY]
  (let [ l_gdObject p_gdObject l_scaleX p_scaleX l_scaleY p_scaleY l_rectangle (volatile! nil)]
        (JR/invoke l_gdObject :jm_updateScale_2 l_scaleX l_scaleY)
        (vreset! l_rectangle (Rectangle/jnew_3 (JR/fget (JR/scall 'PointFactory :jm_getInstance_0) :ZERO_ZERO) (JR/i32 (* (JR/invoke (JR/fget this :layerInfo) :jm_getWidth_0) l_scaleX)) (JR/i32 (* (JR/invoke (JR/fget this :layerInfo) :jm_getHeight_0) l_scaleY))))
        @l_rectangle))
(JR/signature 'GDCustomGameLayerFactory :jm_init_3 "Lorg/allbinary/game/layout/GDObject;FF" 'jm_init_3)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
