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
<xsl:when test="$index = 0"><xsl:text>;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationImageResources)

(JR/register 'GD0SpecialAnimationImageResources 'SpecialAnimation '[])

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
  (JR/fdefault this :imageCopyUtil nil)
  (JR/fdefault this :imageScaleUtil nil)
  (JR/fdefault this :imageCache nil)
  (JR/fdefault this :gdResources nil)
  (JR/fdefault this :platformAssetManager nil)
  (JR/fdefault this :animationInterfaceFactoryInterfaceFactory nil)
  (JR/fdefault this :EnemyImageArrayList nil)
  (JR/fdefault this :Invader1Rectangle nil)
  (JR/fdefault this :Invader1ImageArray nil)
  (JR/fdefault this :Invader1ResourceArray nil)
  (JR/fdefault this :Invader2Rectangle nil)
  (JR/fdefault this :Invader2ImageArray nil)
  (JR/fdefault this :Invader2ResourceArray nil)
  (JR/fdefault this :Invader3Rectangle nil)
  (JR/fdefault this :Invader3ImageArray nil)
  (JR/fdefault this :Invader3ResourceArray nil)
  (JR/fdefault this :ShipRectangle nil)
  (JR/fdefault this :ShipImageArray nil)
  (JR/fdefault this :ShipResourceArray nil)
  (JR/fdefault this :BackgroundRectangle nil)
  (JR/fdefault this :BackgroundImageArray nil)
  (JR/fdefault this :BackgroundResourceArray nil)
  (JR/fdefault this :BulletRectangle nil)
  (JR/fdefault this :BulletImageArray nil)
  (JR/fdefault this :BulletResourceArray nil)
  (JR/fdefault this :LeftRectangle nil)
  (JR/fdefault this :LeftImageArray nil)
  (JR/fdefault this :LeftResourceArray nil)
  (JR/fdefault this :RightRectangle nil)
  (JR/fdefault this :RightImageArray nil)
  (JR/fdefault this :RightResourceArray nil)
  (JR/fdefault this :FireRectangle nil)
  (JR/fdefault this :FireImageArray nil)
  (JR/fdefault this :FireResourceArray nil)
  (JR/fdefault this :ScoreTEXTRectangle nil)
  (JR/fdefault this :ScoreNUMRectangle nil)
  (JR/fdefault this :UFORectangle nil)
  (JR/fdefault this :UFOImageArray nil)
  (JR/fdefault this :UFOResourceArray nil)
  (JR/fdefault this :BombRectangle nil)
  (JR/fdefault this :BombImageArray nil)
  (JR/fdefault this :BombResourceArray nil)
  (JR/fdefault this :CountRectangle nil)
  (JR/fdefault this :BombTextNUMRectangle nil)
  (JR/fdefault this :BaseRectangle nil)
  (JR/fdefault this :BaseImageArray nil)
  (JR/fdefault this :BaseResourceArray nil)
    (JR/fset this :imageCopyUtil (JR/scall 'ImageCopyUtil :jm_getInstance_0))
    (JR/fset this :imageScaleUtil (JR/scall 'ImageScaleUtil :jm_getInstance_0))
    (JR/fset this :imageCache (JR/scall 'ImageCacheFactory :jm_getInstance_0))
    (JR/fset this :gdResources (JR/scall 'GDResources :jm_getInstance_0))
    (JR/fset this :platformAssetManager (JR/scall 'PlatformAssetManager :jm_getInstance_0))
    (JR/fset this :animationInterfaceFactoryInterfaceFactory (JR/scall 'GD0SpecialAnimationResources :jm_getInstance_0))
    (JR/fset this :EnemyImageArrayList (BasicArrayListD/jnew_0))
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (if (JR/eq (GD0SpecialAnimationImageResources/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD0SpecialAnimationImageResources/jstatic_set_instance (GD0SpecialAnimationImageResources/jnew_0))))
        (GD0SpecialAnimationImageResources/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD0SpecialAnimationImageResources/jstatic_instance)))

    
(defn jm_getEnemyWidth_1 [this p_createIndex]
  (let [ l_createIndex p_createIndex]
        (JR/i32 (JR/invoke (JR/aget* (JR/invoke (JR/fget this :EnemyImageArrayList) :jm_get_1 l_createIndex) 0) :jm_getWidth_0))))
(JR/signature 'GD0SpecialAnimationImageResources :jm_getEnemyWidth_1 "I" 'jm_getEnemyWidth_1)

    
(defn jm_getEnemyHeight_1 [this p_createIndex]
  (let [ l_createIndex p_createIndex]
        (JR/i32 (JR/invoke (JR/aget* (JR/invoke (JR/fget this :EnemyImageArrayList) :jm_get_1 l_createIndex) 0) :jm_getHeight_0))))
(JR/signature 'GD0SpecialAnimationImageResources :jm_getEnemyHeight_1 "I" 'jm_getEnemyHeight_1)

    
(defn jm_Invader1Width_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :Invader1ImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_Invader1Width_1 "I" 'jm_Invader1Width_1)

    
(defn jm_Invader1Height_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :Invader1ImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_Invader1Height_1 "I" 'jm_Invader1Height_1)

    
(defn jm_Invader2Width_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :Invader2ImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_Invader2Width_1 "I" 'jm_Invader2Width_1)

    
(defn jm_Invader2Height_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :Invader2ImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_Invader2Height_1 "I" 'jm_Invader2Height_1)

    
(defn jm_Invader3Width_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :Invader3ImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_Invader3Width_1 "I" 'jm_Invader3Width_1)

    
(defn jm_Invader3Height_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :Invader3ImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_Invader3Height_1 "I" 'jm_Invader3Height_1)

    
(defn jm_ShipWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :ShipImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_ShipWidth_1 "I" 'jm_ShipWidth_1)

    
(defn jm_ShipHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :ShipImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_ShipHeight_1 "I" 'jm_ShipHeight_1)

    
(defn jm_BackgroundWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BackgroundImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_BackgroundWidth_1 "I" 'jm_BackgroundWidth_1)

    
(defn jm_BackgroundHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BackgroundImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_BackgroundHeight_1 "I" 'jm_BackgroundHeight_1)

    
(defn jm_BulletWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BulletImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_BulletWidth_1 "I" 'jm_BulletWidth_1)

    
(defn jm_BulletHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BulletImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_BulletHeight_1 "I" 'jm_BulletHeight_1)

    
(defn jm_LeftWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :LeftImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_LeftWidth_1 "I" 'jm_LeftWidth_1)

    
(defn jm_LeftHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :LeftImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_LeftHeight_1 "I" 'jm_LeftHeight_1)

    
(defn jm_RightWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :RightImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_RightWidth_1 "I" 'jm_RightWidth_1)

    
(defn jm_RightHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :RightImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_RightHeight_1 "I" 'jm_RightHeight_1)

    
(defn jm_FireWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :FireImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_FireWidth_1 "I" 'jm_FireWidth_1)

    
(defn jm_FireHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :FireImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_FireHeight_1 "I" 'jm_FireHeight_1)

    
(defn jm_UFOWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :UFOImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_UFOWidth_1 "I" 'jm_UFOWidth_1)

    
(defn jm_UFOHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :UFOImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_UFOHeight_1 "I" 'jm_UFOHeight_1)

    
(defn jm_BombWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BombImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_BombWidth_1 "I" 'jm_BombWidth_1)

    
(defn jm_BombHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BombImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_BombHeight_1 "I" 'jm_BombHeight_1)</xsl:text>
<xsl:text>

    
(defn jm_BaseWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BaseImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_BaseWidth_1 "I" 'jm_BaseWidth_1)

    
(defn jm_BaseHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BaseImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD0SpecialAnimationImageResources :jm_BaseHeight_1 "I" 'jm_BaseHeight_1)

    
(defn jinit_0 [this]
  (let [ l_pointFactory (volatile! nil) l_hashTable (volatile! nil) l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_size (volatile! nil) l_Invader1Image0 (volatile! nil) l_Invader2Image0 (volatile! nil) l_Invader3Image0 (volatile! nil) l_ShipImage0 (volatile! nil) l_BackgroundImage0 (volatile! nil) l_BulletImage0 (volatile! nil) l_LeftImage0 (volatile! nil) l_RightImage0 (volatile! nil) l_FireImage0 (volatile! nil) l_UFOImage0 (volatile! nil) l_BombImage0 (volatile! nil) l_BaseImage0 (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        (vreset! l_pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
        (vreset! l_hashTable (JR/invoke (JR/fget this :imageCache) :jm_getHashtableP_0))
        (vreset! l_scale (JR/fget (JR/scall 'GD0LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons 1.0)
        (vreset! l_size 0)
        (JR/fset this :Invader1ResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :A18_25_SPACE_SHIPS_05)]))
        (vreset! l_Invader1Image0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :Invader1ResourceArray) 0)))
        (JR/fset this :Invader1ImageArray (JR/afrom "Object" 1 [@l_Invader1Image0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :INVADER1_IMAGE_ARRAY_NAME) (JR/fget this :Invader1ImageArray))
        (JR/fset this :Invader1Rectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :Invader1ImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :Invader1ImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :Invader2ResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :A18_25_SPACE_SHIPS_29)]))
        (vreset! l_Invader2Image0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :Invader2ResourceArray) 0)))
        (JR/fset this :Invader2ImageArray (JR/afrom "Object" 1 [@l_Invader2Image0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :INVADER2_IMAGE_ARRAY_NAME) (JR/fget this :Invader2ImageArray))
        (JR/fset this :Invader2Rectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :Invader2ImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :Invader2ImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :Invader3ResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :A18_25_SPACE_SHIPS_44)]))
        (vreset! l_Invader3Image0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :Invader3ResourceArray) 0)))
        (JR/fset this :Invader3ImageArray (JR/afrom "Object" 1 [@l_Invader3Image0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :INVADER3_IMAGE_ARRAY_NAME) (JR/fget this :Invader3ImageArray))
        (JR/fset this :Invader3Rectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :Invader3ImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :Invader3ImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :ShipResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :PLAYER_18_25_SPACE_SHIPS_46)]))
        (vreset! l_ShipImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :ShipResourceArray) 0)))
        (JR/fset this :ShipImageArray (JR/afrom "Object" 1 [@l_ShipImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :SHIP_IMAGE_ARRAY_NAME) (JR/fget this :ShipImageArray))
        (JR/fset this :ShipRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :ShipImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :ShipImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :BackgroundResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :BG_2)]))
        (vreset! l_BackgroundImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :BackgroundResourceArray) 0)))
        (JR/fset this :BackgroundImageArray (JR/afrom "Object" 1 [@l_BackgroundImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :BACKGROUND_IMAGE_ARRAY_NAME) (JR/fget this :BackgroundImageArray))
        (JR/fset this :BackgroundRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :BackgroundImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :BackgroundImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :BulletResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :LASER)]))
        (vreset! l_BulletImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :BulletResourceArray) 0)))
        (JR/fset this :BulletImageArray (JR/afrom "Object" 1 [@l_BulletImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :BULLET_IMAGE_ARRAY_NAME) (JR/fget this :BulletImageArray))
        (JR/fset this :BulletRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :BulletImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :BulletImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :LeftResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :LEFT)]))
        (vreset! l_LeftImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :LeftResourceArray) 0)))
        (JR/fset this :LeftImageArray (JR/afrom "Object" 1 [@l_LeftImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :LEFT_IMAGE_ARRAY_NAME) (JR/fget this :LeftImageArray))
        (JR/fset this :LeftRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :LeftImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :LeftImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :RightResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :RIGHT)]))
        (vreset! l_RightImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :RightResourceArray) 0)))
        (JR/fset this :RightImageArray (JR/afrom "Object" 1 [@l_RightImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :RIGHT_IMAGE_ARRAY_NAME) (JR/fget this :RightImageArray))
        (JR/fset this :RightRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :RightImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :RightImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :FireResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :FIRE)]))
        (vreset! l_FireImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :FireResourceArray) 0)))
        (JR/fset this :FireImageArray (JR/afrom "Object" 1 [@l_FireImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :FIRE_IMAGE_ARRAY_NAME) (JR/fget this :FireImageArray))
        (JR/fset this :FireRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :FireImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :FireImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :ScoreTEXTRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) 0 0))
        (JR/fset this :ScoreNUMRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) 0 0))
        (JR/fset this :UFOResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :SPACESTATION_002)]))
        (vreset! l_UFOImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :UFOResourceArray) 0)))
        (JR/fset this :UFOImageArray (JR/afrom "Object" 1 [@l_UFOImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :UFO_IMAGE_ARRAY_NAME) (JR/fget this :UFOImageArray))
        (JR/fset this :UFORectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :UFOImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :UFOImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :BombResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :BOMB)]))
        (vreset! l_BombImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :BombResourceArray) 0)))
        (JR/fset this :BombImageArray (JR/afrom "Object" 1 [@l_BombImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :BOMB_IMAGE_ARRAY_NAME) (JR/fget this :BombImageArray))
        (JR/fset this :BombRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :BombImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :BombImageArray) 0) :jm_getHeight_0)))</xsl:text>
