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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;instancesAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/special/SpecialAnimation.rkt")
(lazy-require ["../../../../org/allbinary/animation/AnimationBehavior.rkt" (AnimationBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.rkt" (GDGlobalSpecialAnimationResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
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

;Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
(define GDGlobalSpecialAnimationImageResources%
  (class SpecialAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGlobalSpecialAnimationImageResources")
    (field [f_imageCopyUtil JR.null])
    (field [f_imageScaleUtil JR.null])
    (field [f_imageCache JR.null])
    (field [f_gdResources JR.null])
    (field [f_animationInterfaceFactoryInterfaceFactory JR.null])
    (field [f_platformAssetManager JR.null])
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
(define (GDGlobalSpecialAnimationImageResources.jclassValue) GDGlobalSpecialAnimationImageResources%)
(JR.registerType "GDGlobalSpecialAnimationImageResources" GDGlobalSpecialAnimationImageResources%)

(JR.registerClass! GDGlobalSpecialAnimationImageResources% SpecialAnimation% #f)

(define GDGlobalSpecialAnimationImageResources.jcell_instance 'jnone)
(define (GDGlobalSpecialAnimationImageResources.jstatic_instance)
  (JR.clinitChain SpecialAnimation%)
  (when (eq? GDGlobalSpecialAnimationImageResources.jcell_instance 'jnone) (set! GDGlobalSpecialAnimationImageResources.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GDGlobalSpecialAnimationImageResources.jcell_instance)
(define (GDGlobalSpecialAnimationImageResources.jsetstatic_instance value)
  (JR.clinitChain SpecialAnimation%) (set! GDGlobalSpecialAnimationImageResources.jcell_instance value))

(define (GDGlobalSpecialAnimationImageResources.jinit_0 this)
  (SpecialAnimation.jinit_1 this (AnimationBehavior.jm_getInstance_0))
    (set-field! f_imageCopyUtil this (ImageCopyUtil.jm_getInstance_0))
    (set-field! f_imageScaleUtil this (ImageScaleUtil.jm_getInstance_0))
    (set-field! f_imageCache this (ImageCacheFactory.jm_getInstance_0))
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    (set-field! f_animationInterfaceFactoryInterfaceFactory this (GDGlobalSpecialAnimationResources.jm_getInstance_0))
    (set-field! f_platformAssetManager this (PlatformAssetManager.jm_getInstance_0))
    (let ([_pointFactory JR.null][_hashTable JR.null][_scale JR.null][_size JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _hashTable (JR.send (JR.get-field f_imageCache this) jm_getHashtableP_0))
        (set! _scale (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
        (set! _size 0))))
(define (GDGlobalSpecialAnimationImageResources.jnew_0)
  (JR.clinitChain SpecialAnimation%)
  (define this (new GDGlobalSpecialAnimationImageResources% [jclass "GDGlobalSpecialAnimationImageResources"]))
  (GDGlobalSpecialAnimationImageResources.jinit_0 this)
  this)

(define (GDGlobalSpecialAnimationImageResources.jm_getInstanceOrCreate_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (when (eq? (GDGlobalSpecialAnimationImageResources.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GDGlobalSpecialAnimationImageResources.jcell_instance (GDGlobalSpecialAnimationImageResources.jnew_0))))
        (jreturn (GDGlobalSpecialAnimationImageResources.jstatic_instance)))))

(define (GDGlobalSpecialAnimationImageResources.jm_getInstance_0)
  (JR.clinitChain SpecialAnimation%)
    (let ()
      (let/ec jreturn
        (jreturn (GDGlobalSpecialAnimationImageResources.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
