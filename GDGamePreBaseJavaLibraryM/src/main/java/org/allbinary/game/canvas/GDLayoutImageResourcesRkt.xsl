<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD0SpecialAnimationResources.rkt" (GD0SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/system/PlatformAssetManager.rkt" (PlatformAssetManager.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageScaleUtil.rkt" (ImageScaleUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;Layout name=Phase1
(define GD0SpecialAnimationImageResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationImageResources")
    (field [f_imageCopyUtil JR.null])
    (field [f_imageScaleUtil JR.null])
    (field [f_imageCache JR.null])
    (field [f_gdResources JR.null])
    (field [f_platformAssetManager JR.null])
    (field [f_animationInterfaceFactoryInterfaceFactory JR.null])
    (field [f_EnemyImageArrayList JR.null])
    (field [f_Invader1Rectangle JR.null])
    (field [f_Invader1ImageArray JR.null])
    (field [f_Invader1ResourceArray JR.null])
    (field [f_Invader2Rectangle JR.null])
    (field [f_Invader2ImageArray JR.null])
    (field [f_Invader2ResourceArray JR.null])
    (field [f_Invader3Rectangle JR.null])
    (field [f_Invader3ImageArray JR.null])
    (field [f_Invader3ResourceArray JR.null])
    (field [f_ShipRectangle JR.null])
    (field [f_ShipImageArray JR.null])
    (field [f_ShipResourceArray JR.null])
    (field [f_BackgroundRectangle JR.null])
    (field [f_BackgroundImageArray JR.null])
    (field [f_BackgroundResourceArray JR.null])
    (field [f_BulletRectangle JR.null])
    (field [f_BulletImageArray JR.null])
    (field [f_BulletResourceArray JR.null])
    (field [f_LeftRectangle JR.null])
    (field [f_LeftImageArray JR.null])
    (field [f_LeftResourceArray JR.null])
    (field [f_RightRectangle JR.null])
    (field [f_RightImageArray JR.null])
    (field [f_RightResourceArray JR.null])
    (field [f_FireRectangle JR.null])
    (field [f_FireImageArray JR.null])
    (field [f_FireResourceArray JR.null])
    (field [f_ScoreTEXTRectangle JR.null])
    (field [f_ScoreNUMRectangle JR.null])
    (field [f_UFORectangle JR.null])
    (field [f_UFOImageArray JR.null])
    (field [f_UFOResourceArray JR.null])
    (field [f_BombRectangle JR.null])
    (field [f_BombImageArray JR.null])
    (field [f_BombResourceArray JR.null])
    (field [f_CountRectangle JR.null])
    (field [f_BombTextNUMRectangle JR.null])
    (field [f_BaseRectangle JR.null])
    (field [f_BaseImageArray JR.null])
    (field [f_BaseResourceArray JR.null])
    (define/public (jm_getEnemyWidth_1 _createIndex)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.send (vector-ref (JR.send (JR.get-field f_EnemyImageArrayList this) jm_get_1 _createIndex) 0) jm_getWidth_0))))))
    (define/public (jm_getEnemyHeight_1 _createIndex)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.send (vector-ref (JR.send (JR.get-field f_EnemyImageArrayList this) jm_get_1 _createIndex) 0) jm_getHeight_0))))))
    (define/public (jm_Invader1Width_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_Invader1ImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_Invader1Height_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_Invader1ImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_Invader2Width_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_Invader2ImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_Invader2Height_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_Invader2ImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_Invader3Width_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_Invader3ImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_Invader3Height_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_Invader3ImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_ShipWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_ShipImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_ShipHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_ShipImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_BackgroundWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BackgroundImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_BackgroundHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BackgroundImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_BulletWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BulletImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_BulletHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BulletImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_LeftWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_LeftImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_LeftHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_LeftImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_RightWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_RightImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_RightHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_RightImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_FireWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_FireImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_FireHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_FireImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_UFOWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_UFOImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_UFOHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_UFOImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_BombWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BombImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_BombHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BombImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_BaseWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BaseImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_BaseHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BaseImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_validateSprites_3 _name _resourceArray _imageArray)
    (let ([_commonSeps JR.null][_size JR.null][_image JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _size (JR.length _imageArray))
        (set! _image JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _image (vector-ref _imageArray _index))
            (when (and (&gt; (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0)) (not (= (JR.irem (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0)) 0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_appendint_1 _index) jm_append_1 _name) jm_appendint_1 (JR.send _image jm_getWidth_0)) jm_append_1 (JR.get-field f_COLON _commonSeps)) jm_appendint_1 (JR.send _image jm_getHeight_0)) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) (JR.newException "Exception")))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GD0SpecialAnimationImageResources.jclassValue) GD0SpecialAnimationImageResources%)