<xsl:text>
        (JR/fset this :CountRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) 0 0))
        (JR/fset this :BombTextNUMRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) 0 0))
        (JR/fset this :BaseResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :BASE)]))
        (vreset! l_BaseImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :BaseResourceArray) 0)))
        (JR/fset this :BaseImageArray (JR/afrom "Object" 1 [@l_BaseImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :BASE_IMAGE_ARRAY_NAME) (JR/fget this :BaseImageArray))
        (JR/fset this :BaseRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :BaseImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :BaseImageArray) 0) :jm_getHeight_0)))
        (JR/invoke (JR/fget this :EnemyImageArrayList) :jm_add_1 (JR/fget this :Invader1ImageArray))
        (JR/invoke (JR/fget this :EnemyImageArrayList) :jm_add_1 (JR/fget this :Invader2ImageArray))
        (JR/invoke (JR/fget this :EnemyImageArrayList) :jm_add_1 (JR/fget this :Invader3ImageArray)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationImageResources)] (jinit_0 o) o))

    
(defn jm_validateSprites_3 [this p_name p_resourceArray p_imageArray]
  (let [ l_name p_name l_resourceArray p_resourceArray l_imageArray p_imageArray l_commonSeps (volatile! nil) l_size (volatile! nil) l_image (volatile! nil) l_index (volatile! nil)]
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (vreset! l_size (JR/alen l_imageArray))
        (vreset! l_image nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_image (JR/aget* l_imageArray @l_index))
            (if (and (&gt; (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0)) (not (JR/eq (rem (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0)) 0)))
                (do
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_appendint_1 @l_index) :jm_append_1 l_name) :jm_appendint_1 (JR/i32 (JR/invoke @l_image :jm_getWidth_0))) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendint_1 (JR/i32 (JR/invoke @l_image :jm_getHeight_0)))) this (JR/fget (JR/fget this :commonStrings) :PROCESS) (JR/jvm-new java.lang.Exception))))))))
(JR/signature 'GD0SpecialAnimationImageResources :jm_validateSprites_3 "Ljava/lang/String;[Ljava/lang/String;[Ljavax/microedition/lcdui/Image;" 'jm_validateSprites_3)



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;Layout name=Title
(ns GD1SpecialAnimationImageResources)

