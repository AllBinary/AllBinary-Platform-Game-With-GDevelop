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
<xsl:variable name="item" select="$scene/instances[position()=$instance+1]"/>
<xsl:choose>
<xsl:when test="$index = 0 and $instance = 0"><xsl:text>;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_ShipX (volatile! nil) l_ShipY (volatile! nil) l_Ship (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_ShipGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width (JR/i32 (JR/invoke (JR/fget l_imageResources :ShipRectangle) :jm_getWidth_0)))
                (vreset! l_height (JR/i32 (JR/invoke (JR/fget l_imageResources :ShipRectangle) :jm_getHeight_0)))
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_ShipX (JR/d2i @l_tempX))
                (vreset! l_ShipY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :ShipGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Ship (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :ShipGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :SHIP_OBJECT_NAME)))
                (JR/invoke @l_Ship :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_ShipX @l_ShipY </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_Ship :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_ShipGDGameLayer (JR/invoke (JR/fget l_resources :ShipGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :SHIP_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Ship @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_ShipGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDGameLayerList) :jm_add_1 @l_ShipGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :ShipGDInstanceGDGameLayerList) :jm_add_1 @l_ShipGDGameLayer)
                (JR/invoke @l_ShipGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_ShipGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $instance = 1"><xsl:text>;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_LeftX (volatile! nil) l_LeftY (volatile! nil) l_Left (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_LeftGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width 128)
                (vreset! l_height 128)
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_LeftX (JR/d2i @l_tempX))
                (vreset! l_LeftY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :LeftGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Left (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :LeftGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :LEFT_OBJECT_NAME)))
                (JR/invoke @l_Left :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_LeftX @l_LeftY 604)
                (JR/fset @l_Left :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_LeftGDGameLayer (JR/invoke (JR/fget l_resources :LeftGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :LEFT_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Left @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_LeftGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDGameLayerList) :jm_add_1 @l_LeftGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :LeftGDInstanceGDGameLayerList) :jm_add_1 @l_LeftGDGameLayer)
                (JR/invoke @l_LeftGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_LeftGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $instance = 2"><xsl:text>;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_RightX (volatile! nil) l_RightY (volatile! nil) l_Right (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_RightGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width 128)
                (vreset! l_height 128)
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_RightX (JR/d2i @l_tempX))
                (vreset! l_RightY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :RightGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :RightGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Right (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :RightGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :RIGHT_OBJECT_NAME)))
                (JR/invoke @l_Right :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_RightX @l_RightY 604)
                (JR/fset @l_Right :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :RightGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_RightGDGameLayer (JR/invoke (JR/fget l_resources :RightGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :RIGHT_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Right @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_RightGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :RightGDGameLayerList) :jm_add_1 @l_RightGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :RightGDInstanceGDGameLayerList) :jm_add_1 @l_RightGDGameLayer)
                (JR/invoke @l_RightGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_RightGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $instance = 3"><xsl:text>;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_FireX (volatile! nil) l_FireY (volatile! nil) l_Fire (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_FireGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width 128)
                (vreset! l_height 128)
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_FireX (JR/d2i @l_tempX))
                (vreset! l_FireY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :FireGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :FireGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Fire (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :FireGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :FIRE_OBJECT_NAME)))
                (JR/invoke @l_Fire :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_FireX @l_FireY 604)
                (JR/fset @l_Fire :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :FireGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_FireGDGameLayer (JR/invoke (JR/fget l_resources :FireGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :FIRE_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Fire @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_FireGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :FireGDGameLayerList) :jm_add_1 @l_FireGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :FireGDInstanceGDGameLayerList) :jm_add_1 @l_FireGDGameLayer)
                (JR/invoke @l_FireGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_FireGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $instance = 4"><xsl:text>;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_CountX (volatile! nil) l_CountY (volatile! nil) l_Count (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_CountGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width (JR/i32 (JR/invoke (JR/fget l_imageResources :CountRectangle) :jm_getWidth_0)))
                (vreset! l_height (JR/i32 (JR/invoke (JR/fget l_imageResources :CountRectangle) :jm_getHeight_0)))
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_CountX (JR/d2i @l_tempX))
                (vreset! l_CountY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Count (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :CountGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :COUNT_OBJECT_NAME)))
                (JR/invoke @l_Count :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_CountX @l_CountY </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_Count :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_CountGDGameLayer (JR/invoke (JR/fget l_resources :CountGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :COUNT_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Count @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_CountGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :CountGDGameLayerList) :jm_add_1 @l_CountGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :CountGDInstanceGDGameLayerList) :jm_add_1 @l_CountGDGameLayer)
                (JR/invoke @l_CountGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_CountGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $instance = 5"><xsl:text>;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_ScoreNUMX (volatile! nil) l_ScoreNUMY (volatile! nil) l_ScoreNUM (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_ScoreNUMGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width 89)
                (vreset! l_height 20)
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_ScoreNUMX (JR/d2i @l_tempX))
                (vreset! l_ScoreNUMY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_ScoreNUM (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :ScoreNUMGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :SCORENUM_OBJECT_NAME)))
                (JR/invoke @l_ScoreNUM :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_ScoreNUMX @l_ScoreNUMY </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_ScoreNUM :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_ScoreNUMGDGameLayer (JR/invoke (JR/fget l_resources :ScoreNUMGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :SCORENUM_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_ScoreNUM @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_ScoreNUMGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDGameLayerList) :jm_add_1 @l_ScoreNUMGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :ScoreNUMGDInstanceGDGameLayerList) :jm_add_1 @l_ScoreNUMGDGameLayer)
                (JR/invoke @l_ScoreNUMGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_ScoreNUMGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $instance = 6"><xsl:text>;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_ScoreTEXTX (volatile! nil) l_ScoreTEXTY (volatile! nil) l_ScoreTEXT (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_ScoreTEXTGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width (JR/i32 (JR/invoke (JR/fget l_imageResources :ScoreTEXTRectangle) :jm_getWidth_0)))
                (vreset! l_height (JR/i32 (JR/invoke (JR/fget l_imageResources :ScoreTEXTRectangle) :jm_getHeight_0)))
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_ScoreTEXTX (JR/d2i @l_tempX))
                (vreset! l_ScoreTEXTY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_ScoreTEXT (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :ScoreTEXTGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :SCORETEXT_OBJECT_NAME)))
                (JR/invoke @l_ScoreTEXT :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_ScoreTEXTX @l_ScoreTEXTY </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_ScoreTEXT :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_ScoreTEXTGDGameLayer (JR/invoke (JR/fget l_resources :ScoreTEXTGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :SCORETEXT_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_ScoreTEXT @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_ScoreTEXTGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDGameLayerList) :jm_add_1 @l_ScoreTEXTGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :ScoreTEXTGDInstanceGDGameLayerList) :jm_add_1 @l_ScoreTEXTGDGameLayer)
                (JR/invoke @l_ScoreTEXTGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_ScoreTEXTGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $instance = 7"><xsl:text>;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_BombTextNUMX (volatile! nil) l_BombTextNUMY (volatile! nil) l_BombTextNUM (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_BombTextNUMGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width (JR/i32 (JR/invoke (JR/fget l_imageResources :BombTextNUMRectangle) :jm_getWidth_0)))
                (vreset! l_height (JR/i32 (JR/invoke (JR/fget l_imageResources :BombTextNUMRectangle) :jm_getHeight_0)))
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_BombTextNUMX (JR/d2i @l_tempX))
                (vreset! l_BombTextNUMY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_BombTextNUM (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :BombTextNUMGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :BOMBTEXTNUM_OBJECT_NAME)))
                (JR/invoke @l_BombTextNUM :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_BombTextNUMX @l_BombTextNUMY </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_BombTextNUM :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_BombTextNUMGDGameLayer (JR/invoke (JR/fget l_resources :BombTextNUMGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :BOMBTEXTNUM_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_BombTextNUM @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_BombTextNUMGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDGameLayerList) :jm_add_1 @l_BombTextNUMGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :BombTextNUMGDInstanceGDGameLayerList) :jm_add_1 @l_BombTextNUMGDGameLayer)
                (JR/invoke @l_BombTextNUMGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_BombTextNUMGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 0 and $instance = 8"><xsl:text>;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_BackgroundX (volatile! nil) l_BackgroundY (volatile! nil) l_Background (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_BackgroundGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons 1.0)
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width 1000)
                (vreset! l_height 600)
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* (JR/f32 (unchecked-int (unchecked-negate (JR/c2i 35)))) @l_baseLayerScale))
                (vreset! l_tempY (* (JR/f32 (unchecked-int (unchecked-negate (JR/c2i 32)))) @l_baseLayerScale))
                (vreset! l_BackgroundX (JR/d2i @l_tempX))
                (vreset! l_BackgroundY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Background (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :BackgroundGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :BACKGROUND_OBJECT_NAME)))
                (JR/invoke @l_Background :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_BackgroundX @l_BackgroundY 0)
                (JR/fset @l_Background :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_BackgroundGDGameLayer (JR/invoke (JR/fget l_resources :BackgroundGDGameLayerFactory) :jm_create_6 0 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :BACKGROUND_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Background @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_BackgroundGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_add_1 @l_BackgroundGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDInstanceGDGameLayerList) :jm_add_1 @l_BackgroundGDGameLayer)
                (JR/invoke @l_BackgroundGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_BackgroundGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD0SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD0SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1 and $instance = 0"><xsl:text>;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=Title
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_TitleX (volatile! nil) l_TitleY (volatile! nil) l_Title (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_TitleGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width 339)
                (vreset! l_height 40)
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_TitleX (JR/d2i @l_tempX))
                (vreset! l_TitleY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Title (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :TitleGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :TITLE_OBJECT_NAME)))
                (JR/invoke @l_Title :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_TitleX @l_TitleY </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_Title :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_TitleGDGameLayer (JR/invoke (JR/fget l_resources :TitleGDGameLayerFactory) :jm_create_6 1 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :TITLE_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Title @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_TitleGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDGameLayerList) :jm_add_1 @l_TitleGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :TitleGDInstanceGDGameLayerList) :jm_add_1 @l_TitleGDGameLayer)
                (JR/invoke @l_TitleGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_TitleGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD1SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD1SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1 and $instance = 1"><xsl:text>;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=Title
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_Instruction2X (volatile! nil) l_Instruction2Y (volatile! nil) l_Instruction2 (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_Instruction2GDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width (JR/i32 (JR/invoke (JR/fget l_imageResources :Instruction2Rectangle) :jm_getWidth_0)))
                (vreset! l_height (JR/i32 (JR/invoke (JR/fget l_imageResources :Instruction2Rectangle) :jm_getHeight_0)))
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_Instruction2X (JR/d2i @l_tempX))
                (vreset! l_Instruction2Y (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Instruction2 (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :Instruction2GDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :INSTRUCTION2_OBJECT_NAME)))
                (JR/invoke @l_Instruction2 :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_Instruction2X @l_Instruction2Y </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_Instruction2 :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_Instruction2GDGameLayer (JR/invoke (JR/fget l_resources :Instruction2GDGameLayerFactory) :jm_create_6 1 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :INSTRUCTION2_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Instruction2 @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_Instruction2GDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDGameLayerList) :jm_add_1 @l_Instruction2GDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :Instruction2GDInstanceGDGameLayerList) :jm_add_1 @l_Instruction2GDGameLayer)
                (JR/invoke @l_Instruction2GDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_Instruction2GDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD1SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD1SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1 and $instance = 2"><xsl:text>;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=Title
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_BackgroundX (volatile! nil) l_BackgroundY (volatile! nil) l_Background (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_BackgroundGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width 1077)
                (vreset! l_height 557)
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* (JR/f32 (unchecked-int (unchecked-negate (JR/c2i 15)))) @l_baseLayerScale))
                (vreset! l_tempY (* (JR/f32 (unchecked-int (unchecked-negate (JR/c2i 14)))) @l_baseLayerScale))
                (vreset! l_BackgroundX (JR/d2i @l_tempX))
                (vreset! l_BackgroundY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Background (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :BackgroundGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :BACKGROUND_OBJECT_NAME)))
                (JR/invoke @l_Background :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_BackgroundX @l_BackgroundY 197)
                (JR/fset @l_Background :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_BackgroundGDGameLayer (JR/invoke (JR/fget l_resources :BackgroundGDGameLayerFactory) :jm_create_6 1 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :BACKGROUND_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Background @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_BackgroundGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDGameLayerList) :jm_add_1 @l_BackgroundGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :BackgroundGDInstanceGDGameLayerList) :jm_add_1 @l_BackgroundGDGameLayer)
                (JR/invoke @l_BackgroundGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_BackgroundGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD1SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD1SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1 and $instance = 3"><xsl:text>;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=Title
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_Instruction1X (volatile! nil) l_Instruction1Y (volatile! nil) l_Instruction1 (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_Instruction1GDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width (JR/i32 (JR/invoke (JR/fget l_imageResources :Instruction1Rectangle) :jm_getWidth_0)))
                (vreset! l_height (JR/i32 (JR/invoke (JR/fget l_imageResources :Instruction1Rectangle) :jm_getHeight_0)))
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_Instruction1X (JR/d2i @l_tempX))
                (vreset! l_Instruction1Y (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Instruction1 (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :Instruction1GDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :INSTRUCTION1_OBJECT_NAME)))
                (JR/invoke @l_Instruction1 :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_Instruction1X @l_Instruction1Y </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_Instruction1 :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_Instruction1GDGameLayer (JR/invoke (JR/fget l_resources :Instruction1GDGameLayerFactory) :jm_create_6 1 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :INSTRUCTION1_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Instruction1 @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_Instruction1GDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDGameLayerList) :jm_add_1 @l_Instruction1GDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1GDInstanceGDGameLayerList) :jm_add_1 @l_Instruction1GDGameLayer)
                (JR/invoke @l_Instruction1GDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_Instruction1GDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD1SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD1SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1 and $instance = 4"><xsl:text>;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;CreateInstance name=Title
(ns GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)

(JR/register 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance nil '[])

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
    (JR/fset this :globals (JR/scall 'GD1SpecialAnimationGlobals :jm_getInstance_0))
    (JR/fset this :gdObjectsFactory (JR/scall 'GD1GDObjectsFactory :jm_getInstance_0))
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (if (JR/eq (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_set_instance (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jnew_0))))
        (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance)] (jinit_0 o) o))

    
(defn jm_init_2 [this p_imageResources p_resources]
  (let [ l_imageResources p_imageResources l_resources p_resources l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_baseLayerScale (volatile! nil) l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_customScale (volatile! nil) l_tempX (volatile! nil) l_tempY (volatile! nil) l_Instruction1bX (volatile! nil) l_Instruction1bY (volatile! nil) l_Instruction1b (volatile! nil) l_index (volatile! nil) l_stringBuilder (volatile! nil) l_Instruction1bGDGameLayer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
            (vreset! l_scaleLayout 1)
            (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
            (vreset! l_baseLayerScale @l_scale)
            (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
            (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
            (if true
                (do
                (vreset! l_width (JR/i32 (JR/invoke (JR/fget l_imageResources :Instruction1bRectangle) :jm_getWidth_0)))
                (vreset! l_height (JR/i32 (JR/invoke (JR/fget l_imageResources :Instruction1bRectangle) :jm_getHeight_0)))
                (vreset! l_customScale 1.0)
                (vreset! l_tempX (* </xsl:text><xsl:value-of select="format-number($item/x,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_tempY (* </xsl:text><xsl:value-of select="format-number($item/y,'0.0###')"/><xsl:text> @l_baseLayerScale))
                (vreset! l_Instruction1bX (JR/d2i @l_tempX))
                (vreset! l_Instruction1bY (JR/d2i @l_tempY))
                (if (JR/eq (JR/fget (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :objectArray) (JR/fget (JR/fget this :nullUtil) :NULL_OBJECT_ARRAY))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :jm_ensureCapacity_1 1)))
                (vreset! l_Instruction1b (JR/invoke (JR/fget (JR/fget this :gdObjectsFactory) :Instruction1bGDObjectFactory) :jm_get_3 @l_width @l_height (JR/fget (JR/fget this :globals) :INSTRUCTION1B_OBJECT_NAME)))
                (JR/invoke @l_Instruction1b :jm_set_4 (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING) @l_Instruction1bX @l_Instruction1bY </xsl:text><xsl:value-of select="200 + $item/zOrder"/><xsl:text>)
                (JR/fset @l_Instruction1b :customScale @l_customScale)
                (vreset! l_index (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :jm_size_0))
                (vreset! l_stringBuilder (StringMaker/jnew_0))
                (vreset! l_Instruction1bGDGameLayer (JR/invoke (JR/fget l_resources :Instruction1bGDGameLayerFactory) :jm_create_6 1 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :globals) :INSTRUCTION1B_OBJECT_NAME)) :jm_append_1 (JR/fget (JR/scall 'CommonSeps :jm_getInstance_0) :UNDERSCORE)) :jm_appendint_1 @l_index)) @l_Instruction1b @l_scale @l_scale (JR/sget 'GDConditionWithGroupActions "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")))
                (JR/invoke @l_Instruction1bGDGameLayer :jm_setAllBinaryGameLayerManager_1 @l_allBinaryGameLayerManager)
                (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDGameLayerList) :jm_add_1 @l_Instruction1bGDGameLayer)
                (JR/invoke (JR/fget (JR/fget this :globals) :Instruction1bGDInstanceGDGameLayerList) :jm_add_1 @l_Instruction1bGDGameLayer)
                (JR/invoke @l_Instruction1bGDGameLayer :jm_updateGDObject_1 (JR/fget (JR/fget (JR/fget this :gdUtil) :globalsGameTickTimeDelayHelper) :timeDelta))
                (JR/invoke @l_allBinaryGameLayerManager :jm_insert_1 @l_Instruction1bGDGameLayer))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))
(JR/signature 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance :jm_init_2 "Lorg/allbinary/game/canvas/GD1SpecialAnimationImageResources;Lorg/allbinary/game/canvas/GD1SpecialAnimationGDResources;" 'jm_init_2)



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
