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

(ns GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)

(JR/register 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory 'BaseResourceAnimationInterfaceFactoryInterfaceFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :specialAnimationResources nil)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :halfScale 0.0)
  (JR/fdefault this :scaleTouchButtons 0.0)
  (JR/fdefault this :animationScale 0)
  (JR/fdefault this :NaN 0)
  (JR/fdefault this :angleIncrement 0)
  (JR/fdefault this :sequenceArray nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :specialAnimationResources (JR/scall 'GD0SpecialAnimationResources :jm_getInstance_0))
    (JR/fset this :scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
    (JR/fset this :halfScale (/ (double (JR/fget this :scale)) 2.0))
    (JR/fset this :scaleTouchButtons 1.0)
    (JR/fset this :animationScale 1)
    (JR/fset this :NaN 0)
    (JR/fset this :angleIncrement 1)
    (JR/fset this :sequenceArray (JR/afrom "INT" 1 [(unchecked-int (unchecked-negate (JR/c2i 1)))]))
  this)

    
(defn jinit_0 [this]
  (let []
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory/jinit_4 this "Game Image Animations" (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0) (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0) (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0)) (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)] (jinit_0 o) o))

    
(defn jm_init_1 [this p_level]
  (let [ l_level p_level]
        (JR/invoke this :jm_init_2 (JR/scall 'ImageCacheFactory :jm_getInstance_0) l_level)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_1 "I" 'jm_init_1)

    
(defn jm_init_2 [this p_imageCache p_level]
  (let [ l_imageCache p_imageCache l_level p_level l_gameTickDisplayInfoSingleton (volatile! nil) l_e (volatile! nil)](JR/method
        (if (JR/invoke this :jm_isInitialized_0)
            (do
            (JR/jreturn)))
        (try (do
            (vreset! l_gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addInvader1SpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addInvader2SpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addInvader3SpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addShipSpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addBackgroundSpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addBulletSpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addLeftSpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addRightSpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addFireSpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addScoreTEXTTextObjectAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addScoreNUMTextObjectAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addUFOSpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addBombSpriteAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addCountTextObjectAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addBombTextNUMTextObjectAnimations_1 this l_imageCache)
            (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addBaseSpriteAnimations_1 this l_imageCache)
            (JR/invoke (GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_3 (JR/invoke this :jm_getHashtable_0) (JR/invoke this :jm_getRectangleHashtable_0) (JR/invoke this :jm_getRectangleArrayOfArraysHashtable_0)) :jm_init_1 (unchecked-int (unchecked-negate (JR/c2i 1)))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_init_1 l_level))))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_2 "Lorg/allbinary/image/ImageCache;I" 'jm_init_2)

    
(defn jm_addInvader1SpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_Invader1ImageArray (volatile! nil) l_Invader1AnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Invader1LayerInfo (volatile! nil)]
        (vreset! l_Invader1ImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :INVADER1_IMAGE_ARRAY_NAME)))
        (if (nil? @l_Invader1ImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "Invader1ImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "Invader1ImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_Invader1AnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 0 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_Invader1ImageArray 0) (JR/invoke (JR/aget* @l_Invader1ImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_Invader1ImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 (unchecked-int (unchecked-negate (JR/c2i 1))) 1000) true))]))
        (vreset! l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER1_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Invader1AnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER1_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_Invader1LayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (JR/invoke (JR/aget* @l_Invader1ImageArray 0) :jm_getHeight_0) (JR/invoke (JR/aget* @l_Invader1ImageArray 0) :jm_getHeight_0)))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER1_RECTANGLE_NAME) @l_Invader1LayerInfo)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addInvader1SpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addInvader1SpriteAnimations_1)

    
(defn jm_addInvader2SpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_Invader2ImageArray (volatile! nil) l_Invader2AnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Invader2LayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_hackScale (volatile! nil) l_Invader21CollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_Invader2ImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :INVADER2_IMAGE_ARRAY_NAME)))
        (if (nil? @l_Invader2ImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "Invader2ImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "Invader2ImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_Invader2AnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 1 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_Invader2ImageArray 0) (JR/invoke (JR/aget* @l_Invader2ImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_Invader2ImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER2_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Invader2AnimationInterfaceFactoryInterfaceArray))</xsl:text>
<xsl:text>
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER2_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_Invader2LayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (JR/invoke (JR/aget* @l_Invader2ImageArray 0) :jm_getHeight_0) (JR/invoke (JR/aget* @l_Invader2ImageArray 0) :jm_getHeight_0)))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER2_RECTANGLE_NAME) @l_Invader2LayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_hackScale (JR/fget this :scale))
        (vreset! l_Invader21CollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* 0.0 @l_hackScale)) (JR/d2i (* 0.0 @l_hackScale))) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 48 0))) @l_hackScale)) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 48 0))) @l_hackScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_Invader21CollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER2_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addInvader2SpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addInvader2SpriteAnimations_1)

    
