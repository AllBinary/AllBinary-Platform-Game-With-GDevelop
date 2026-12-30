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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Phase1
(define GD0Game0CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0Game0CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_ShipX JR.null][_ShipY JR.null][_Ship JR.null][_index JR.null][_stringBuilder JR.null][_ShipGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT (JR.send (JR.get-field f_ShipRectangle _imageResources) jm_getWidth_0)))
                (set! _height (JR.castIntegral 'INT (JR.send (JR.get-field f_ShipRectangle _imageResources) jm_getHeight_0)))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _ShipX (JR.castIntegral 'INT _tempX))
                (set! _ShipY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Ship (JR.send (JR.get-field f_ShipGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_SHIP_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Ship jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _ShipX _ShipY 201)
                (JR.set-field! f_customScale _Ship _customScale)
                (set! _index (JR.send (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _ShipGDGameLayer (JR.send (JR.get-field f_ShipGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_SHIP_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Ship _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _ShipGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _ShipGDGameLayer)
                (JR.send (JR.get-field f_ShipGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _ShipGDGameLayer)
                (JR.send _ShipGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _ShipGDGameLayer)))))))))
(define (GD0Game0CreateInstance.jclassValue) GD0Game0CreateInstance%)
(JR.registerType "GD0Game0CreateInstance" GD0Game0CreateInstance%)