(JR.registerType "GD0SpecialAnimationImageResources" GD0SpecialAnimationImageResources%)

(JR.registerClass! GD0SpecialAnimationImageResources% SpecialAnimation% #f)

(define GD0SpecialAnimationImageResources.jcell_instance 'jnone)
(define (GD0SpecialAnimationImageResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationImageResources.jcell_instance 'jnone) (set! GD0SpecialAnimationImageResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimationImageResources.jcell_instance)
(define (GD0SpecialAnimationImageResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationImageResources.jcell_instance value))

(define (GD0SpecialAnimationImageResources.jinit_0 this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_imageCopyUtil this (ImageCopyUtil.jm_getInstance_0))
    (set-field! f_imageScaleUtil this (ImageScaleUtil.jm_getInstance_0))
    (set-field! f_imageCache this (ImageCacheFactory.jm_getInstance_0))
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    (set-field! f_platformAssetManager this (PlatformAssetManager.jm_getInstance_0))
    (set-field! f_animationInterfaceFactoryInterfaceFactory this (GD0SpecialAnimationResources.jm_getInstance_0))
    (set-field! f_EnemyImageArrayList this (BasicArrayListD.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_pointFactory JR.null][_hashTable JR.null][_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_size JR.null][_Invader1Image0 JR.null][_Invader2Image0 JR.null][_Invader3Image0 JR.null][_ShipImage0 JR.null][_BackgroundImage0 JR.null][_BulletImage0 JR.null][_LeftImage0 JR.null][_RightImage0 JR.null][_FireImage0 JR.null][_UFOImage0 JR.null][_BombImage0 JR.null][_BaseImage0 JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _hashTable (JR.send (JR.get-field f_imageCache this) jm_getHashtableP_0))
        (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.f32 1.0))
        (set! _size 0)
        (JR.set-field! f_Invader1ResourceArray this (vector (JR.get-field f_A18_25_SPACE_SHIPS_05 (JR.get-field f_gdResources this))))
        (set! _Invader1Image0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_Invader1ResourceArray this) 0)))
        (JR.set-field! f_Invader1ImageArray this (vector _Invader1Image0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_INVADER1_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_Invader1ImageArray this))
        (JR.set-field! f_Invader1Rectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_Invader1ImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_Invader1ImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_Invader2ResourceArray this (vector (JR.get-field f_A18_25_SPACE_SHIPS_29 (JR.get-field f_gdResources this))))
        (set! _Invader2Image0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_Invader2ResourceArray this) 0)))
        (JR.set-field! f_Invader2ImageArray this (vector _Invader2Image0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_INVADER2_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_Invader2ImageArray this))
        (JR.set-field! f_Invader2Rectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_Invader2ImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_Invader2ImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_Invader3ResourceArray this (vector (JR.get-field f_A18_25_SPACE_SHIPS_44 (JR.get-field f_gdResources this))))
        (set! _Invader3Image0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_Invader3ResourceArray this) 0)))
        (JR.set-field! f_Invader3ImageArray this (vector _Invader3Image0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_INVADER3_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_Invader3ImageArray this))
        (JR.set-field! f_Invader3Rectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_Invader3ImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_Invader3ImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_ShipResourceArray this (vector (JR.get-field f_PLAYER_18_25_SPACE_SHIPS_46 (JR.get-field f_gdResources this))))
        (set! _ShipImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_ShipResourceArray this) 0)))
        (JR.set-field! f_ShipImageArray this (vector _ShipImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_SHIP_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_ShipImageArray this))
        (JR.set-field! f_ShipRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_ShipImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_ShipImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_BackgroundResourceArray this (vector (JR.get-field f_BG_2 (JR.get-field f_gdResources this))))
        (set! _BackgroundImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_BackgroundResourceArray this) 0)))
        (JR.set-field! f_BackgroundImageArray this (vector _BackgroundImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_BACKGROUND_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_BackgroundImageArray this))
        (JR.set-field! f_BackgroundRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_BackgroundImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_BackgroundImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_BulletResourceArray this (vector (JR.get-field f_LASER (JR.get-field f_gdResources this))))
        (set! _BulletImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_BulletResourceArray this) 0)))
        (JR.set-field! f_BulletImageArray this (vector _BulletImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_BULLET_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_BulletImageArray this))
        (JR.set-field! f_BulletRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_BulletImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_BulletImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_LeftResourceArray this (vector (JR.get-field f_LEFT (JR.get-field f_gdResources this))))
        (set! _LeftImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_LeftResourceArray this) 0)))
        (JR.set-field! f_LeftImageArray this (vector _LeftImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_LEFT_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_LeftImageArray this))
        (JR.set-field! f_LeftRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_LeftImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_LeftImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_RightResourceArray this (vector (JR.get-field f_RIGHT (JR.get-field f_gdResources this))))
        (set! _RightImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_RightResourceArray this) 0)))
        (JR.set-field! f_RightImageArray this (vector _RightImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_RIGHT_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_RightImageArray this))
        (JR.set-field! f_RightRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_RightImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_RightImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_FireResourceArray this (vector (JR.get-field f_FIRE (JR.get-field f_gdResources this))))
        (set! _FireImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_FireResourceArray this) 0)))
        (JR.set-field! f_FireImageArray this (vector _FireImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_FIRE_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_FireImageArray this))
        (JR.set-field! f_FireRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_FireImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_FireImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_ScoreTEXTRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) 0 0))
        (JR.set-field! f_ScoreNUMRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) 0 0))
        (JR.set-field! f_UFOResourceArray this (vector (JR.get-field f_SPACESTATION_002 (JR.get-field f_gdResources this))))
        (set! _UFOImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_UFOResourceArray this) 0)))
        (JR.set-field! f_UFOImageArray this (vector _UFOImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_UFO_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_UFOImageArray this))
        (JR.set-field! f_UFORectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_UFOImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_UFOImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_BombResourceArray this (vector (JR.get-field f_BOMB (JR.get-field f_gdResources this))))
        (set! _BombImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_BombResourceArray this) 0)))
        (JR.set-field! f_BombImageArray this (vector _BombImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_BOMB_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_BombImageArray this))
        (JR.set-field! f_BombRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_BombImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_BombImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_CountRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) 0 0))
        (JR.set-field! f_BombTextNUMRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) 0 0))
        (JR.set-field! f_BaseResourceArray this (vector (JR.get-field f_BASE (JR.get-field f_gdResources this))))
        (set! _BaseImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_BaseResourceArray this) 0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        (JR.set-field! f_BaseImageArray this (vector _BaseImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_BASE_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_BaseImageArray this))
        (JR.set-field! f_BaseRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_BaseImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_BaseImageArray this) 0) jm_getHeight_0)))
        (JR.send (JR.get-field f_EnemyImageArrayList this) jm_add_1 (JR.get-field f_Invader1ImageArray this))
        (JR.send (JR.get-field f_EnemyImageArrayList this) jm_add_1 (JR.get-field f_Invader2ImageArray this))
        (JR.send (JR.get-field f_EnemyImageArrayList this) jm_add_1 (JR.get-field f_Invader3ImageArray this)))))