(defn jm_addInvader3SpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_Invader3ImageArray (volatile! nil) l_Invader3AnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Invader3LayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_hackScale (volatile! nil) l_Invader31CollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_Invader3ImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :INVADER3_IMAGE_ARRAY_NAME)))
        (if (nil? @l_Invader3ImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "Invader3ImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "Invader3ImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_Invader3AnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 2 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_Invader3ImageArray 0) (JR/invoke (JR/aget* @l_Invader3ImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_Invader3ImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER3_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Invader3AnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER3_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_Invader3LayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (JR/invoke (JR/aget* @l_Invader3ImageArray 0) :jm_getHeight_0) (JR/invoke (JR/aget* @l_Invader3ImageArray 0) :jm_getHeight_0)))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER3_RECTANGLE_NAME) @l_Invader3LayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_hackScale (JR/fget this :scale))
        (vreset! l_Invader31CollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* 0.0 @l_hackScale)) (JR/d2i (* 0.0 @l_hackScale))) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 48 0))) @l_hackScale)) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 48 0))) @l_hackScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_Invader31CollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :INVADER3_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addInvader3SpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addInvader3SpriteAnimations_1)

    
(defn jm_addShipSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_ShipImageArray (volatile! nil) l_ShipAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_ShipProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_ShipLayerInfo (volatile! nil)]
        (vreset! l_ShipImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :SHIP_IMAGE_ARRAY_NAME)))
        (if (nil? @l_ShipImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "ShipImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "ShipImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_ShipAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 3 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_ShipImageArray 0) (JR/invoke (JR/aget* @l_ShipImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_ShipImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_ShipProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :SHIP_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_ShipAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :SHIP_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_ShipProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_ShipLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (JR/invoke (JR/aget* @l_ShipImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_ShipImageArray 0) :jm_getHeight_0)))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :SHIP_RECTANGLE_NAME) @l_ShipLayerInfo)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addShipSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addShipSpriteAnimations_1)

    
(defn jm_addBackgroundSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_BackgroundImageArray (volatile! nil) l_BackgroundAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BackgroundLayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_autoScale (volatile! nil) l_newX (volatile! nil) l_newY (volatile! nil) l_BackgroundRotationCollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_BackgroundImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_IMAGE_ARRAY_NAME)))
        (if (nil? @l_BackgroundImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "BackgroundImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "BackgroundImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_BackgroundAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(let [ jthis (JR/anon 'LazyImageRotationAnimationFactory this {
            :jm_setInitialScale_1 (fn [jthis p_scaleProperties] (let [ l_scaleProperties p_scaleProperties l_scaleProperties1 (volatile! nil)]
                (vreset! l_scaleProperties1 (ScaleProperties/jnew_0))
                (JR/fset @l_scaleProperties1 :shouldScale (JR/fget l_scaleProperties :shouldScale))
                (JR/fset @l_scaleProperties1 :scaleX (JR/div (* (JR/fget l_scaleProperties :scaleX) 116) 100))
                (JR/fset @l_scaleProperties1 :scaleY (JR/div (* (JR/fget l_scaleProperties :scaleY) 116) 100))
                (JR/fset @l_scaleProperties1 :scaleWidth (JR/div (* (JR/fget l_scaleProperties :scaleWidth) 116) 100))
                (JR/fset @l_scaleProperties1 :scaleHeight (JR/div (* (JR/fget l_scaleProperties :scaleHeight) 116) 100))
                (JR/invoke-super 'LazyImageRotationAnimationFactory jthis :jm_setInitialScale_1 @l_scaleProperties1)))} [1 4 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_BackgroundImageArray 0) (JR/invoke (JR/aget* @l_BackgroundImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_BackgroundImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true)])] jthis)]))</xsl:text>
<xsl:text>
        (vreset! l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BackgroundAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_BackgroundLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) 1000 600))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_RECTANGLE_NAME) @l_BackgroundLayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_autoScale 1.0)
        (vreset! l_newX (JR/div (- (* (JR/invoke @l_BackgroundLayerInfo :jm_getWidth_0) 1.44) (JR/invoke @l_BackgroundLayerInfo :jm_getWidth_0)) 2))
        (vreset! l_newY (JR/div (- (* (JR/invoke @l_BackgroundLayerInfo :jm_getHeight_0) 1.44) (JR/invoke @l_BackgroundLayerInfo :jm_getHeight_0)) 2))
        (vreset! l_BackgroundRotationCollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* (* @l_newX 3.0) @l_autoScale)) (JR/d2i (* (* @l_newY 3.0) @l_autoScale))) (JR/i32 (* (* (JR/invoke @l_BackgroundLayerInfo :jm_getWidth_0) 3) @l_autoScale)) (JR/i32 (* (* (JR/invoke @l_BackgroundLayerInfo :jm_getHeight_0) 3) @l_autoScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_BackgroundRotationCollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addBackgroundSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addBackgroundSpriteAnimations_1)

    
(defn jm_addBulletSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_BulletImageArray (volatile! nil) l_BulletAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BulletProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BulletLayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_hackScale (volatile! nil) l_Bullet1CollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_BulletImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :BULLET_IMAGE_ARRAY_NAME)))
        (if (nil? @l_BulletImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "BulletImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "BulletImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_BulletAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 5 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_BulletImageArray 0) (JR/invoke (JR/aget* @l_BulletImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_BulletImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_BulletProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BULLET_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BulletAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BULLET_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BulletProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_BulletLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (JR/invoke (JR/aget* @l_BulletImageArray 0) :jm_getHeight_0) (JR/invoke (JR/aget* @l_BulletImageArray 0) :jm_getHeight_0)))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :BULLET_RECTANGLE_NAME) @l_BulletLayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_hackScale (JR/fget this :scale))
        (vreset! l_Bullet1CollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* 0.0 @l_hackScale)) (JR/d2i (* 0.0 @l_hackScale))) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 8 0))) @l_hackScale)) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 8 0))) @l_hackScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_Bullet1CollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :BULLET_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addBulletSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addBulletSpriteAnimations_1)

    
