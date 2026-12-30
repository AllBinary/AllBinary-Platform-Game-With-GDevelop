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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageScaleUtil.rkt" (ImageScaleUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationResources.rkt" (GD0SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;Layout name=Phase1
(define GD0SpecialAnimationTouchImageResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0SpecialAnimationTouchImageResources")
    (field [f_imageCopyUtil JR.null])
    (field [f_imageScaleUtil JR.null])
    (field [f_imageCache JR.null])
    (field [f_gdResources JR.null])
    (field [f_animationInterfaceFactoryInterfaceFactory JR.null])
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
(define (GD0SpecialAnimationTouchImageResources.jclassValue) GD0SpecialAnimationTouchImageResources%)
(JR.registerType "GD0SpecialAnimationTouchImageResources" GD0SpecialAnimationTouchImageResources%)

(JR.registerClass! GD0SpecialAnimationTouchImageResources% SpecialAnimation% #f)

(define GD0SpecialAnimationTouchImageResources.jcell_instance 'jnone)
(define (GD0SpecialAnimationTouchImageResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD0SpecialAnimationTouchImageResources.jcell_instance 'jnone) (set! GD0SpecialAnimationTouchImageResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0SpecialAnimationTouchImageResources.jcell_instance)
(define (GD0SpecialAnimationTouchImageResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD0SpecialAnimationTouchImageResources.jcell_instance value))

(define (GD0SpecialAnimationTouchImageResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_imageCopyUtil this (ImageCopyUtil.jm_getInstance_0))
    (set-field! f_imageScaleUtil this (ImageScaleUtil.jm_getInstance_0))
    (set-field! f_imageCache this (ImageCacheFactory.jm_getInstance_0))
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    (set-field! f_animationInterfaceFactoryInterfaceFactory this (GD0SpecialAnimationResources.jm_getInstance_0))
    (let ([_pointFactory JR.null][_hashTable JR.null][_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_size JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _hashTable (JR.send (JR.get-field f_imageCache this) jm_getHashtableP_0))
        (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.f32 1.0))
        (set! _size 0))))
(define (GD0SpecialAnimationTouchImageResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD0SpecialAnimationTouchImageResources% [jclass "GD0SpecialAnimationTouchImageResources"]))
  (GD0SpecialAnimationTouchImageResources.jinit_0 this)
  this)

(define (GD0SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0SpecialAnimationTouchImageResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0SpecialAnimationTouchImageResources.jcell_instance (GD0SpecialAnimationTouchImageResources.jnew_0))))
        (jreturn (GD0SpecialAnimationTouchImageResources.jstatic_instance)))))

(define (GD0SpecialAnimationTouchImageResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD0SpecialAnimationTouchImageResources.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageCopyUtil.rkt" (ImageCopyUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/image/ImageScaleUtil.rkt" (ImageScaleUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationResources.rkt" (GD1SpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/animation/special/SpecialAnimation.rkt"))

;Layout name=Title
(define GD1SpecialAnimationTouchImageResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1SpecialAnimationTouchImageResources")
    (field [f_imageCopyUtil JR.null])
    (field [f_imageScaleUtil JR.null])
    (field [f_imageCache JR.null])
    (field [f_gdResources JR.null])
    (field [f_animationInterfaceFactoryInterfaceFactory JR.null])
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
(define (GD1SpecialAnimationTouchImageResources.jclassValue) GD1SpecialAnimationTouchImageResources%)
(JR.registerType "GD1SpecialAnimationTouchImageResources" GD1SpecialAnimationTouchImageResources%)

(JR.registerClass! GD1SpecialAnimationTouchImageResources% SpecialAnimation% #f)

(define GD1SpecialAnimationTouchImageResources.jcell_instance 'jnone)
(define (GD1SpecialAnimationTouchImageResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GD1SpecialAnimationTouchImageResources.jcell_instance 'jnone) (set! GD1SpecialAnimationTouchImageResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1SpecialAnimationTouchImageResources.jcell_instance)
(define (GD1SpecialAnimationTouchImageResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GD1SpecialAnimationTouchImageResources.jcell_instance value))

(define (GD1SpecialAnimationTouchImageResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_imageCopyUtil this (ImageCopyUtil.jm_getInstance_0))
    (set-field! f_imageScaleUtil this (ImageScaleUtil.jm_getInstance_0))
    (set-field! f_imageCache this (ImageCacheFactory.jm_getInstance_0))
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    (set-field! f_animationInterfaceFactoryInterfaceFactory this (GD1SpecialAnimationResources.jm_getInstance_0))
    (let ([_pointFactory JR.null][_hashTable JR.null][_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_size JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _hashTable (JR.send (JR.get-field f_imageCache this) jm_getHashtableP_0))
        (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
        (set! _scaleLayout 1)
        (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
        (set! _size 0))))
(define (GD1SpecialAnimationTouchImageResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GD1SpecialAnimationTouchImageResources% [jclass "GD1SpecialAnimationTouchImageResources"]))
  (GD1SpecialAnimationTouchImageResources.jinit_0 this)
  this)

(define (GD1SpecialAnimationTouchImageResources.jm_getInstanceOrCreate_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1SpecialAnimationTouchImageResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1SpecialAnimationTouchImageResources.jcell_instance (GD1SpecialAnimationTouchImageResources.jnew_0))))
        (jreturn (GD1SpecialAnimationTouchImageResources.jstatic_instance)))))

(define (GD1SpecialAnimationTouchImageResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GD1SpecialAnimationTouchImageResources.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