(JR/register 'GD1SpecialAnimationImageResources 'SpecialAnimation '[])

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
  (JR/fdefault this :imageCopyUtil nil)
  (JR/fdefault this :imageScaleUtil nil)
  (JR/fdefault this :imageCache nil)
  (JR/fdefault this :gdResources nil)
  (JR/fdefault this :platformAssetManager nil)
  (JR/fdefault this :animationInterfaceFactoryInterfaceFactory nil)
  (JR/fdefault this :BackgroundRectangle nil)
  (JR/fdefault this :BackgroundImageArray nil)
  (JR/fdefault this :BackgroundResourceArray nil)
  (JR/fdefault this :TitleRectangle nil)
  (JR/fdefault this :Instruction1Rectangle nil)
  (JR/fdefault this :Instruction2Rectangle nil)
  (JR/fdefault this :Instruction1bRectangle nil)
    (JR/fset this :imageCopyUtil (JR/scall 'ImageCopyUtil :jm_getInstance_0))
    (JR/fset this :imageScaleUtil (JR/scall 'ImageScaleUtil :jm_getInstance_0))
    (JR/fset this :imageCache (JR/scall 'ImageCacheFactory :jm_getInstance_0))
    (JR/fset this :gdResources (JR/scall 'GDResources :jm_getInstance_0))
    (JR/fset this :platformAssetManager (JR/scall 'PlatformAssetManager :jm_getInstance_0))
    (JR/fset this :animationInterfaceFactoryInterfaceFactory (JR/scall 'GD1SpecialAnimationResources :jm_getInstance_0))
  this)

    
(defn jm_getInstanceOrCreate_0 []
  (let [this nil]
        (if (JR/eq (GD1SpecialAnimationImageResources/jstatic_instance) (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT))
            (do
            (GD1SpecialAnimationImageResources/jstatic_set_instance (GD1SpecialAnimationImageResources/jnew_0))))
        (GD1SpecialAnimationImageResources/jstatic_instance)))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD1SpecialAnimationImageResources/jstatic_instance)))

    
(defn jm_BackgroundWidth_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BackgroundImageArray) l_index) :jm_getWidth_0)))
(JR/signature 'GD1SpecialAnimationImageResources :jm_BackgroundWidth_1 "I" 'jm_BackgroundWidth_1)

    
(defn jm_BackgroundHeight_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/aget* (JR/fget this :BackgroundImageArray) l_index) :jm_getHeight_0)))
(JR/signature 'GD1SpecialAnimationImageResources :jm_BackgroundHeight_1 "I" 'jm_BackgroundHeight_1)

    
(defn jinit_0 [this]
  (let [ l_pointFactory (volatile! nil) l_hashTable (volatile! nil) l_scale (volatile! nil) l_scaleLayout (volatile! nil) l_scaleTouchButtons (volatile! nil) l_size (volatile! nil) l_BackgroundImage0 (volatile! nil)]
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
        (vreset! l_pointFactory (JR/scall 'PointFactory :jm_getInstance_0))
        (vreset! l_hashTable (JR/invoke (JR/fget this :imageCache) :jm_getHashtableP_0))
        (vreset! l_scale (JR/fget (JR/scall 'GD1LayoutUtil :jm_getInstance_0) :scale))
        (vreset! l_scaleLayout 1)
        (vreset! l_scaleTouchButtons (JR/invoke (JR/scall 'GDConfig :jm_getInstance_0) :jm_getGameScale_3 1.0 1.0 1.0))
        (vreset! l_size 0)
        (JR/fset this :BackgroundResourceArray (JR/afrom "String" 1 [(JR/fget (JR/fget this :gdResources) :BG_2)]))
        (vreset! l_BackgroundImage0 (JR/invoke (JR/fget this :imageCache) :jm_getWithKey_1 (JR/aget* (JR/fget this :BackgroundResourceArray) 0)))
        (JR/fset this :BackgroundImageArray (JR/afrom "Object" 1 [@l_BackgroundImage0]))
        (JR/invoke @l_hashTable :jm_put_2 (JR/fget (JR/fget this :animationInterfaceFactoryInterfaceFactory) :BACKGROUND_IMAGE_ARRAY_NAME) (JR/fget this :BackgroundImageArray))
        (JR/fset this :BackgroundRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) (JR/invoke (JR/aget* (JR/fget this :BackgroundImageArray) 0) :jm_getWidth_0) (JR/invoke (JR/aget* (JR/fget this :BackgroundImageArray) 0) :jm_getHeight_0)))
        (JR/fset this :TitleRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) 0 0))
        (JR/fset this :Instruction1Rectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) 0 0))
        (JR/fset this :Instruction2Rectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) 0 0))
        (JR/fset this :Instruction1bRectangle (Rectangle/jnew_3 (JR/fget @l_pointFactory :ZERO_ZERO) 0 0)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationImageResources)] (jinit_0 o) o))

    
(defn jm_validateSprites_3 [this p_name p_resourceArray p_imageArray]
  (let [ l_name p_name l_resourceArray p_resourceArray l_imageArray p_imageArray l_commonSeps (volatile! nil) l_size (volatile! nil) l_image (volatile! nil) l_index (volatile! nil)]
        (vreset! l_commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
        (vreset! l_size (JR/alen l_imageArray))
        (vreset! l_image nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (&lt; @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_image (JR/aget* l_imageArray @l_index))
            (if (and (&gt; (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0)) (not (JR/eq (rem (JR/invoke @l_image :jm_getWidth_0) (JR/invoke @l_image :jm_getHeight_0)) 0)))
                (do
                (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_appendint_1 @l_index) :jm_append_1 l_name) :jm_appendint_1 (JR/i32 (JR/invoke @l_image :jm_getWidth_0))) :jm_append_1 (JR/fget @l_commonSeps :COLON)) :jm_appendint_1 (JR/i32 (JR/invoke @l_image :jm_getHeight_0)))) this (JR/fget (JR/fget this :commonStrings) :PROCESS) (JR/jvm-new java.lang.Exception))))))))
(JR/signature 'GD1SpecialAnimationImageResources :jm_validateSprites_3 "Ljava/lang/String;[Ljava/lang/String;[Ljavax/microedition/lcdui/Image;" 'jm_validateSprites_3)



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