(defn jm_addLeftSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_LeftImageArray (volatile! nil) l_LeftAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_LeftProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_LeftLayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_autoScale (volatile! nil) l_newX (volatile! nil) l_newY (volatile! nil) l_LeftRotationCollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_LeftImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :LEFT_IMAGE_ARRAY_NAME)))
        (if (nil? @l_LeftImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "LeftImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "LeftImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_LeftAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 6 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_LeftImageArray 0) (JR/invoke (JR/aget* @l_LeftImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_LeftImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_LeftProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :LEFT_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_LeftAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :LEFT_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_LeftProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_LeftLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) 128 128))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :LEFT_RECTANGLE_NAME) @l_LeftLayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_autoScale 1.0)
        (vreset! l_newX (JR/div (- (* (JR/invoke @l_LeftLayerInfo :jm_getWidth_0) 1.44) (JR/invoke @l_LeftLayerInfo :jm_getWidth_0)) 2))
        (vreset! l_newY (JR/div (- (* (JR/invoke @l_LeftLayerInfo :jm_getHeight_0) 1.44) (JR/invoke @l_LeftLayerInfo :jm_getHeight_0)) 2))
        (vreset! l_LeftRotationCollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* (* @l_newX 3.0) @l_autoScale)) (JR/d2i (* (* @l_newY 3.0) @l_autoScale))) (JR/i32 (* (* (JR/invoke @l_LeftLayerInfo :jm_getWidth_0) 3) @l_autoScale)) (JR/i32 (* (* (JR/invoke @l_LeftLayerInfo :jm_getHeight_0) 3) @l_autoScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_LeftRotationCollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :LEFT_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addLeftSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addLeftSpriteAnimations_1)

    
(defn jm_addRightSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_RightImageArray (volatile! nil) l_RightAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_RightProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_RightLayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_hackScale (volatile! nil) l_Right1CollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_RightImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :RIGHT_IMAGE_ARRAY_NAME)))</xsl:text>
<xsl:text>
        (if (nil? @l_RightImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "RightImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "RightImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_RightAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 7 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_RightImageArray 0) (JR/invoke (JR/aget* @l_RightImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_RightImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_RightProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :RIGHT_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_RightAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :RIGHT_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_RightProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_RightLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) 128 128))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :RIGHT_RECTANGLE_NAME) @l_RightLayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_hackScale (JR/fget this :scale))
        (vreset! l_Right1CollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* 0.0 @l_hackScale)) (JR/d2i (* 0.0 @l_hackScale))) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 512 0))) @l_hackScale)) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 512 0))) @l_hackScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_Right1CollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :RIGHT_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addRightSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addRightSpriteAnimations_1)

    