(define GD0Game0CreateInstance.jcell_instance 'jnone)
(define (GD0Game0CreateInstance.jstatic_instance)
  (when (eq? GD0Game0CreateInstance.jcell_instance 'jnone) (set! GD0Game0CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0Game0CreateInstance.jcell_instance)
(define (GD0Game0CreateInstance.jsetstatic_instance value) (set! GD0Game0CreateInstance.jcell_instance value))

(define (GD0Game0CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD0Game0CreateInstance.jnew_0)
  (define this (new GD0Game0CreateInstance% [jclass "GD0Game0CreateInstance"]))
  (GD0Game0CreateInstance.jinit_0 this)
  this)

(define (GD0Game0CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0Game0CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0Game0CreateInstance.jcell_instance (GD0Game0CreateInstance.jnew_0))))
        (jreturn (GD0Game0CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#lang racket/base
;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Phase1
(define GD0Game1CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0Game1CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_LeftX JR.null][_LeftY JR.null][_Left JR.null][_index JR.null][_stringBuilder JR.null][_LeftGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT 128))
                (set! _height (JR.castIntegral 'INT 128))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _LeftX (JR.castIntegral 'INT _tempX))
                (set! _LeftY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Left (JR.send (JR.get-field f_LeftGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_LEFT_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Left jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _LeftX _LeftY 604)
                (JR.set-field! f_customScale _Left _customScale)
                (set! _index (JR.send (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _LeftGDGameLayer (JR.send (JR.get-field f_LeftGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_LEFT_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Left _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _LeftGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _LeftGDGameLayer)
                (JR.send (JR.get-field f_LeftGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _LeftGDGameLayer)
                (JR.send _LeftGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _LeftGDGameLayer)))))))))
(define (GD0Game1CreateInstance.jclassValue) GD0Game1CreateInstance%)
(JR.registerType "GD0Game1CreateInstance" GD0Game1CreateInstance%)

(define GD0Game1CreateInstance.jcell_instance 'jnone)
(define (GD0Game1CreateInstance.jstatic_instance)
  (when (eq? GD0Game1CreateInstance.jcell_instance 'jnone) (set! GD0Game1CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0Game1CreateInstance.jcell_instance)
(define (GD0Game1CreateInstance.jsetstatic_instance value) (set! GD0Game1CreateInstance.jcell_instance value))

(define (GD0Game1CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD0Game1CreateInstance.jnew_0)
  (define this (new GD0Game1CreateInstance% [jclass "GD0Game1CreateInstance"]))
  (GD0Game1CreateInstance.jinit_0 this)
  this)

(define (GD0Game1CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0Game1CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0Game1CreateInstance.jcell_instance (GD0Game1CreateInstance.jnew_0))))
        (jreturn (GD0Game1CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#lang racket/base
;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Phase1
(define GD0Game2CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0Game2CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_RightX JR.null][_RightY JR.null][_Right JR.null][_index JR.null][_stringBuilder JR.null][_RightGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT 128))
                (set! _height (JR.castIntegral 'INT 128))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _RightX (JR.castIntegral 'INT _tempX))
                (set! _RightY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Right (JR.send (JR.get-field f_RightGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_RIGHT_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Right jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _RightX _RightY 604)
                (JR.set-field! f_customScale _Right _customScale)
                (set! _index (JR.send (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _RightGDGameLayer (JR.send (JR.get-field f_RightGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_RIGHT_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Right _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _RightGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _RightGDGameLayer)
                (JR.send (JR.get-field f_RightGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _RightGDGameLayer)
                (JR.send _RightGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _RightGDGameLayer)))))))))
(define (GD0Game2CreateInstance.jclassValue) GD0Game2CreateInstance%)
(JR.registerType "GD0Game2CreateInstance" GD0Game2CreateInstance%)

(define GD0Game2CreateInstance.jcell_instance 'jnone)
(define (GD0Game2CreateInstance.jstatic_instance)
  (when (eq? GD0Game2CreateInstance.jcell_instance 'jnone) (set! GD0Game2CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0Game2CreateInstance.jcell_instance)
(define (GD0Game2CreateInstance.jsetstatic_instance value) (set! GD0Game2CreateInstance.jcell_instance value))

(define (GD0Game2CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD0Game2CreateInstance.jnew_0)
  (define this (new GD0Game2CreateInstance% [jclass "GD0Game2CreateInstance"]))
  (GD0Game2CreateInstance.jinit_0 this)
  this)

(define (GD0Game2CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0Game2CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0Game2CreateInstance.jcell_instance (GD0Game2CreateInstance.jnew_0))))
        (jreturn (GD0Game2CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#lang racket/base
;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Phase1
(define GD0Game3CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0Game3CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_FireX JR.null][_FireY JR.null][_Fire JR.null][_index JR.null][_stringBuilder JR.null][_FireGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT 128))
                (set! _height (JR.castIntegral 'INT 128))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _FireX (JR.castIntegral 'INT _tempX))
                (set! _FireY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Fire (JR.send (JR.get-field f_FireGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_FIRE_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Fire jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _FireX _FireY 604)
                (JR.set-field! f_customScale _Fire _customScale)
                (set! _index (JR.send (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _FireGDGameLayer (JR.send (JR.get-field f_FireGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_FIRE_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Fire _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _FireGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _FireGDGameLayer)
                (JR.send (JR.get-field f_FireGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _FireGDGameLayer)
                (JR.send _FireGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _FireGDGameLayer)))))))))
(define (GD0Game3CreateInstance.jclassValue) GD0Game3CreateInstance%)
(JR.registerType "GD0Game3CreateInstance" GD0Game3CreateInstance%)

(define GD0Game3CreateInstance.jcell_instance 'jnone)
(define (GD0Game3CreateInstance.jstatic_instance)
  (when (eq? GD0Game3CreateInstance.jcell_instance 'jnone) (set! GD0Game3CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0Game3CreateInstance.jcell_instance)
(define (GD0Game3CreateInstance.jsetstatic_instance value) (set! GD0Game3CreateInstance.jcell_instance value))

(define (GD0Game3CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD0Game3CreateInstance.jnew_0)
  (define this (new GD0Game3CreateInstance% [jclass "GD0Game3CreateInstance"]))
  (GD0Game3CreateInstance.jinit_0 this)
  this)

(define (GD0Game3CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0Game3CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0Game3CreateInstance.jcell_instance (GD0Game3CreateInstance.jnew_0))))
        (jreturn (GD0Game3CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#lang racket/base
;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Phase1
(define GD0Game4CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0Game4CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_CountX JR.null][_CountY JR.null][_Count JR.null][_index JR.null][_stringBuilder JR.null][_CountGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT (JR.send (JR.get-field f_CountRectangle _imageResources) jm_getWidth_0)))
                (set! _height (JR.castIntegral 'INT (JR.send (JR.get-field f_CountRectangle _imageResources) jm_getHeight_0)))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _CountX (JR.castIntegral 'INT _tempX))
                (set! _CountY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Count (JR.send (JR.get-field f_CountGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_COUNT_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Count jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _CountX _CountY 202)
                (JR.set-field! f_customScale _Count _customScale)
                (set! _index (JR.send (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _CountGDGameLayer (JR.send (JR.get-field f_CountGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_COUNT_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Count _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _CountGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_CountGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _CountGDGameLayer)
                (JR.send (JR.get-field f_CountGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _CountGDGameLayer)
                (JR.send _CountGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _CountGDGameLayer)))))))))
(define (GD0Game4CreateInstance.jclassValue) GD0Game4CreateInstance%)
(JR.registerType "GD0Game4CreateInstance" GD0Game4CreateInstance%)

(define GD0Game4CreateInstance.jcell_instance 'jnone)
(define (GD0Game4CreateInstance.jstatic_instance)
  (when (eq? GD0Game4CreateInstance.jcell_instance 'jnone) (set! GD0Game4CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0Game4CreateInstance.jcell_instance)
(define (GD0Game4CreateInstance.jsetstatic_instance value) (set! GD0Game4CreateInstance.jcell_instance value))

(define (GD0Game4CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD0Game4CreateInstance.jnew_0)
  (define this (new GD0Game4CreateInstance% [jclass "GD0Game4CreateInstance"]))
  (GD0Game4CreateInstance.jinit_0 this)
  this)

(define (GD0Game4CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0Game4CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0Game4CreateInstance.jcell_instance (GD0Game4CreateInstance.jnew_0))))
        (jreturn (GD0Game4CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#lang racket/base
;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Phase1
(define GD0Game5CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0Game5CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_ScoreNUMX JR.null][_ScoreNUMY JR.null][_ScoreNUM JR.null][_index JR.null][_stringBuilder JR.null][_ScoreNUMGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT 89))
                (set! _height (JR.castIntegral 'INT 20))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _ScoreNUMX (JR.castIntegral 'INT _tempX))
                (set! _ScoreNUMY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _ScoreNUM (JR.send (JR.get-field f_ScoreNUMGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_SCORENUM_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _ScoreNUM jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _ScoreNUMX _ScoreNUMY 202)
                (JR.set-field! f_customScale _ScoreNUM _customScale)
                (set! _index (JR.send (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _ScoreNUMGDGameLayer (JR.send (JR.get-field f_ScoreNUMGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_SCORENUM_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _ScoreNUM _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _ScoreNUMGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_ScoreNUMGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _ScoreNUMGDGameLayer)
                (JR.send (JR.get-field f_ScoreNUMGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _ScoreNUMGDGameLayer)
                (JR.send _ScoreNUMGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _ScoreNUMGDGameLayer)))))))))
(define (GD0Game5CreateInstance.jclassValue) GD0Game5CreateInstance%)
(JR.registerType "GD0Game5CreateInstance" GD0Game5CreateInstance%)

(define GD0Game5CreateInstance.jcell_instance 'jnone)
(define (GD0Game5CreateInstance.jstatic_instance)
  (when (eq? GD0Game5CreateInstance.jcell_instance 'jnone) (set! GD0Game5CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0Game5CreateInstance.jcell_instance)
(define (GD0Game5CreateInstance.jsetstatic_instance value) (set! GD0Game5CreateInstance.jcell_instance value))

(define (GD0Game5CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD0Game5CreateInstance.jnew_0)
  (define this (new GD0Game5CreateInstance% [jclass "GD0Game5CreateInstance"]))
  (GD0Game5CreateInstance.jinit_0 this)
  this)

(define (GD0Game5CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0Game5CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0Game5CreateInstance.jcell_instance (GD0Game5CreateInstance.jnew_0))))
        (jreturn (GD0Game5CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#lang racket/base
;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Phase1
(define GD0Game6CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0Game6CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_ScoreTEXTX JR.null][_ScoreTEXTY JR.null][_ScoreTEXT JR.null][_index JR.null][_stringBuilder JR.null][_ScoreTEXTGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT (JR.send (JR.get-field f_ScoreTEXTRectangle _imageResources) jm_getWidth_0)))
                (set! _height (JR.castIntegral 'INT (JR.send (JR.get-field f_ScoreTEXTRectangle _imageResources) jm_getHeight_0)))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _ScoreTEXTX (JR.castIntegral 'INT _tempX))
                (set! _ScoreTEXTY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _ScoreTEXT (JR.send (JR.get-field f_ScoreTEXTGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_SCORETEXT_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _ScoreTEXT jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _ScoreTEXTX _ScoreTEXTY 202)
                (JR.set-field! f_customScale _ScoreTEXT _customScale)
                (set! _index (JR.send (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _ScoreTEXTGDGameLayer (JR.send (JR.get-field f_ScoreTEXTGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_SCORETEXT_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _ScoreTEXT _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _ScoreTEXTGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_ScoreTEXTGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _ScoreTEXTGDGameLayer)
                (JR.send (JR.get-field f_ScoreTEXTGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _ScoreTEXTGDGameLayer)
                (JR.send _ScoreTEXTGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _ScoreTEXTGDGameLayer)))))))))
(define (GD0Game6CreateInstance.jclassValue) GD0Game6CreateInstance%)
(JR.registerType "GD0Game6CreateInstance" GD0Game6CreateInstance%)

(define GD0Game6CreateInstance.jcell_instance 'jnone)
(define (GD0Game6CreateInstance.jstatic_instance)
  (when (eq? GD0Game6CreateInstance.jcell_instance 'jnone) (set! GD0Game6CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0Game6CreateInstance.jcell_instance)
(define (GD0Game6CreateInstance.jsetstatic_instance value) (set! GD0Game6CreateInstance.jcell_instance value))

(define (GD0Game6CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD0Game6CreateInstance.jnew_0)
  (define this (new GD0Game6CreateInstance% [jclass "GD0Game6CreateInstance"]))
  (GD0Game6CreateInstance.jinit_0 this)
  this)

(define (GD0Game6CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0Game6CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0Game6CreateInstance.jcell_instance (GD0Game6CreateInstance.jnew_0))))
        (jreturn (GD0Game6CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>#lang racket/base
;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Phase1
(define GD0Game7CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0Game7CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_BombTextNUMX JR.null][_BombTextNUMY JR.null][_BombTextNUM JR.null][_index JR.null][_stringBuilder JR.null][_BombTextNUMGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT (JR.send (JR.get-field f_BombTextNUMRectangle _imageResources) jm_getWidth_0)))
                (set! _height (JR.castIntegral 'INT (JR.send (JR.get-field f_BombTextNUMRectangle _imageResources) jm_getHeight_0)))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _BombTextNUMX (JR.castIntegral 'INT _tempX))
                (set! _BombTextNUMY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _BombTextNUM (JR.send (JR.get-field f_BombTextNUMGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_BOMBTEXTNUM_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _BombTextNUM jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _BombTextNUMX _BombTextNUMY 202)
                (JR.set-field! f_customScale _BombTextNUM _customScale)
                (set! _index (JR.send (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _BombTextNUMGDGameLayer (JR.send (JR.get-field f_BombTextNUMGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_BOMBTEXTNUM_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _BombTextNUM _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _BombTextNUMGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_BombTextNUMGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _BombTextNUMGDGameLayer)
                (JR.send (JR.get-field f_BombTextNUMGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _BombTextNUMGDGameLayer)
                (JR.send _BombTextNUMGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _BombTextNUMGDGameLayer)))))))))
(define (GD0Game7CreateInstance.jclassValue) GD0Game7CreateInstance%)
(JR.registerType "GD0Game7CreateInstance" GD0Game7CreateInstance%)

(define GD0Game7CreateInstance.jcell_instance 'jnone)
(define (GD0Game7CreateInstance.jstatic_instance)
  (when (eq? GD0Game7CreateInstance.jcell_instance 'jnone) (set! GD0Game7CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0Game7CreateInstance.jcell_instance)
(define (GD0Game7CreateInstance.jsetstatic_instance value) (set! GD0Game7CreateInstance.jcell_instance value))

(define (GD0Game7CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD0Game7CreateInstance.jnew_0)
  (define this (new GD0Game7CreateInstance% [jclass "GD0Game7CreateInstance"]))
  (GD0Game7CreateInstance.jinit_0 this)
  this)

(define (GD0Game7CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0Game7CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0Game7CreateInstance.jcell_instance (GD0Game7CreateInstance.jnew_0))))
        (jreturn (GD0Game7CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>#lang racket/base
;;layoutIndex=0
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD0LayoutUtil.rkt" (GD0LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Phase1
(define GD0Game8CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0Game8CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_BackgroundX JR.null][_BackgroundY JR.null][_Background JR.null][_index JR.null][_stringBuilder JR.null][_BackgroundGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD0LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.f32 1.0))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT 1000))
                (set! _height (JR.castIntegral 'INT 600))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* (JR.f32 (JR.i32 (- 35))) _baseLayerScale)))
                (set! _tempY (JR.f32 (* (JR.f32 (JR.i32 (- 32))) _baseLayerScale)))
                (set! _BackgroundX (JR.castIntegral 'INT _tempX))
                (set! _BackgroundY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Background (JR.send (JR.get-field f_BackgroundGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_BACKGROUND_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Background jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _BackgroundX _BackgroundY 0)
                (JR.set-field! f_customScale _Background _customScale)
                (set! _index (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _BackgroundGDGameLayer (JR.send (JR.get-field f_BackgroundGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_BACKGROUND_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Background _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _BackgroundGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _BackgroundGDGameLayer)
                (JR.send (JR.get-field f_BackgroundGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _BackgroundGDGameLayer)
                (JR.send _BackgroundGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _BackgroundGDGameLayer)))))))))
(define (GD0Game8CreateInstance.jclassValue) GD0Game8CreateInstance%)
(JR.registerType "GD0Game8CreateInstance" GD0Game8CreateInstance%)

(define GD0Game8CreateInstance.jcell_instance 'jnone)
(define (GD0Game8CreateInstance.jstatic_instance)
  (when (eq? GD0Game8CreateInstance.jcell_instance 'jnone) (set! GD0Game8CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0Game8CreateInstance.jcell_instance)
(define (GD0Game8CreateInstance.jsetstatic_instance value) (set! GD0Game8CreateInstance.jcell_instance value))

(define (GD0Game8CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD0Game8CreateInstance.jnew_0)
  (define this (new GD0Game8CreateInstance% [jclass "GD0Game8CreateInstance"]))
  (GD0Game8CreateInstance.jinit_0 this)
  this)

(define (GD0Game8CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0Game8CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0Game8CreateInstance.jcell_instance (GD0Game8CreateInstance.jnew_0))))
        (jreturn (GD0Game8CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>#lang racket/base
;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Title
(define GD1Game0CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1Game0CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_TitleX JR.null][_TitleY JR.null][_Title JR.null][_index JR.null][_stringBuilder JR.null][_TitleGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT 339))
                (set! _height (JR.castIntegral 'INT 40))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _TitleX (JR.castIntegral 'INT _tempX))
                (set! _TitleY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Title (JR.send (JR.get-field f_TitleGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_TITLE_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Title jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _TitleX _TitleY 201)
                (JR.set-field! f_customScale _Title _customScale)
                (set! _index (JR.send (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _TitleGDGameLayer (JR.send (JR.get-field f_TitleGDGameLayerFactory _resources) jm_create_6 1 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_TITLE_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Title _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _TitleGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_TitleGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _TitleGDGameLayer)
                (JR.send (JR.get-field f_TitleGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _TitleGDGameLayer)
                (JR.send _TitleGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _TitleGDGameLayer)))))))))
(define (GD1Game0CreateInstance.jclassValue) GD1Game0CreateInstance%)
(JR.registerType "GD1Game0CreateInstance" GD1Game0CreateInstance%)

(define GD1Game0CreateInstance.jcell_instance 'jnone)
(define (GD1Game0CreateInstance.jstatic_instance)
  (when (eq? GD1Game0CreateInstance.jcell_instance 'jnone) (set! GD1Game0CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1Game0CreateInstance.jcell_instance)
(define (GD1Game0CreateInstance.jsetstatic_instance value) (set! GD1Game0CreateInstance.jcell_instance value))

(define (GD1Game0CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD1Game0CreateInstance.jnew_0)
  (define this (new GD1Game0CreateInstance% [jclass "GD1Game0CreateInstance"]))
  (GD1Game0CreateInstance.jinit_0 this)
  this)

(define (GD1Game0CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1Game0CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1Game0CreateInstance.jcell_instance (GD1Game0CreateInstance.jnew_0))))
        (jreturn (GD1Game0CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>#lang racket/base
;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Title
(define GD1Game1CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1Game1CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_Instruction2X JR.null][_Instruction2Y JR.null][_Instruction2 JR.null][_index JR.null][_stringBuilder JR.null][_Instruction2GDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT (JR.send (JR.get-field f_Instruction2Rectangle _imageResources) jm_getWidth_0)))
                (set! _height (JR.castIntegral 'INT (JR.send (JR.get-field f_Instruction2Rectangle _imageResources) jm_getHeight_0)))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _Instruction2X (JR.castIntegral 'INT _tempX))
                (set! _Instruction2Y (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Instruction2 (JR.send (JR.get-field f_Instruction2GDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_INSTRUCTION2_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Instruction2 jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _Instruction2X _Instruction2Y 202)
                (JR.set-field! f_customScale _Instruction2 _customScale)
                (set! _index (JR.send (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _Instruction2GDGameLayer (JR.send (JR.get-field f_Instruction2GDGameLayerFactory _resources) jm_create_6 1 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_INSTRUCTION2_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Instruction2 _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _Instruction2GDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_Instruction2GDGameLayerList (JR.get-field f_globals this)) jm_add_1 _Instruction2GDGameLayer)
                (JR.send (JR.get-field f_Instruction2GDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _Instruction2GDGameLayer)
                (JR.send _Instruction2GDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _Instruction2GDGameLayer)))))))))
(define (GD1Game1CreateInstance.jclassValue) GD1Game1CreateInstance%)
(JR.registerType "GD1Game1CreateInstance" GD1Game1CreateInstance%)

(define GD1Game1CreateInstance.jcell_instance 'jnone)
(define (GD1Game1CreateInstance.jstatic_instance)
  (when (eq? GD1Game1CreateInstance.jcell_instance 'jnone) (set! GD1Game1CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1Game1CreateInstance.jcell_instance)
(define (GD1Game1CreateInstance.jsetstatic_instance value) (set! GD1Game1CreateInstance.jcell_instance value))

(define (GD1Game1CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD1Game1CreateInstance.jnew_0)
  (define this (new GD1Game1CreateInstance% [jclass "GD1Game1CreateInstance"]))
  (GD1Game1CreateInstance.jinit_0 this)
  this)

(define (GD1Game1CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1Game1CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1Game1CreateInstance.jcell_instance (GD1Game1CreateInstance.jnew_0))))
        (jreturn (GD1Game1CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>#lang racket/base
;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Title
(define GD1Game2CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1Game2CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_BackgroundX JR.null][_BackgroundY JR.null][_Background JR.null][_index JR.null][_stringBuilder JR.null][_BackgroundGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT 1077))
                (set! _height (JR.castIntegral 'INT 557))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* (JR.f32 (JR.i32 (- 15))) _baseLayerScale)))
                (set! _tempY (JR.f32 (* (JR.f32 (JR.i32 (- 14))) _baseLayerScale)))
                (set! _BackgroundX (JR.castIntegral 'INT _tempX))
                (set! _BackgroundY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Background (JR.send (JR.get-field f_BackgroundGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_BACKGROUND_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Background jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _BackgroundX _BackgroundY 197)
                (JR.set-field! f_customScale _Background _customScale)
                (set! _index (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _BackgroundGDGameLayer (JR.send (JR.get-field f_BackgroundGDGameLayerFactory _resources) jm_create_6 1 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_BACKGROUND_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Background _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _BackgroundGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _BackgroundGDGameLayer)
                (JR.send (JR.get-field f_BackgroundGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _BackgroundGDGameLayer)
                (JR.send _BackgroundGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _BackgroundGDGameLayer)))))))))
(define (GD1Game2CreateInstance.jclassValue) GD1Game2CreateInstance%)
(JR.registerType "GD1Game2CreateInstance" GD1Game2CreateInstance%)

(define GD1Game2CreateInstance.jcell_instance 'jnone)
(define (GD1Game2CreateInstance.jstatic_instance)
  (when (eq? GD1Game2CreateInstance.jcell_instance 'jnone) (set! GD1Game2CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1Game2CreateInstance.jcell_instance)
(define (GD1Game2CreateInstance.jsetstatic_instance value) (set! GD1Game2CreateInstance.jcell_instance value))

(define (GD1Game2CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD1Game2CreateInstance.jnew_0)
  (define this (new GD1Game2CreateInstance% [jclass "GD1Game2CreateInstance"]))
  (GD1Game2CreateInstance.jinit_0 this)
  this)

(define (GD1Game2CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1Game2CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1Game2CreateInstance.jcell_instance (GD1Game2CreateInstance.jnew_0))))
        (jreturn (GD1Game2CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>#lang racket/base
;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Title
(define GD1Game3CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1Game3CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_Instruction1X JR.null][_Instruction1Y JR.null][_Instruction1 JR.null][_index JR.null][_stringBuilder JR.null][_Instruction1GDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT (JR.send (JR.get-field f_Instruction1Rectangle _imageResources) jm_getWidth_0)))
                (set! _height (JR.castIntegral 'INT (JR.send (JR.get-field f_Instruction1Rectangle _imageResources) jm_getHeight_0)))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _Instruction1X (JR.castIntegral 'INT _tempX))
                (set! _Instruction1Y (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Instruction1 (JR.send (JR.get-field f_Instruction1GDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_INSTRUCTION1_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Instruction1 jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _Instruction1X _Instruction1Y 204)
                (JR.set-field! f_customScale _Instruction1 _customScale)
                (set! _index (JR.send (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _Instruction1GDGameLayer (JR.send (JR.get-field f_Instruction1GDGameLayerFactory _resources) jm_create_6 1 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_INSTRUCTION1_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Instruction1 _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _Instruction1GDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_Instruction1GDGameLayerList (JR.get-field f_globals this)) jm_add_1 _Instruction1GDGameLayer)
                (JR.send (JR.get-field f_Instruction1GDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _Instruction1GDGameLayer)
                (JR.send _Instruction1GDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _Instruction1GDGameLayer)))))))))
(define (GD1Game3CreateInstance.jclassValue) GD1Game3CreateInstance%)
(JR.registerType "GD1Game3CreateInstance" GD1Game3CreateInstance%)

(define GD1Game3CreateInstance.jcell_instance 'jnone)
(define (GD1Game3CreateInstance.jstatic_instance)
  (when (eq? GD1Game3CreateInstance.jcell_instance 'jnone) (set! GD1Game3CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1Game3CreateInstance.jcell_instance)
(define (GD1Game3CreateInstance.jsetstatic_instance value) (set! GD1Game3CreateInstance.jcell_instance value))

(define (GD1Game3CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD1Game3CreateInstance.jnew_0)
  (define this (new GD1Game3CreateInstance% [jclass "GD1Game3CreateInstance"]))
  (GD1Game3CreateInstance.jinit_0 this)
  this)

(define (GD1Game3CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1Game3CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1Game3CreateInstance.jcell_instance (GD1Game3CreateInstance.jnew_0))))
        (jreturn (GD1Game3CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>#lang racket/base
;;layoutIndex=1
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDConfig.rkt" (GDConfig.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["./GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["./GD1LayoutUtil.rkt" (GD1LayoutUtil.jm_getInstance_0)])
(lazy-require ["./ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(provide (all-defined-out))

;CreateInstance name=Title
(define GD1Game4CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1Game4CreateInstance")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_globals JR.null])
    (field [f_gdObjectsFactory JR.null])
    (define/public (jm_init_2 _imageResources _resources)
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_Instruction1bX JR.null][_Instruction1bY JR.null][_Instruction1b JR.null][_index JR.null][_stringBuilder JR.null][_Instruction1bGDGameLayer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (set! _scale (JR.get-field f_scale (GD1LayoutUtil.jm_getInstance_0)))
            (set! _scaleLayout 1)
            (set! _scaleTouchButtons (JR.send (GDConfig.jm_getInstance_0) jm_getGameScale_3 (JR.f32 1.0) (JR.f32 1.0) (JR.f32 1.0)))
            (set! _baseLayerScale _scale)
            (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
            (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
            (when #t
                (begin
                (set! _width (JR.castIntegral 'INT (JR.send (JR.get-field f_Instruction1bRectangle _imageResources) jm_getWidth_0)))
                (set! _height (JR.castIntegral 'INT (JR.send (JR.get-field f_Instruction1bRectangle _imageResources) jm_getHeight_0)))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _Instruction1bX (JR.castIntegral 'INT _tempX))
                (set! _Instruction1bY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Instruction1b (JR.send (JR.get-field f_Instruction1bGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_INSTRUCTION1B_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Instruction1b jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _Instruction1bX _Instruction1bY 205)
                (JR.set-field! f_customScale _Instruction1b _customScale)
                (set! _index (JR.send (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _Instruction1bGDGameLayer (JR.send (JR.get-field f_Instruction1bGDGameLayerFactory _resources) jm_create_6 1 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_INSTRUCTION1B_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Instruction1b _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _Instruction1bGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_Instruction1bGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _Instruction1bGDGameLayer)
                (JR.send (JR.get-field f_Instruction1bGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _Instruction1bGDGameLayer)
                (JR.send _Instruction1bGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _Instruction1bGDGameLayer)))))))))
(define (GD1Game4CreateInstance.jclassValue) GD1Game4CreateInstance%)
(JR.registerType "GD1Game4CreateInstance" GD1Game4CreateInstance%)

(define GD1Game4CreateInstance.jcell_instance 'jnone)
(define (GD1Game4CreateInstance.jstatic_instance)
  (when (eq? GD1Game4CreateInstance.jcell_instance 'jnone) (set! GD1Game4CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1Game4CreateInstance.jcell_instance)
(define (GD1Game4CreateInstance.jsetstatic_instance value) (set! GD1Game4CreateInstance.jcell_instance value))

(define (GD1Game4CreateInstance.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (GD1Game4CreateInstance.jnew_0)
  (define this (new GD1Game4CreateInstance% [jclass "GD1Game4CreateInstance"]))
  (GD1Game4CreateInstance.jinit_0 this)
  this)

(define (GD1Game4CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1Game4CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1Game4CreateInstance.jcell_instance (GD1Game4CreateInstance.jnew_0))))
        (jreturn (GD1Game4CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
