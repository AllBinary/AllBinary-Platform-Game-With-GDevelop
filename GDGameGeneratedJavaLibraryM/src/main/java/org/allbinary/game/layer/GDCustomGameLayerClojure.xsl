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

(ns GDCustomGameLayer)

(JR/register 'GDCustomGameLayer 'GDGameLayer '[TopViewCharacterInterface])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :basicGeographicMapUtil nil)
  (JR/fdefault this :gdBehaviorUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :groupCommonFactory nil)
  (JR/fdefault this :scale 0.0)
    (JR/fset this :basicGeographicMapUtil (JR/scall 'BasicGeographicMapUtil :jm_getInstance_0))
    (JR/fset this :gdBehaviorUtil (JR/scall 'GDBehaviorUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :groupCommonFactory (JR/scall 'GroupCommonFactory :jm_getInstance_0))
  this)

    
(defn jinit_15 [this p_layoutIndex p_primitiveDrawing p_gameLayerList p_gameLayerDestroyedList p_behaviorList p_remoteInfo p_groupInterface p_gdName p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_gdObject p_animationBehavior p_resetAnimationBehavior]
  (let [ l_layoutIndex p_layoutIndex l_primitiveDrawing p_primitiveDrawing l_gameLayerList p_gameLayerList l_gameLayerDestroyedList p_gameLayerDestroyedList l_behaviorList p_behaviorList l_remoteInfo p_remoteInfo l_groupInterface p_groupInterface l_gdName p_gdName l_animationInterfaceFactoryInterfaceArray p_animationInterfaceFactoryInterfaceArray l_proceduralAnimationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray l_layerInfo p_layerInfo l_rectangleArrayOfArrays p_rectangleArrayOfArrays l_gdObject p_gdObject l_animationBehavior p_animationBehavior l_resetAnimationBehavior p_resetAnimationBehavior l_features (volatile! nil) l_openGLFeatureFactory (volatile! nil) l_isThreed (volatile! nil)]
        (GDGameLayer/jinit_16 this l_primitiveDrawing l_gameLayerList l_gameLayerDestroyedList l_behaviorList (VelocityProperties/jnew_2 9600 9600) l_remoteInfo l_groupInterface l_gdName l_animationInterfaceFactoryInterfaceArray l_proceduralAnimationInterfaceFactoryInterfaceArray l_layerInfo l_rectangleArrayOfArrays (JR/scall 'ViewPosition :jm_getInstanceD_0) l_gdObject l_animationBehavior l_resetAnimationBehavior) (jinitfields this)
        (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
        (vreset! l_openGLFeatureFactory (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0))
        (vreset! l_isThreed false)
        (if (or (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_2D_AND_3D)) (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_openGLFeatureFactory :OPENGL_3D)))
            (do
            (vreset! l_isThreed true)))
        (if (== l_layoutIndex 0)
            (do
            (JR/invoke this :jm_handleLayout0_0)
            (JR/fset this :scale (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getScaleThreed_1 (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale)))))
        (if (== l_layoutIndex 1)
            (do
            (JR/invoke this :jm_handleLayout1_0)
            (JR/fset this :scale (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getScaleThreed_1 (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))))))
  this)

(defn jnew_15 [p_layoutIndex p_primitiveDrawing p_gameLayerList p_gameLayerDestroyedList p_behaviorList p_remoteInfo p_groupInterface p_gdName p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_gdObject p_animationBehavior p_resetAnimationBehavior ]
  (let [o (JR/alloc 'GDCustomGameLayer)] (jinit_15 o p_layoutIndex p_primitiveDrawing p_gameLayerList p_gameLayerDestroyedList p_behaviorList p_remoteInfo p_groupInterface p_gdName p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_gdObject p_animationBehavior p_resetAnimationBehavior) o))

    
(defn jm_onMeasure_0 [this]
  (let [ l_textInterface (volatile! nil)]
        (vreset! l_textInterface (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) 0))
        (JR/fset (JR/fget this :gdObject) :width (JR/i32 (/ (double (JR/invoke @l_textInterface :jm_getWidth_0)) (JR/fget this :scale))))
        (JR/fset (JR/fget this :gdObject) :height (JR/invoke @l_textInterface :jm_getFontHeight_0))
        (JR/invoke this :jm_setWidth_1 (JR/fget (JR/fget this :gdObject) :width))
        (JR/invoke this :jm_setHeight_1 (JR/fget (JR/fget this :gdObject) :height))))

    
(defn jm_upp_0 [this]
  (let []
        nil))

    
(defn jm_leftp_0 [this]
  (let []
        nil))

    
(defn jm_rightp_0 [this]
  (let []
        nil))

    
(defn jm_reset_0 [this]
  (let []
        nil))

    
(defn jm_terrainMove_4 [this p_geographicMapInterfaceArray p_geographicMapCellTypeArray p_dx p_dy]
  (let [ l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellTypeArray p_geographicMapCellTypeArray l_dx p_dx l_dy p_dy]
        nil))
(JR/signature 'GDCustomGameLayer :jm_terrainMove_4 "[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;[Lorg/allbinary/media/graphics/geography/map/GeographicMapCellType;II" 'jm_terrainMove_4)

    
(defn jm_terrainEvent_5 [this p_dx p_dy p_geographicMapInterfaceArray p_geographicMapCellTypeArray p_geographicMapCellPosition]
  (let [ l_dx p_dx l_dy p_dy l_geographicMapInterfaceArray p_geographicMapInterfaceArray l_geographicMapCellTypeArray p_geographicMapCellTypeArray l_geographicMapCellPosition p_geographicMapCellPosition]
        nil))
(JR/signature 'GDCustomGameLayer :jm_terrainEvent_5 "II[Lorg/allbinary/media/graphics/geography/map/BasicGeographicMap;[Lorg/allbinary/media/graphics/geography/map/GeographicMapCellType;Lorg/allbinary/media/graphics/geography/map/GeographicMapCellPosition;" 'jm_terrainEvent_5)

    
(defn jm_setValue_1 [this p_value]
  (let [ l_value p_value]
        (JR/invoke (JR/invoke (JR/invoke this :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_setValue_1 l_value)))
(JR/signature 'GDCustomGameLayer :jm_setValue_1 "I" 'jm_setValue_1)

    
(defn jm_Value_0 [this]
  (let []
        (JR/invoke (JR/invoke (JR/invoke this :jm_getDimensionalBehavior_0) :jm_getAnimationBehavior_0) :jm_Value_0)))

    
(defn jm_handleLayout0_0 [this]
  (let []
        nil))

    
(defn jm_handleLayout1_0 [this]
  (let []
        nil))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
