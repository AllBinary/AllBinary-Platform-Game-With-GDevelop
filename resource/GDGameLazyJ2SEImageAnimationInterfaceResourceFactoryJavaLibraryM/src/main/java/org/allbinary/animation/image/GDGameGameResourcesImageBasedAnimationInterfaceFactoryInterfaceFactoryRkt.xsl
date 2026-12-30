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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehaviorFactory.rkt" (AnimationBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.rkt" (AnimationInterfaceFactoryInterfaceComposite.jnew_1)])
(lazy-require ["../../../../org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.rkt" (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1)])
(lazy-require ["../../../../org/allbinary/animation/IndexedAnimationBehaviorFactory.rkt" (IndexedAnimationBehaviorFactory.jnew_2)])
(lazy-require ["../../../../org/allbinary/animation/image/LazyImageRotationAnimationFactory.rkt" (LazyImageRotationAnimationFactory.jnew_3 LazyImageRotationAnimationFactory.jclassValue LazyImageRotationAnimationFactory.jinit_3)])
(lazy-require ["../../../../org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.rkt" (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6)])
(lazy-require ["../../../../org/allbinary/animation/text/CustomTextAnimationFactory.rkt" (CustomTextAnimationFactory.jnew_3)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD0SpecialAnimationResources.rkt" (GD0SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory.rkt" (ResourceLoadingLevelFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/ScaleProperties.rkt" (ScaleProperties.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt" (GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt"))

(define GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%
  (class BaseResourceAnimationInterfaceFactoryInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")
    (field [f_stringUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_specialAnimationResources JR.null])
    (field [f_scale 0.0])
    (field [f_halfScale 0.0])
    (field [f_scaleTouchButtons 0.0])
    (field [f_animationScale 0])
    (field [f_NaN 0])
    (field [f_angleIncrement 0])
    (field [f_sequenceArray JR.null])
    (define/override (jm_init_1 _level)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_2 (ImageCacheFactory.jm_getInstance_0) _level))))
    (define/public (jm_init_2 _imageCache _level)
    (let ([_gameTickDisplayInfoSingleton JR.null])
      (let/ec jreturn
        (when (JR.send this jm_isInitialized_0)
            (begin
            (jreturn (void))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton.jm_getInstance_0))
            (JR.send this jm_addInvader1SpriteAnimations_1 _imageCache)
            (JR.send this jm_addInvader2SpriteAnimations_1 _imageCache)
            (JR.send this jm_addInvader3SpriteAnimations_1 _imageCache)
            (JR.send this jm_addShipSpriteAnimations_1 _imageCache)
            (JR.send this jm_addBackgroundSpriteAnimations_1 _imageCache)
            (JR.send this jm_addBulletSpriteAnimations_1 _imageCache)
            (JR.send this jm_addLeftSpriteAnimations_1 _imageCache)
            (JR.send this jm_addRightSpriteAnimations_1 _imageCache)
            (JR.send this jm_addFireSpriteAnimations_1 _imageCache)
            (JR.send this jm_addScoreTEXTTextObjectAnimations_1 _imageCache)
            (JR.send this jm_addScoreNUMTextObjectAnimations_1 _imageCache)
            (JR.send this jm_addUFOSpriteAnimations_1 _imageCache)
            (JR.send this jm_addBombSpriteAnimations_1 _imageCache)
            (JR.send this jm_addCountTextObjectAnimations_1 _imageCache)
            (JR.send this jm_addBombTextNUMTextObjectAnimations_1 _imageCache)
            (JR.send this jm_addBaseSpriteAnimations_1 _imageCache)
            (JR.send (GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3 (JR.send this jm_getHashtable_0) (JR.send this jm_getRectangleHashtable_0) (JR.send this jm_getRectangleArrayOfArraysHashtable_0)) jm_init_1 (JR.i32 (- 1))))
        (super jm_init_1 _level))))
    (define/public (jm_addInvader1SpriteAnimations_1 _imageCache)
    (let ([_Invader1ImageArray JR.null][_Invader1AnimationInterfaceFactoryInterfaceArray JR.null][_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_Invader1LayerInfo JR.null])
      (let/ec jreturn
        (set! _Invader1ImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_INVADER1_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _Invader1ImageArray)
            (begin
            (raise (JR.newException "Exception" "Invader1ImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Invader1ImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _Invader1AnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 0 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _Invader1ImageArray 0) (JR.send (vector-ref _Invader1ImageArray 0) jm_getWidth_0) (JR.send (vector-ref _Invader1ImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 (JR.i32 (- 1)) 1000) #t))))
        (set! _Invader1ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_INVADER1_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader1AnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_INVADER1_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader1ProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _Invader1LayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.send (vector-ref _Invader1ImageArray 0) jm_getHeight_0) (JR.send (vector-ref _Invader1ImageArray 0) jm_getHeight_0)))
        (JR.send this jm_addRectangle_2 (JR.get-field f_INVADER1_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _Invader1LayerInfo))))
    (define/public (jm_addInvader2SpriteAnimations_1 _imageCache)
    (let ([_Invader2ImageArray JR.null][_Invader2AnimationInterfaceFactoryInterfaceArray JR.null][_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_Invader2LayerInfo JR.null][_rectangleArrayOfArrays JR.null][_hackScale JR.null][_Invader21CollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _Invader2ImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_INVADER2_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _Invader2ImageArray)
            (begin
            (raise (JR.newException "Exception" "Invader2ImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Invader2ImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _Invader2AnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 1 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _Invader2ImageArray 0) (JR.send (vector-ref _Invader2ImageArray 0) jm_getWidth_0) (JR.send (vector-ref _Invader2ImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _Invader2ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_INVADER2_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader2AnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_INVADER2_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader2ProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _Invader2LayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.send (vector-ref _Invader2ImageArray 0) jm_getHeight_0) (JR.send (vector-ref _Invader2ImageArray 0) jm_getHeight_0)))
        (JR.send this jm_addRectangle_2 (JR.get-field f_INVADER2_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _Invader2LayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _hackScale (JR.get-field f_scale this))
        (set! _Invader21CollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale))) (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 48 0))) _hackScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 48 0))) _hackScale)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _Invader21CollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_INVADER2_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addInvader3SpriteAnimations_1 _imageCache)
    (let ([_Invader3ImageArray JR.null][_Invader3AnimationInterfaceFactoryInterfaceArray JR.null][_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_Invader3LayerInfo JR.null][_rectangleArrayOfArrays JR.null][_hackScale JR.null][_Invader31CollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _Invader3ImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_INVADER3_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _Invader3ImageArray)
            (begin
            (raise (JR.newException "Exception" "Invader3ImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Invader3ImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _Invader3AnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 2 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _Invader3ImageArray 0) (JR.send (vector-ref _Invader3ImageArray 0) jm_getWidth_0) (JR.send (vector-ref _Invader3ImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _Invader3ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_INVADER3_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader3AnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_INVADER3_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Invader3ProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _Invader3LayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.send (vector-ref _Invader3ImageArray 0) jm_getHeight_0) (JR.send (vector-ref _Invader3ImageArray 0) jm_getHeight_0)))
        (JR.send this jm_addRectangle_2 (JR.get-field f_INVADER3_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _Invader3LayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _hackScale (JR.get-field f_scale this))
        (set! _Invader31CollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale))) (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 48 0))) _hackScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 48 0))) _hackScale)))))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _Invader31CollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_INVADER3_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addShipSpriteAnimations_1 _imageCache)
    (let ([_ShipImageArray JR.null][_ShipAnimationInterfaceFactoryInterfaceArray JR.null][_ShipProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_ShipLayerInfo JR.null])
      (let/ec jreturn
        (set! _ShipImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_SHIP_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _ShipImageArray)
            (begin
            (raise (JR.newException "Exception" "ShipImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "ShipImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _ShipAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 3 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _ShipImageArray 0) (JR.send (vector-ref _ShipImageArray 0) jm_getWidth_0) (JR.send (vector-ref _ShipImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _ShipProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_SHIP_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _ShipAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_SHIP_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _ShipProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _ShipLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.send (vector-ref _ShipImageArray 0) jm_getWidth_0) (JR.send (vector-ref _ShipImageArray 0) jm_getHeight_0)))
        (JR.send this jm_addRectangle_2 (JR.get-field f_SHIP_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _ShipLayerInfo))))
    (define/public (jm_addBackgroundSpriteAnimations_1 _imageCache)
    (let ([_BackgroundImageArray JR.null][_scaleProperties1 JR.null][_BackgroundAnimationInterfaceFactoryInterfaceArray JR.null][_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_BackgroundLayerInfo JR.null][_rectangleArrayOfArrays JR.null][_autoScale JR.null][_newX JR.null][_newY JR.null][_BackgroundRotationCollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _BackgroundImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_BACKGROUND_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _BackgroundImageArray)
            (begin
            (raise (JR.newException "Exception" "BackgroundImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "BackgroundImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _BackgroundAnimationInterfaceFactoryInterfaceArray (vector (let* (
      [janon_m1 (lambda (janonSelf _scaleProperties)
    (let ([_scaleProperties1 JR.null])
      (let/ec jreturn
                (set! _scaleProperties1 (ScaleProperties.jnew_0))
                (set-field! f_shouldScale _scaleProperties1 (get-field f_shouldScale _scaleProperties))
                (set-field! f_scaleX _scaleProperties1 (JR.f32 (/ (JR.f32 (* (get-field f_scaleX _scaleProperties) 116.0)) 100.0)))
                (set-field! f_scaleY _scaleProperties1 (JR.f32 (/ (JR.f32 (* (get-field f_scaleY _scaleProperties) 116.0)) 100.0)))
                (set-field! f_scaleWidth _scaleProperties1 (JR.idiv (JR.i32 (* (get-field f_scaleWidth _scaleProperties) 116)) 100))
                (set-field! f_scaleHeight _scaleProperties1 (JR.idiv (JR.i32 (* (get-field f_scaleHeight _scaleProperties) 116)) 100))
                (send janonSelf jsuper_jm_setInitialScale_1 _scaleProperties1))))]
      [janon (new (class (LazyImageRotationAnimationFactory.jclassValue) (super-new)
        (define/override (jm_setInitialScale_1 _scaleProperties) (janon_m1 janonThis _scaleProperties))
        (define/public (jsuper_jm_setInitialScale_1 jp1) (super jm_setInitialScale_1 jp1))) [jclass "LazyImageRotationAnimationFactory"])])
    (JR.clinitChain (LazyImageRotationAnimationFactory.jclassValue))
    (LazyImageRotationAnimationFactory.jinit_3 janon 1 4 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _BackgroundImageArray 0) (JR.send (vector-ref _BackgroundImageArray 0) jm_getWidth_0) (JR.send (vector-ref _BackgroundImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))
    janon)))
        (set! _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_BACKGROUND_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BackgroundAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_BACKGROUND_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _BackgroundLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) 1000 600))
        (JR.send this jm_addRectangle_2 (JR.get-field f_BACKGROUND_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _BackgroundLayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _autoScale (JR.f32 1.0))
        (set! _newX (JR.f32 (/ (JR.f32 (- (JR.f32 (* (JR.f32 (JR.send _BackgroundLayerInfo jm_getWidth_0)) (JR.f32 1.44))) (JR.f32 (JR.send _BackgroundLayerInfo jm_getWidth_0)))) 2.0)))
        (set! _newY (JR.f32 (/ (JR.f32 (- (JR.f32 (* (JR.f32 (JR.send _BackgroundLayerInfo jm_getHeight_0)) (JR.f32 1.44))) (JR.f32 (JR.send _BackgroundLayerInfo jm_getHeight_0)))) 2.0)))
        (set! _BackgroundRotationCollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (* _newX 3.0)) _autoScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (* _newY 3.0)) _autoScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (* (JR.send _BackgroundLayerInfo jm_getWidth_0) 3))) _autoScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (* (JR.send _BackgroundLayerInfo jm_getHeight_0) 3))) _autoScale)))))
        (begin
            (set! _index2 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _BackgroundRotationCollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_BACKGROUND_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addBulletSpriteAnimations_1 _imageCache)
    (let ([_BulletImageArray JR.null][_BulletAnimationInterfaceFactoryInterfaceArray JR.null][_BulletProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_BulletLayerInfo JR.null][_rectangleArrayOfArrays JR.null][_hackScale JR.null][_Bullet1CollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _BulletImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_BULLET_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _BulletImageArray)
            (begin
            (raise (JR.newException "Exception" "BulletImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "BulletImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _BulletAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 5 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _BulletImageArray 0) (JR.send (vector-ref _BulletImageArray 0) jm_getWidth_0) (JR.send (vector-ref _BulletImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _BulletProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_BULLET_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BulletAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_BULLET_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BulletProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _BulletLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.send (vector-ref _BulletImageArray 0) jm_getHeight_0) (JR.send (vector-ref _BulletImageArray 0) jm_getHeight_0)))
        (JR.send this jm_addRectangle_2 (JR.get-field f_BULLET_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _BulletLayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _hackScale (JR.get-field f_scale this))
        (set! _Bullet1CollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale))) (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 8 0))) _hackScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 8 0))) _hackScale)))))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _Bullet1CollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_BULLET_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addLeftSpriteAnimations_1 _imageCache)
    (let ([_LeftImageArray JR.null][_LeftAnimationInterfaceFactoryInterfaceArray JR.null][_LeftProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_LeftLayerInfo JR.null][_rectangleArrayOfArrays JR.null][_autoScale JR.null][_newX JR.null][_newY JR.null][_LeftRotationCollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _LeftImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_LEFT_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _LeftImageArray)
            (begin
            (raise (JR.newException "Exception" "LeftImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "LeftImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _LeftAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 6 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _LeftImageArray 0) (JR.send (vector-ref _LeftImageArray 0) jm_getWidth_0) (JR.send (vector-ref _LeftImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _LeftProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_LEFT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _LeftAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_LEFT_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _LeftProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _LeftLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) 128 128))
        (JR.send this jm_addRectangle_2 (JR.get-field f_LEFT_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _LeftLayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _autoScale (JR.f32 1.0))
        (set! _newX (JR.f32 (/ (JR.f32 (- (JR.f32 (* (JR.f32 (JR.send _LeftLayerInfo jm_getWidth_0)) (JR.f32 1.44))) (JR.f32 (JR.send _LeftLayerInfo jm_getWidth_0)))) 2.0)))
        (set! _newY (JR.f32 (/ (JR.f32 (- (JR.f32 (* (JR.f32 (JR.send _LeftLayerInfo jm_getHeight_0)) (JR.f32 1.44))) (JR.f32 (JR.send _LeftLayerInfo jm_getHeight_0)))) 2.0)))
        (set! _LeftRotationCollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (* _newX 3.0)) _autoScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (* _newY 3.0)) _autoScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (* (JR.send _LeftLayerInfo jm_getWidth_0) 3))) _autoScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (* (JR.send _LeftLayerInfo jm_getHeight_0) 3))) _autoScale)))))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _LeftRotationCollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_LEFT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addRightSpriteAnimations_1 _imageCache)
    (let ([_RightImageArray JR.null][_RightAnimationInterfaceFactoryInterfaceArray JR.null][_RightProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_RightLayerInfo JR.null][_rectangleArrayOfArrays JR.null][_hackScale JR.null][_Right1CollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _RightImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_RIGHT_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _RightImageArray)
            (begin
            (raise (JR.newException "Exception" "RightImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "RightImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _RightAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 7 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _RightImageArray 0) (JR.send (vector-ref _RightImageArray 0) jm_getWidth_0) (JR.send (vector-ref _RightImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _RightProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_RIGHT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _RightAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_RIGHT_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _RightProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _RightLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) 128 128))
        (JR.send this jm_addRectangle_2 (JR.get-field f_RIGHT_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _RightLayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _hackScale (JR.get-field f_scale this))
        (set! _Right1CollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale))) (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 512 0))) _hackScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 512 0))) _hackScale)))))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _Right1CollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_RIGHT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addFireSpriteAnimations_1 _imageCache)
    (let ([_FireImageArray JR.null][_FireAnimationInterfaceFactoryInterfaceArray JR.null][_FireProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_FireLayerInfo JR.null][_rectangleArrayOfArrays JR.null][_autoScale JR.null][_newX JR.null][_newY JR.null][_FireRotationCollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _FireImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_FIRE_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _FireImageArray)
            (begin
            (raise (JR.newException "Exception" "FireImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "FireImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _FireAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 8 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _FireImageArray 0) (JR.send (vector-ref _FireImageArray 0) jm_getWidth_0) (JR.send (vector-ref _FireImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _FireProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_FIRE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _FireAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_FIRE_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _FireProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _FireLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) 128 128))
        (JR.send this jm_addRectangle_2 (JR.get-field f_FIRE_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _FireLayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _autoScale (JR.f32 1.0))
        (set! _newX (JR.f32 (/ (JR.f32 (- (JR.f32 (* (JR.f32 (JR.send _FireLayerInfo jm_getWidth_0)) (JR.f32 1.44))) (JR.f32 (JR.send _FireLayerInfo jm_getWidth_0)))) 2.0)))
        (set! _newY (JR.f32 (/ (JR.f32 (- (JR.f32 (* (JR.f32 (JR.send _FireLayerInfo jm_getHeight_0)) (JR.f32 1.44))) (JR.f32 (JR.send _FireLayerInfo jm_getHeight_0)))) 2.0)))
        (set! _FireRotationCollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (* _newX 3.0)) _autoScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (* _newY 3.0)) _autoScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (* (JR.send _FireLayerInfo jm_getWidth_0) 3))) _autoScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (* (JR.send _FireLayerInfo jm_getHeight_0) 3))) _autoScale)))))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _FireRotationCollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_FIRE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addScoreTEXTTextObjectAnimations_1 _imageCache)
    (let ([_ScoreTEXTTextAnimationSize JR.null][_ScoreTEXTAnimationInterfaceFactoryInterfaceArray JR.null][_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_ScoreTEXTLayerInfo JR.null])
      (let/ec jreturn
        (set! _ScoreTEXTTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (set! _ScoreTEXTAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "SCORE:" _ScoreTEXTTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (set! _ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_SCORETEXT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _ScoreTEXTAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_SCORETEXT_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _ScoreTEXTLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.i32 (* _ScoreTEXTTextAnimationSize (JR.i32 (- 12 1)))) _ScoreTEXTTextAnimationSize))
        (JR.send this jm_addRectangle_2 (JR.get-field f_SCORETEXT_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _ScoreTEXTLayerInfo))))
    (define/public (jm_addScoreNUMTextObjectAnimations_1 _imageCache)
    (let ([_ScoreNUMTextAnimationSize JR.null][_ScoreNUMAnimationInterfaceFactoryInterfaceArray JR.null][_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_ScoreNUMLayerInfo JR.null])
      (let/ec jreturn
        (set! _ScoreNUMTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (set! _ScoreNUMAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "00000" _ScoreNUMTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (set! _ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_SCORENUM_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _ScoreNUMAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_SCORENUM_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _ScoreNUMLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.i32 (* _ScoreNUMTextAnimationSize (JR.i32 (- 12 1)))) _ScoreNUMTextAnimationSize))
        (JR.send this jm_addRectangle_2 (JR.get-field f_SCORENUM_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _ScoreNUMLayerInfo))))
    (define/public (jm_addUFOSpriteAnimations_1 _imageCache)
    (let ([_UFOImageArray JR.null][_UFOAnimationInterfaceFactoryInterfaceArray JR.null][_UFOProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_UFOLayerInfo JR.null][_rectangleArrayOfArrays JR.null][_hackScale JR.null][_UFO1CollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _UFOImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_UFO_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _UFOImageArray)
            (begin
            (raise (JR.newException "Exception" "UFOImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "UFOImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _UFOAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 11 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _UFOImageArray 0) (JR.send (vector-ref _UFOImageArray 0) jm_getWidth_0) (JR.send (vector-ref _UFOImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _UFOProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_UFO_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _UFOAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_UFO_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _UFOProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _UFOLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.send (vector-ref _UFOImageArray 0) jm_getHeight_0) (JR.send (vector-ref _UFOImageArray 0) jm_getHeight_0)))
        (JR.send this jm_addRectangle_2 (JR.get-field f_UFO_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _UFOLayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _hackScale (JR.get-field f_scale this))
        (set! _UFO1CollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale))) (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 64 0))) _hackScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 64 0))) _hackScale)))))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _UFO1CollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_UFO_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addBombSpriteAnimations_1 _imageCache)
    (let ([_BombImageArray JR.null][_BombAnimationInterfaceFactoryInterfaceArray JR.null][_BombProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_BombLayerInfo JR.null][_rectangleArrayOfArrays JR.null][_hackScale JR.null][_Bomb1CollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _BombImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_BOMB_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _BombImageArray)
            (begin
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            (raise (JR.newException "Exception" "BombImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "BombImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _BombAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 12 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _BombImageArray 0) (JR.send (vector-ref _BombImageArray 0) jm_getWidth_0) (JR.send (vector-ref _BombImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _BombProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_BOMB_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BombAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_BOMB_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BombProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _BombLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.send (vector-ref _BombImageArray 0) jm_getHeight_0) (JR.send (vector-ref _BombImageArray 0) jm_getHeight_0)))
        (JR.send this jm_addRectangle_2 (JR.get-field f_BOMB_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _BombLayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _hackScale (JR.get-field f_scale this))
        (set! _Bomb1CollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale))) (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 16 0))) _hackScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 16 0))) _hackScale)))))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _Bomb1CollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_BOMB_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addCountTextObjectAnimations_1 _imageCache)
    (let ([_CountTextAnimationSize JR.null][_CountAnimationInterfaceFactoryInterfaceArray JR.null][_CountProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_CountLayerInfo JR.null])
      (let/ec jreturn
        (set! _CountTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (set! _CountAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "24" _CountTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (set! _CountProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_COUNT_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _CountAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_COUNT_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _CountProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _CountLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.i32 (* _CountTextAnimationSize (JR.i32 (- 12 1)))) _CountTextAnimationSize))
        (JR.send this jm_addRectangle_2 (JR.get-field f_COUNT_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _CountLayerInfo))))
    (define/public (jm_addBombTextNUMTextObjectAnimations_1 _imageCache)
    (let ([_BombTextNUMTextAnimationSize JR.null][_BombTextNUMAnimationInterfaceFactoryInterfaceArray JR.null][_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_BombTextNUMLayerInfo JR.null])
      (let/ec jreturn
        (set! _BombTextNUMTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (set! _BombTextNUMAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Text" _BombTextNUMTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (set! _BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_BOMBTEXTNUM_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BombTextNUMAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _BombTextNUMLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.i32 (* _BombTextNUMTextAnimationSize (JR.i32 (- 12 1)))) _BombTextNUMTextAnimationSize))
        (JR.send this jm_addRectangle_2 (JR.get-field f_BOMBTEXTNUM_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _BombTextNUMLayerInfo))))
    (define/public (jm_addBaseSpriteAnimations_1 _imageCache)
    (let ([_BaseImageArray JR.null][_BaseAnimationInterfaceFactoryInterfaceArray JR.null][_BaseProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_BaseLayerInfo JR.null][_rectangleArrayOfArrays JR.null][_hackScale JR.null][_Base1CollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _BaseImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_BASE_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _BaseImageArray)
            (begin
            (raise (JR.newException "Exception" "BaseImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "BaseImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _BaseAnimationInterfaceFactoryInterfaceArray (vector (LazyImageRotationAnimationFactory.jnew_3 1 15 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _BaseImageArray 0) (JR.send (vector-ref _BaseImageArray 0) jm_getWidth_0) (JR.send (vector-ref _BaseImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))))
        (set! _BaseProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_BASE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BaseAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_BASE_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BaseProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _BaseLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.send (vector-ref _BaseImageArray 0) jm_getHeight_0) (JR.send (vector-ref _BaseImageArray 0) jm_getHeight_0)))
        (JR.send this jm_addRectangle_2 (JR.get-field f_BASE_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _BaseLayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _hackScale (JR.get-field f_scale this))
        (set! _Base1CollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale))) (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 5 0))) _hackScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 8 0))) _hackScale)))))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _Base1CollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_BASE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/override (jm_isLoadingLevel_1 _level)
    (let ()
      (let/ec jreturn
        (if (= _level (JR.send (JR.get-field f_LOAD_GAME (ResourceLoadingLevelFactory.jm_getInstance_0)) jm_getLevel_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn (super jm_isLoadingLevel_1 _level)))))))
    (define/override (jm_isFeature_0)
    (let ([_features JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (if (and (and (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0))) (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_TO_ARRAY_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0)))) (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_addRectangles_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclassValue) GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)
(JR.registerType "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)

(JR.registerClass! GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% BaseResourceAnimationInterfaceFactoryInterfaceFactory% #f)

(define (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 this "Game Image Animations" (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_specialAnimationResources this (GD0SpecialAnimationResources.jm_getInstance_0))
    (set-field! f_scale this (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
    (set-field! f_halfScale this (JR.f32 (/ (JR.f32 (JR.get-field f_scale this)) 2.0)))
    (set-field! f_scaleTouchButtons this 1.0)
    (set-field! f_animationScale this 1)
    (set-field! f_NaN this 0)
    (set-field! f_angleIncrement this 1)
    (set-field! f_sequenceArray this (JR.typedArray #\I (vector (JR.i32 (- 1)))))
    (let ()
      (let/ec jreturn
        (void))))
(define (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%)
  (define this (new GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% [jclass "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"]))
  (GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
  this)



</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#lang racket/base
;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;; Generated Code Do Not Modify
;; package org.allbinary.animation.image

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehaviorFactory.rkt" (AnimationBehaviorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.rkt" (AnimationInterfaceFactoryInterfaceComposite.jnew_1)])
(lazy-require ["../../../../org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.rkt" (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1)])
(lazy-require ["../../../../org/allbinary/animation/IndexedAnimationBehaviorFactory.rkt" (IndexedAnimationBehaviorFactory.jnew_2)])
(lazy-require ["../../../../org/allbinary/animation/image/LazyImageRotationAnimationFactory.rkt" (LazyImageRotationAnimationFactory.jnew_3 LazyImageRotationAnimationFactory.jclassValue LazyImageRotationAnimationFactory.jinit_3)])
(lazy-require ["../../../../org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.rkt" (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6)])
(lazy-require ["../../../../org/allbinary/animation/text/CustomTextAnimationFactory.rkt" (CustomTextAnimationFactory.jnew_3)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GD1SpecialAnimationResources.rkt" (GD1SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory.rkt" (ResourceLoadingLevelFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory.rkt" (GraphicsFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/ScaleProperties.rkt" (ScaleProperties.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["./GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.rkt" (GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.rkt"))

(define GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%
  (class BaseResourceAnimationInterfaceFactoryInterfaceFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")
    (field [f_stringUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_specialAnimationResources JR.null])
    (field [f_scale 0.0])
    (field [f_halfScale 0.0])
    (field [f_scaleTouchButtons 0.0])
    (field [f_animationScale 0])
    (field [f_NaN 0])
    (field [f_angleIncrement 0])
    (field [f_sequenceArray JR.null])
    (define/override (jm_init_1 _level)
    (let ()
      (let/ec jreturn
        (JR.send this jm_init_2 (ImageCacheFactory.jm_getInstance_0) _level))))
    (define/public (jm_init_2 _imageCache _level)
    (let ([_gameTickDisplayInfoSingleton JR.null])
      (let/ec jreturn
        (when (JR.send this jm_isInitialized_0)
            (begin
            (jreturn (void))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton.jm_getInstance_0))
            (JR.send this jm_addBackgroundSpriteAnimations_1 _imageCache)
            (JR.send this jm_addTitleTextObjectAnimations_1 _imageCache)
            (JR.send this jm_addInstruction1TextObjectAnimations_1 _imageCache)
            (JR.send this jm_addInstruction2TextObjectAnimations_1 _imageCache)
            (JR.send this jm_addInstruction1bTextObjectAnimations_1 _imageCache)
            (JR.send (GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_3 (JR.send this jm_getHashtable_0) (JR.send this jm_getRectangleHashtable_0) (JR.send this jm_getRectangleArrayOfArraysHashtable_0)) jm_init_1 (JR.i32 (- 1))))
        (super jm_init_1 _level))))
    (define/public (jm_addBackgroundSpriteAnimations_1 _imageCache)
    (let ([_BackgroundImageArray JR.null][_scaleProperties1 JR.null][_BackgroundAnimationInterfaceFactoryInterfaceArray JR.null][_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_BackgroundLayerInfo JR.null][_rectangleArrayOfArrays JR.null][_hackScale JR.null][_Background1CollisionMask JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _BackgroundImageArray (JR.send (JR.send _imageCache jm_getHashtableP_0) jm_get_1 (JR.get-field f_BACKGROUND_IMAGE_ARRAY_NAME (JR.get-field f_specialAnimationResources this))))
        (if (JR.null? _BackgroundImageArray)
            (begin
            (raise (JR.newException "Exception" "BackgroundImageArray was null (This happens 1 time during the initial loading)")))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "BackgroundImageArray found" this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))))
        (set! _BackgroundAnimationInterfaceFactoryInterfaceArray (vector (let* (
      [janon_m1 (lambda (janonSelf _scaleProperties)
    (let ([_scaleProperties1 JR.null])
      (let/ec jreturn
                (set! _scaleProperties1 (ScaleProperties.jnew_0))
                (set-field! f_shouldScale _scaleProperties1 (get-field f_shouldScale _scaleProperties))
                (set-field! f_scaleX _scaleProperties1 (JR.f32 (/ (JR.f32 (* (get-field f_scaleX _scaleProperties) 116.0)) 100.0)))
                (set-field! f_scaleY _scaleProperties1 (JR.f32 (/ (JR.f32 (* (get-field f_scaleY _scaleProperties) 116.0)) 100.0)))
                (set-field! f_scaleWidth _scaleProperties1 (JR.idiv (JR.i32 (* (get-field f_scaleWidth _scaleProperties) 116)) 100))
                (set-field! f_scaleHeight _scaleProperties1 (JR.idiv (JR.i32 (* (get-field f_scaleHeight _scaleProperties) 116)) 100))
                (send janonSelf jsuper_jm_setInitialScale_1 _scaleProperties1))))]
      [janon (new (class (LazyImageRotationAnimationFactory.jclassValue) (super-new)
        (define/override (jm_setInitialScale_1 _scaleProperties) (janon_m1 janonThis _scaleProperties))
        (define/public (jsuper_jm_setInitialScale_1 jp1) (super jm_setInitialScale_1 jp1))) [jclass "LazyImageRotationAnimationFactory"])])
    (JR.clinitChain (LazyImageRotationAnimationFactory.jclassValue))
    (LazyImageRotationAnimationFactory.jinit_3 janon 2 0 (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (vector-ref _BackgroundImageArray 0) (JR.send (vector-ref _BackgroundImageArray 0) jm_getWidth_0) (JR.send (vector-ref _BackgroundImageArray 0) jm_getHeight_0) (JR.get-field f_angleIncrement this) (IndexedAnimationBehaviorFactory.jnew_2 1 1000) #t))
    janon)))
        (set! _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_BACKGROUND_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _BackgroundAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_BACKGROUND_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _BackgroundLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) 1077 557))
        (JR.send this jm_addRectangle_2 (JR.get-field f_BACKGROUND_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _BackgroundLayerInfo)
        (set! _rectangleArrayOfArrays (JR.newArray JR.null 1 360))
        (set! _hackScale (JR.get-field f_scale this))
        (set! _Background1CollisionMask (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale))) (JR.castIntegral 'INT (JR.f32 (* 0.0 _hackScale)))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 2250 0))) _hackScale))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.i32 (- 1500 0))) _hackScale)))))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (&lt; _index2 1)
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index 360)
                    (let/ec jcontinue
                (vector-set! (vector-ref _rectangleArrayOfArrays _index2) _index _Background1CollisionMask))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.send this jm_addRectangleArrayOfArrays_2 (JR.get-field f_BACKGROUND_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) _rectangleArrayOfArrays))))
    (define/public (jm_addTitleTextObjectAnimations_1 _imageCache)
    (let ([_TitleTextAnimationSize JR.null][_TitleAnimationInterfaceFactoryInterfaceArray JR.null][_TitleProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_TitleLayerInfo JR.null])
      (let/ec jreturn
        (set! _TitleTextAnimationSize (JR.idiv (JR.i32 (* 34 3)) 2))
        (set! _TitleAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Mini Space Invaders" _TitleTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (set! _TitleProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        (JR.send this jm_add_2 (JR.get-field f_TITLE_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _TitleAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_TITLE_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _TitleProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _TitleLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.i32 (* _TitleTextAnimationSize (JR.i32 (- 12 1)))) _TitleTextAnimationSize))
        (JR.send this jm_addRectangle_2 (JR.get-field f_TITLE_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _TitleLayerInfo))))
    (define/public (jm_addInstruction1TextObjectAnimations_1 _imageCache)
    (let ([_Instruction1TextAnimationSize JR.null][_Instruction1AnimationInterfaceFactoryInterfaceArray JR.null][_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_Instruction1LayerInfo JR.null])
      (let/ec jreturn
        (set! _Instruction1TextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (set! _Instruction1AnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Desktop - Left, Right to move base, Ctrl or Space to Fire. " _Instruction1TextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (set! _Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_INSTRUCTION1_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction1AnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _Instruction1LayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.i32 (* _Instruction1TextAnimationSize (JR.i32 (- 12 1)))) _Instruction1TextAnimationSize))
        (JR.send this jm_addRectangle_2 (JR.get-field f_INSTRUCTION1_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _Instruction1LayerInfo))))
    (define/public (jm_addInstruction2TextObjectAnimations_1 _imageCache)
    (let ([_Instruction2TextAnimationSize JR.null][_Instruction2AnimationInterfaceFactoryInterfaceArray JR.null][_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_Instruction2LayerInfo JR.null])
      (let/ec jreturn
        (set! _Instruction2TextAnimationSize (JR.idiv (JR.i32 (* 28 3)) 2))
        (set! _Instruction2AnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Touch or press any key to start." _Instruction2TextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (set! _Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_INSTRUCTION2_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction2AnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _Instruction2LayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.i32 (* _Instruction2TextAnimationSize (JR.i32 (- 12 1)))) _Instruction2TextAnimationSize))
        (JR.send this jm_addRectangle_2 (JR.get-field f_INSTRUCTION2_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _Instruction2LayerInfo))))
    (define/public (jm_addInstruction1bTextObjectAnimations_1 _imageCache)
    (let ([_Instruction1bTextAnimationSize JR.null][_Instruction1bAnimationInterfaceFactoryInterfaceArray JR.null][_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray JR.null][_Instruction1bLayerInfo JR.null])
      (let/ec jreturn
        (set! _Instruction1bTextAnimationSize (JR.idiv (JR.i32 (* 20 3)) 2))
        (set! _Instruction1bAnimationInterfaceFactoryInterfaceArray (vector (CustomTextAnimationFactory.jnew_3 "Mobile - Use touch controls" _Instruction1bTextAnimationSize (AnimationBehaviorFactory.jm_getInstance_0))))
        (set! _Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray (JR.newArray JR.null 0))
        (JR.send this jm_add_2 (JR.get-field f_INSTRUCTION1B_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (AnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction1bAnimationInterfaceFactoryInterfaceArray))
        (JR.send this jm_add_2 (JR.get-field f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME (JR.get-field f_specialAnimationResources this)) (BaseAnimationInterfaceFactoryInterfaceComposite.jnew_1 _Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray))
        (set! _Instruction1bLayerInfo (Rectangle.jnew_3 (JR.send (JR.get-field f_pointFactory this) jm_createXY_2 0 0) (JR.i32 (* _Instruction1bTextAnimationSize (JR.i32 (- 12 1)))) _Instruction1bTextAnimationSize))
        (JR.send this jm_addRectangle_2 (JR.get-field f_INSTRUCTION1B_RECTANGLE_NAME (JR.get-field f_specialAnimationResources this)) _Instruction1bLayerInfo))))
    (define/override (jm_isLoadingLevel_1 _level)
    (let ()
      (let/ec jreturn
        (if (= _level (JR.send (JR.get-field f_LOAD_GAME (ResourceLoadingLevelFactory.jm_getInstance_0)) jm_getLevel_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn (super jm_isLoadingLevel_1 _level)))))))
    (define/override (jm_isFeature_0)
    (let ([_features JR.null])
      (let/ec jreturn
        (set! _features (Features.jm_getInstance_0))
        (if (and (and (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0))) (JR.send _features jm_isFeature_1 (JR.get-field f_IMAGE_TO_ARRAY_GRAPHICS (GraphicsFeatureFactory.jm_getInstance_0)))) (not (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0)))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_addRectangles_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jclassValue) GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)
(JR.registerType "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory%)

(JR.registerClass! GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% BaseResourceAnimationInterfaceFactoryInterfaceFactory% #f)

(define (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
  (BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_4 this "Game Image Animations" (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0) (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_specialAnimationResources this (GD1SpecialAnimationResources.jm_getInstance_0))
    (set-field! f_scale this (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
    (set-field! f_halfScale this (JR.f32 (/ (JR.f32 (JR.get-field f_scale this)) 2.0)))
    (set-field! f_scaleTouchButtons this (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
    (set-field! f_animationScale this 1)
    (set-field! f_NaN this 0)
    (set-field! f_angleIncrement this 1)
    (set-field! f_sequenceArray this (JR.typedArray #\I (vector (JR.i32 (- 1)))))
    (let ()
      (let/ec jreturn
        (void))))
(define (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)
  (JR.clinitChain BaseResourceAnimationInterfaceFactoryInterfaceFactory%)
  (define this (new GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory% [jclass "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"]))
  (GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