(defn jm_addFireSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_FireImageArray (volatile! nil) l_FireAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_FireProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_FireLayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_autoScale (volatile! nil) l_newX (volatile! nil) l_newY (volatile! nil) l_FireRotationCollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_FireImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :FIRE_IMAGE_ARRAY_NAME)))
        (if (nil? @l_FireImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "FireImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "FireImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_FireAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 8 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_FireImageArray 0) (JR/invoke (JR/aget* @l_FireImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_FireImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_FireProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :FIRE_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_FireAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :FIRE_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_FireProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_FireLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) 128 128))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :FIRE_RECTANGLE_NAME) @l_FireLayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_autoScale 1.0)
        (vreset! l_newX (JR/div (- (* (JR/invoke @l_FireLayerInfo :jm_getWidth_0) 1.44) (JR/invoke @l_FireLayerInfo :jm_getWidth_0)) 2))
        (vreset! l_newY (JR/div (- (* (JR/invoke @l_FireLayerInfo :jm_getHeight_0) 1.44) (JR/invoke @l_FireLayerInfo :jm_getHeight_0)) 2))
        (vreset! l_FireRotationCollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* (* @l_newX 3.0) @l_autoScale)) (JR/d2i (* (* @l_newY 3.0) @l_autoScale))) (JR/i32 (* (* (JR/invoke @l_FireLayerInfo :jm_getWidth_0) 3) @l_autoScale)) (JR/i32 (* (* (JR/invoke @l_FireLayerInfo :jm_getHeight_0) 3) @l_autoScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_FireRotationCollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :FIRE_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addFireSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addFireSpriteAnimations_1)

    
(defn jm_addScoreTEXTTextObjectAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_ScoreTEXTTextAnimationSize (volatile! nil) l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_ScoreTEXTLayerInfo (volatile! nil)]
        (vreset! l_ScoreTEXTTextAnimationSize (JR/idiv (unchecked-int (unchecked-multiply 20 3)) 2))
        (vreset! l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(CustomTextAnimationFactory/jnew_3 "SCORE:" @l_ScoreTEXTTextAnimationSize (JR/scall 'AnimationBehaviorFactory :jm_getInstance_0))]))
        (vreset! l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :SCORETEXT_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :SCORETEXT_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_ScoreTEXTLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (unchecked-int (unchecked-multiply @l_ScoreTEXTTextAnimationSize (unchecked-int (unchecked-subtract 12 1)))) @l_ScoreTEXTTextAnimationSize))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :SCORETEXT_RECTANGLE_NAME) @l_ScoreTEXTLayerInfo)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addScoreTEXTTextObjectAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addScoreTEXTTextObjectAnimations_1)

    
(defn jm_addScoreNUMTextObjectAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_ScoreNUMTextAnimationSize (volatile! nil) l_ScoreNUMAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_ScoreNUMLayerInfo (volatile! nil)]
        (vreset! l_ScoreNUMTextAnimationSize (JR/idiv (unchecked-int (unchecked-multiply 20 3)) 2))
        (vreset! l_ScoreNUMAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(CustomTextAnimationFactory/jnew_3 "00000" @l_ScoreNUMTextAnimationSize (JR/scall 'AnimationBehaviorFactory :jm_getInstance_0))]))
        (vreset! l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :SCORENUM_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_ScoreNUMAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :SCORENUM_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_ScoreNUMLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (unchecked-int (unchecked-multiply @l_ScoreNUMTextAnimationSize (unchecked-int (unchecked-subtract 12 1)))) @l_ScoreNUMTextAnimationSize))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :SCORENUM_RECTANGLE_NAME) @l_ScoreNUMLayerInfo)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addScoreNUMTextObjectAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addScoreNUMTextObjectAnimations_1)</xsl:text>
