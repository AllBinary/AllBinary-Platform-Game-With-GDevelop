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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;externalLayouts - externalLayoutsGDNodes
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
(define GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance")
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
    (let ([_scale JR.null][_scaleLayout JR.null][_scaleTouchButtons JR.null][_baseLayerScale JR.null][_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_width JR.null][_height JR.null][_customScale JR.null][_tempX JR.null][_tempY JR.null][_BaseX JR.null][_BaseY JR.null][_Base JR.null][_index JR.null][_stringBuilder JR.null][_BaseGDGameLayer JR.null])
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
                (set! _width (JR.castIntegral 'INT (JR.send (JR.get-field f_BaseRectangle _imageResources) jm_getWidth_0)))
                (set! _height (JR.castIntegral 'INT (JR.send (JR.get-field f_BaseRectangle _imageResources) jm_getHeight_0)))
                (set! _customScale (JR.f32 1.0))
                (set! _tempX (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _tempY (JR.f32 (* </xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text> _baseLayerScale)))
                (set! _BaseX (JR.castIntegral 'INT _tempX))
                (set! _BaseY (JR.castIntegral 'INT _tempY))
                (when (eq? (JR.get-field f_objectArray (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this))) (JR.get-field f_NULL_OBJECT_ARRAY (JR.get-field f_nullUtil this)))
                    (begin
                    (JR.send (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)) jm_ensureCapacity_1 1)))
                (set! _Base (JR.send (JR.get-field f_BaseGDObjectFactory (JR.get-field f_gdObjectsFactory this)) jm_get_3 _width _height (JR.get-field f_BASE_OBJECT_NAME (JR.get-field f_globals this))))
                (JR.send _Base jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _BaseX _BaseY 201)
                (JR.set-field! f_customScale _Base _customScale)
                (set! _index (JR.send (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)) jm_size_0))
                (set! _stringBuilder (StringMaker.jnew_0))
                (set! _BaseGDGameLayer (JR.send (JR.get-field f_BaseGDGameLayerFactory _resources) jm_create_6 0 (JR.send (JR.send (JR.send (JR.send _stringBuilder jm_append_1 (JR.get-field f_BASE_OBJECT_NAME (JR.get-field f_globals this))) jm_append_1 (JR.get-field f_UNDERSCORE (CommonSeps.jm_getInstance_0))) jm_appendint_1 _index) jm_toString_0) _Base _scale _scale (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)))
                (JR.send _BaseGDGameLayer jm_setAllBinaryGameLayerManager_1 _allBinaryGameLayerManager)
                (JR.send (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _BaseGDGameLayer)
                (JR.send (JR.get-field f_BaseGDInstanceGDGameLayerList (JR.get-field f_globals this)) jm_add_1 _BaseGDGameLayer)
                (JR.send _BaseGDGameLayer jm_updateGDObject_1 (JR.get-field f_timeDelta (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_gdUtil this))))
                (JR.send _allBinaryGameLayerManager jm_insert_1 _BaseGDGameLayer)))))))))
(define (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclassValue) GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance%)
(JR.registerType "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance" GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance%)

(define GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance 'jnone)
(define (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance)
  (when (eq? GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance 'jnone) (set! GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance)
(define (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jsetstatic_instance value) (set! GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance value))

(define (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jinit_0 this)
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
(define (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jnew_0)
  (define this (new GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance% [jclass "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance"]))
  (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jinit_0 this)
  this)

(define (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jcell_instance (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jnew_0))))
        (jreturn (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jstatic_instance)))))



</xsl:text>
</xsl:template>
</xsl:stylesheet>
