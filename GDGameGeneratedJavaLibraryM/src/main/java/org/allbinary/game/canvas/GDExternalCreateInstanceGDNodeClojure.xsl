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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=$instance+1]"/>
<xsl:choose>
<xsl:when test="$index = 0 and $item"><xsl:text>;;externalLayouts - externalLayoutsGDNodes
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :nullUtil nil)
  (JR/fdefault this :arrayUtil nil)
  (JR/fdefault this :gdUtil nil)
  (JR/fdefault this :gameGlobals nil)
  (JR/fdefault this :globals nil)
  (JR/fdefault this :gdObjectsFactory nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :nullUtil (JR/scall 'NullUtil :jm_getInstance_0))
    (JR/fset this :arrayUtil (JR/scall 'ArrayUtil :jm_getInstance_0))
    (JR/fset this :gdUtil (JR/scall 'GDUtil :jm_getInstance_0))
    (JR/fset this :gameGlobals (JR/scall 'GDGameGlobals :jm_getInstance_0))
    (JR/fset this :globals (JR/scall 'GD0SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD0GDObjectsFactory :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_BaseX (volatile! nil) l_BaseY (volatile! nil) l_Base (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_BaseGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width (JR/i32 (JR/invoke (JR/fget l_imageResources :BaseRectangle) :jm_getWidth_0)))
                (vreset! l_height (JR/i32 (JR/invoke (JR/fget l_imageResources :BaseRectangle) :jm_getHeight_0)))
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_BaseX (JR/d2i @l_tempX))
                (vreset! l_BaseY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BaseGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :BaseGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Base (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :BaseGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :BASE_OBJECT_NAME)))
                (JR/invoke @l_Base :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_BaseX @l_BaseY </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_Base :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :BaseGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_BaseGDGameLayer (JR/invoke (JR/fget l_resources :BaseGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :BASE_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Base @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_BaseGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :BaseGDGameLayerList) :jm_add_1 @l_BaseGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :BaseGDInstanceGDGameLayerList) :jm_add_1 @l_BaseGDGameLayer)
                (JR/invoke @l_BaseGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_BaseGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