<xsl:text>

    
(defn jm_addUFOSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_UFOImageArray (volatile! nil) l_UFOAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_UFOProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_UFOLayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_hackScale (volatile! nil) l_UFO1CollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_UFOImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :UFO_IMAGE_ARRAY_NAME)))
        (if (nil? @l_UFOImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "UFOImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "UFOImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_UFOAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 11 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_UFOImageArray 0) (JR/invoke (JR/aget* @l_UFOImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_UFOImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_UFOProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :UFO_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_UFOAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :UFO_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_UFOProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_UFOLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (JR/invoke (JR/aget* @l_UFOImageArray 0) :jm_getHeight_0) (JR/invoke (JR/aget* @l_UFOImageArray 0) :jm_getHeight_0)))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :UFO_RECTANGLE_NAME) @l_UFOLayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_hackScale (JR/fget this :scale))
        (vreset! l_UFO1CollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* 0.0 @l_hackScale)) (JR/d2i (* 0.0 @l_hackScale))) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 64 0))) @l_hackScale)) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 64 0))) @l_hackScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_UFO1CollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :UFO_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addUFOSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addUFOSpriteAnimations_1)

    
(defn jm_addBombSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_BombImageArray (volatile! nil) l_BombAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BombProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BombLayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_hackScale (volatile! nil) l_Bomb1CollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_BombImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :BOMB_IMAGE_ARRAY_NAME)))
        (if (nil? @l_BombImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "BombImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "BombImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_BombAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 12 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_BombImageArray 0) (JR/invoke (JR/aget* @l_BombImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_BombImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_BombProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BOMB_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BombAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BOMB_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BombProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_BombLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (JR/invoke (JR/aget* @l_BombImageArray 0) :jm_getHeight_0) (JR/invoke (JR/aget* @l_BombImageArray 0) :jm_getHeight_0)))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :BOMB_RECTANGLE_NAME) @l_BombLayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_hackScale (JR/fget this :scale))
        (vreset! l_Bomb1CollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* 0.0 @l_hackScale)) (JR/d2i (* 0.0 @l_hackScale))) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 16 0))) @l_hackScale)) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 16 0))) @l_hackScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_Bomb1CollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :BOMB_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addBombSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addBombSpriteAnimations_1)

    
(defn jm_addCountTextObjectAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_CountTextAnimationSize (volatile! nil) l_CountAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_CountProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_CountLayerInfo (volatile! nil)]
        (vreset! l_CountTextAnimationSize (JR/idiv (unchecked-int (unchecked-multiply 20 3)) 2))
        (vreset! l_CountAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(CustomTextAnimationFactory/jnew_3 "24" @l_CountTextAnimationSize (JR/scall 'AnimationBehaviorFactory :jm_getInstance_0))]))
        (vreset! l_CountProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :COUNT_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_CountAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :COUNT_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_CountProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_CountLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (unchecked-int (unchecked-multiply @l_CountTextAnimationSize (unchecked-int (unchecked-subtract 12 1)))) @l_CountTextAnimationSize))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :COUNT_RECTANGLE_NAME) @l_CountLayerInfo)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addCountTextObjectAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addCountTextObjectAnimations_1)

    
(defn jm_addBombTextNUMTextObjectAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_BombTextNUMTextAnimationSize (volatile! nil) l_BombTextNUMAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BombTextNUMLayerInfo (volatile! nil)]
        (vreset! l_BombTextNUMTextAnimationSize (JR/idiv (unchecked-int (unchecked-multiply 20 3)) 2))
        (vreset! l_BombTextNUMAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(CustomTextAnimationFactory/jnew_3 "Text" @l_BombTextNUMTextAnimationSize (JR/scall 'AnimationBehaviorFactory :jm_getInstance_0))]))
        (vreset! l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BOMBTEXTNUM_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BombTextNUMAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_BombTextNUMLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (unchecked-int (unchecked-multiply @l_BombTextNUMTextAnimationSize (unchecked-int (unchecked-subtract 12 1)))) @l_BombTextNUMTextAnimationSize))</xsl:text>
<xsl:text>
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :BOMBTEXTNUM_RECTANGLE_NAME) @l_BombTextNUMLayerInfo)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addBombTextNUMTextObjectAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addBombTextNUMTextObjectAnimations_1)

    
(defn jm_addBaseSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_BaseImageArray (volatile! nil) l_BaseAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BaseProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BaseLayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_hackScale (volatile! nil) l_Base1CollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_BaseImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :BASE_IMAGE_ARRAY_NAME)))
        (if (nil? @l_BaseImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "BaseImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "BaseImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_BaseAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(LazyImageRotationAnimationFactory/jnew_3 1 15 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_BaseImageArray 0) (JR/invoke (JR/aget* @l_BaseImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_BaseImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true))]))
        (vreset! l_BaseProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BASE_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BaseAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BASE_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BaseProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_BaseLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (JR/invoke (JR/aget* @l_BaseImageArray 0) :jm_getHeight_0) (JR/invoke (JR/aget* @l_BaseImageArray 0) :jm_getHeight_0)))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :BASE_RECTANGLE_NAME) @l_BaseLayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_hackScale (JR/fget this :scale))
        (vreset! l_Base1CollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* 0.0 @l_hackScale)) (JR/d2i (* 0.0 @l_hackScale))) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 5 0))) @l_hackScale)) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 8 0))) @l_hackScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_Base1CollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :BASE_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addBaseSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addBaseSpriteAnimations_1)

    