(define (GD0SpecialAnimationImageResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationImageResources% [jclass "GD0SpecialAnimationImageResources"]))
  (GD0SpecialAnimationImageResources.jinit_0 this)
  this)

(define (GD0SpecialAnimationImageResources.jm_getInstanceOrCreate_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0SpecialAnimationImageResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimationImageResources.jcell_instance (GD0SpecialAnimationImageResources.jnew_0))))
        (jreturn (GD0SpecialAnimationImageResources.jstatic_instance)))))

(define (GD0SpecialAnimationImageResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD0SpecialAnimationImageResources.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD1SpecialAnimationResources.rkt" (GD1SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/system/PlatformAssetManager.rkt" (PlatformAssetManager.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageScaleUtil.rkt" (ImageScaleUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;Layout name=Title
(define GD1SpecialAnimationImageResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationImageResources")
    (field [f_imageCopyUtil JR.null])
    (field [f_imageScaleUtil JR.null])
    (field [f_imageCache JR.null])
    (field [f_gdResources JR.null])
    (field [f_platformAssetManager JR.null])
    (field [f_animationInterfaceFactoryInterfaceFactory JR.null])
    (field [f_BackgroundRectangle JR.null])
    (field [f_BackgroundImageArray JR.null])
    (field [f_BackgroundResourceArray JR.null])
    (field [f_TitleRectangle JR.null])
    (field [f_Instruction1Rectangle JR.null])
    (field [f_Instruction2Rectangle JR.null])
    (field [f_Instruction1bRectangle JR.null])
    (define/public (jm_BackgroundWidth_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BackgroundImageArray this) _index) jm_getWidth_0)))))
    (define/public (jm_BackgroundHeight_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (vector-ref (JR.get-field f_BackgroundImageArray this) _index) jm_getHeight_0)))))
    (define/public (jm_validateSprites_3 _name _resourceArray _imageArray)
    (let ([_commonSeps JR.null][_size JR.null][_image JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _size (JR.length _imageArray))
        (set! _image JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index _size)
                (let/ec jcontinue
            (set! _image (vector-ref _imageArray _index))
            (when (and (&gt; (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0)) (not (= (JR.irem (JR.send _image jm_getWidth_0) (JR.send _image jm_getHeight_0)) 0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_appendint_1 _index) jm_append_1 _name) jm_appendint_1 (JR.send _image jm_getWidth_0)) jm_append_1 (JR.get-field f_COLON _commonSeps)) jm_appendint_1 (JR.send _image jm_getHeight_0)) jm_toString_0) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)) (JR.newException "Exception")))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GD1SpecialAnimationImageResources.jclassValue) GD1SpecialAnimationImageResources%)