(defn jm_isLoadingLevel_1 [this p_level]
  (let [ l_level p_level]
        (if (JR/eq l_level (JR/invoke (JR/fget (JR/scall 'ResourceLoadingLevelFactory :jm_getInstance_0) :LOAD_GAME) :jm_getLevel_0))
            (do
            true)
            (do
            (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_isLoadingLevel_1 l_level)))))
(JR/signature 'GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_isLoadingLevel_1 "I" 'jm_isLoadingLevel_1)

    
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
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(ns GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)

(JR/register 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory 'BaseResourceAnimationInterfaceFactoryInterfaceFactory '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :pointFactory nil)
  (JR/fdefault this :specialAnimationResources nil)
  (JR/fdefault this :scale 0.0)
  (JR/fdefault this :halfScale 0.0)
  (JR/fdefault this :scaleTouchButtons 0.0)
  (JR/fdefault this :animationScale 0)
  (JR/fdefault this :NaN 0)
  (JR/fdefault this :angleIncrement 0)
  (JR/fdefault this :sequenceArray nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
    (JR/fset this :specialAnimationResources (JR/scall 'GD1SpecialAnimationResources :jm_getInstance_0))
    (JR/fset this :scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
    (JR/fset this :halfScale (/ (double (JR/fget this :scale)) 2.0))
    (JR/fset this :scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
    (JR/fset this :animationScale 1)
    (JR/fset this :NaN 0)
    (JR/fset this :angleIncrement 1)
    (JR/fset this :sequenceArray (JR/afrom "INT" 1 [(unchecked-int (unchecked-negate (JR/c2i 1)))]))
  this)

    
(defn jinit_0 [this]
  (let []
        (BaseResourceAnimationInterfaceFactoryInterfaceFactory/jinit_4 this "Game Image Animations" (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0) (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0) (JR/invoke (JR/scall 'StdUtil :jm_getInstance_0) :jm_createHashtable_0)) (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)] (jinit_0 o) o))

    
(defn jm_init_1 [this p_level]
  (let [ l_level p_level]
        (JR/invoke this :jm_init_2 (JR/scall 'ImageCacheFactory :jm_getInstance_0) l_level)))
(JR/signature 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_1 "I" 'jm_init_1)

    
(defn jm_init_2 [this p_imageCache p_level]
  (let [ l_imageCache p_imageCache l_level p_level l_gameTickDisplayInfoSingleton (volatile! nil) l_e (volatile! nil)](JR/method
        (if (JR/invoke this :jm_isInitialized_0)
            (do
            (JR/jreturn)))
        (try (do
            (vreset! l_gameTickDisplayInfoSingleton (JR/scall 'GameTickDisplayInfoSingleton :jm_getInstance_0))
            (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addBackgroundSpriteAnimations_1 this l_imageCache)
            (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addTitleTextObjectAnimations_1 this l_imageCache)
            (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addInstruction1TextObjectAnimations_1 this l_imageCache)
            (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addInstruction2TextObjectAnimations_1 this l_imageCache)
            (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jm_addInstruction1bTextObjectAnimations_1 this l_imageCache)
            (JR/invoke (GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_3 (JR/invoke this :jm_getHashtable_0) (JR/invoke this :jm_getRectangleHashtable_0) (JR/invoke this :jm_getRectangleArrayOfArraysHashtable_0)) :jm_init_1 (unchecked-int (unchecked-negate (JR/c2i 1)))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))
        (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_init_1 l_level))))
(JR/signature 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_init_2 "Lorg/allbinary/image/ImageCache;I" 'jm_init_2)

    
(defn jm_addBackgroundSpriteAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_BackgroundImageArray (volatile! nil) l_BackgroundAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_BackgroundLayerInfo (volatile! nil) l_rectangleArrayOfArrays (volatile! nil) l_hackScale (volatile! nil) l_Background1CollisionMask (volatile! nil) l_index (volatile! nil) l_index2 (volatile! nil)]
        (vreset! l_BackgroundImageArray (JR/invoke (JR/invoke l_imageCache :jm_getHashtableP_0) :jm_get_1 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_IMAGE_ARRAY_NAME)))
        (if (nil? @l_BackgroundImageArray)
            (do
            (JR/jthrow (JR/jvm-new java.lang.Exception "BackgroundImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 "BackgroundImageArray found" this (JR/fget (JR/fget this :commonStrings) :INIT))))
        (vreset! l_BackgroundAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(let [ jthis (JR/anon 'LazyImageRotationAnimationFactory this {
            :jm_setInitialScale_1 (fn [jthis p_scaleProperties] (let [ l_scaleProperties p_scaleProperties l_scaleProperties1 (volatile! nil)]
                (vreset! l_scaleProperties1 (ScaleProperties/jnew_0))
                (JR/fset @l_scaleProperties1 :shouldScale (JR/fget l_scaleProperties :shouldScale))
                (JR/fset @l_scaleProperties1 :scaleX (JR/div (* (JR/fget l_scaleProperties :scaleX) 116) 100))
                (JR/fset @l_scaleProperties1 :scaleY (JR/div (* (JR/fget l_scaleProperties :scaleY) 116) 100))
                (JR/fset @l_scaleProperties1 :scaleWidth (JR/div (* (JR/fget l_scaleProperties :scaleWidth) 116) 100))
                (JR/fset @l_scaleProperties1 :scaleHeight (JR/div (* (JR/fget l_scaleProperties :scaleHeight) 116) 100))
                (JR/invoke-super 'LazyImageRotationAnimationFactory jthis :jm_setInitialScale_1 @l_scaleProperties1)))} [2 0 (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (JR/aget* @l_BackgroundImageArray 0) (JR/invoke (JR/aget* @l_BackgroundImageArray 0) :jm_getWidth_0) (JR/invoke (JR/aget* @l_BackgroundImageArray 0) :jm_getHeight_0) (JR/fget this :angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 1 1000) true)])] jthis)]))
        (vreset! l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BackgroundAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_BackgroundLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) 1077 557))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_RECTANGLE_NAME) @l_BackgroundLayerInfo)
        (vreset! l_rectangleArrayOfArrays (JR/anew "Object" 2 1 360))
        (vreset! l_hackScale (JR/fget this :scale))
        (vreset! l_Background1CollisionMask (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 (JR/d2i (* 0.0 @l_hackScale)) (JR/d2i (* 0.0 @l_hackScale))) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 2250 0))) @l_hackScale)) (JR/d2i (* (JR/f32 (unchecked-int (unchecked-subtract 1500 0))) @l_hackScale))))
        (do (vreset! l_index2 0)
            (JR/jfor false false (&lt; @l_index2 1) (do (JR/vinc l_index2 1 :int false))
            (do (vreset! l_index 0)
                (JR/jfor false false (&lt; @l_index 360) (do (JR/vinc l_index 1 :int false))
                (JR/aset* (JR/aget* @l_rectangleArrayOfArrays @l_index2) @l_index @l_Background1CollisionMask)))))
        (JR/invoke this :jm_addRectangleArrayOfArrays_2 (JR/fget (JR/fget this :specialAnimationResources) :BACKGROUND_ANIMATION_NAME) @l_rectangleArrayOfArrays)))
(JR/signature 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addBackgroundSpriteAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addBackgroundSpriteAnimations_1)

    
(defn jm_addTitleTextObjectAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_TitleTextAnimationSize (volatile! nil) l_TitleAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_TitleProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_TitleLayerInfo (volatile! nil)]
        (vreset! l_TitleTextAnimationSize (JR/idiv (unchecked-int (unchecked-multiply 34 3)) 2))
        (vreset! l_TitleAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(CustomTextAnimationFactory/jnew_3 "Mini Space Invaders" @l_TitleTextAnimationSize (JR/scall 'AnimationBehaviorFactory :jm_getInstance_0))]))
        (vreset! l_TitleProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :TITLE_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_TitleAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :TITLE_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_TitleProceduralAnimationInterfaceFactoryInterfaceArray))</xsl:text>
<xsl:text>
        (vreset! l_TitleLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (unchecked-int (unchecked-multiply @l_TitleTextAnimationSize (unchecked-int (unchecked-subtract 12 1)))) @l_TitleTextAnimationSize))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :TITLE_RECTANGLE_NAME) @l_TitleLayerInfo)))
(JR/signature 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addTitleTextObjectAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addTitleTextObjectAnimations_1)

    
(defn jm_addInstruction1TextObjectAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_Instruction1TextAnimationSize (volatile! nil) l_Instruction1AnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Instruction1LayerInfo (volatile! nil)]
        (vreset! l_Instruction1TextAnimationSize (JR/idiv (unchecked-int (unchecked-multiply 20 3)) 2))
        (vreset! l_Instruction1AnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(CustomTextAnimationFactory/jnew_3 "Desktop - Left, Right to move base, Ctrl or Space to Fire. " @l_Instruction1TextAnimationSize (JR/scall 'AnimationBehaviorFactory :jm_getInstance_0))]))
        (vreset! l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INSTRUCTION1_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Instruction1AnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INSTRUCTION1_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_Instruction1LayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (unchecked-int (unchecked-multiply @l_Instruction1TextAnimationSize (unchecked-int (unchecked-subtract 12 1)))) @l_Instruction1TextAnimationSize))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :INSTRUCTION1_RECTANGLE_NAME) @l_Instruction1LayerInfo)))
(JR/signature 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addInstruction1TextObjectAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addInstruction1TextObjectAnimations_1)

    
(defn jm_addInstruction2TextObjectAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_Instruction2TextAnimationSize (volatile! nil) l_Instruction2AnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Instruction2LayerInfo (volatile! nil)]
        (vreset! l_Instruction2TextAnimationSize (JR/idiv (unchecked-int (unchecked-multiply 28 3)) 2))
        (vreset! l_Instruction2AnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(CustomTextAnimationFactory/jnew_3 "Touch or press any key to start." @l_Instruction2TextAnimationSize (JR/scall 'AnimationBehaviorFactory :jm_getInstance_0))]))
        (vreset! l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INSTRUCTION2_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Instruction2AnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INSTRUCTION2_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_Instruction2LayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (unchecked-int (unchecked-multiply @l_Instruction2TextAnimationSize (unchecked-int (unchecked-subtract 12 1)))) @l_Instruction2TextAnimationSize))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :INSTRUCTION2_RECTANGLE_NAME) @l_Instruction2LayerInfo)))
(JR/signature 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addInstruction2TextObjectAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addInstruction2TextObjectAnimations_1)

    
(defn jm_addInstruction1bTextObjectAnimations_1 [this p_imageCache]
  (let [ l_imageCache p_imageCache l_Instruction1bTextAnimationSize (volatile! nil) l_Instruction1bAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray (volatile! nil) l_Instruction1bLayerInfo (volatile! nil)]
        (vreset! l_Instruction1bTextAnimationSize (JR/idiv (unchecked-int (unchecked-multiply 20 3)) 2))
        (vreset! l_Instruction1bAnimationInterfaceFactoryInterfaceArray (JR/afrom "Object" 1 [(CustomTextAnimationFactory/jnew_3 "Mobile - Use touch controls" @l_Instruction1bTextAnimationSize (JR/scall 'AnimationBehaviorFactory :jm_getInstance_0))]))
        (vreset! l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray (JR/anew "Object" 1 0))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INSTRUCTION1B_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Instruction1bAnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add_2 (JR/fget (JR/fget this :specialAnimationResources) :INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 @l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray))
        (vreset! l_Instruction1bLayerInfo (Rectangle/jnew_3 (JR/invoke (JR/fget this :pointFactory) :jm_createXY_2 0 0) (unchecked-int (unchecked-multiply @l_Instruction1bTextAnimationSize (unchecked-int (unchecked-subtract 12 1)))) @l_Instruction1bTextAnimationSize))
        (JR/invoke this :jm_addRectangle_2 (JR/fget (JR/fget this :specialAnimationResources) :INSTRUCTION1B_RECTANGLE_NAME) @l_Instruction1bLayerInfo)))
(JR/signature 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_addInstruction1bTextObjectAnimations_1 "Lorg/allbinary/image/ImageCache;" 'jm_addInstruction1bTextObjectAnimations_1)

    
(defn jm_isLoadingLevel_1 [this p_level]
  (let [ l_level p_level]
        (if (JR/eq l_level (JR/invoke (JR/fget (JR/scall 'ResourceLoadingLevelFactory :jm_getInstance_0) :LOAD_GAME) :jm_getLevel_0))
            (do
            true)
            (do
            (JR/invoke-super 'BaseResourceAnimationInterfaceFactoryInterfaceFactory this :jm_isLoadingLevel_1 l_level)))))
(JR/signature 'GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory :jm_isLoadingLevel_1 "I" 'jm_isLoadingLevel_1)

    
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
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