(JR.registerType "GD1SpecialAnimationImageResources" GD1SpecialAnimationImageResources%)

(JR.registerClass! GD1SpecialAnimationImageResources% SpecialAnimation% #f)

(define GD1SpecialAnimationImageResources.jcell_instance 'jnone)
(define (GD1SpecialAnimationImageResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationImageResources.jcell_instance 'jnone) (set! GD1SpecialAnimationImageResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimationImageResources.jcell_instance)
(define (GD1SpecialAnimationImageResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationImageResources.jcell_instance value))

(define (GD1SpecialAnimationImageResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_imageCopyUtil this (ImageCopyUtil.jm_getInstance_0))
    (set-field! f_imageScaleUtil this (ImageScaleUtil.jm_getInstance_0))
    (set-field! f_imageCache this (ImageCacheFactory.jm_getInstance_0))
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    (set-field! f_platformAssetManager this (PlatformAssetManager.jm_getInstance_0))
    (set-field! f_animationInterfaceFactoryInterfaceFactory this (GD1SpecialAnimationResources.jm_getInstance_0))
    
    
    
    
    
    
    
    (let ([_pointFactory JR.null][_hashTable JR.null][_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_size JR.null][_BackgroundImage0 JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _hashTable (JR.send (JR.get-field f_imageCache this) jm_getHashtableP_0))
        (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
        (set! _size 0)
        (JR.set-field! f_BackgroundResourceArray this (vector (JR.get-field f_BG_2 (JR.get-field f_gdResources this))))
        (set! _BackgroundImage0 (JR.send (JR.get-field f_imageCache this) jm_getWithKey_1 (vector-ref (JR.get-field f_BackgroundResourceArray this) 0)))
        (JR.set-field! f_BackgroundImageArray this (vector _BackgroundImage0))
        (JR.send _hashTable jm_put_2 (JR.get-field f_BACKGROUND_IMAGE_ARRAY_NAME (JR.get-field f_animationInterfaceFactoryInterfaceFactory this)) (JR.get-field f_BackgroundImageArray this))
        (JR.set-field! f_BackgroundRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) (JR.send (vector-ref (JR.get-field f_BackgroundImageArray this) 0) jm_getWidth_0) (JR.send (vector-ref (JR.get-field f_BackgroundImageArray this) 0) jm_getHeight_0)))
        (JR.set-field! f_TitleRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) 0 0))
        (JR.set-field! f_Instruction1Rectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) 0 0))
        (JR.set-field! f_Instruction2Rectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) 0 0))
        (JR.set-field! f_Instruction1bRectangle this (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO _pointFactory) 0 0)))))
(define (GD1SpecialAnimationImageResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationImageResources% [jclass "GD1SpecialAnimationImageResources"]))
  (GD1SpecialAnimationImageResources.jinit_0 this)
  this)

(define (GD1SpecialAnimationImageResources.jm_getInstanceOrCreate_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1SpecialAnimationImageResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimationImageResources.jcell_instance (GD1SpecialAnimationImageResources.jnew_0))))
        (jreturn (GD1SpecialAnimationImageResources.jstatic_instance)))))

(define (GD1SpecialAnimationImageResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD1SpecialAnimationImageResources.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
