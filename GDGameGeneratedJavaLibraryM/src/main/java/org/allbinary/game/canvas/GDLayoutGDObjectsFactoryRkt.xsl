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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,Enemy,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/layout/GDObject.rkt"
  "../../../../org/allbinary/game/layout/GDObjectFactory.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(provide (all-defined-out))

;LayoutGDObjects name=Phase1
(define GD0GDObjectsFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_Invader1GDObjectFactory JR.null])
    (field [f_Invader2GDObjectFactory JR.null])
    (field [f_Invader3GDObjectFactory JR.null])
    (field [f_ShipGDObjectFactory JR.null])
    (field [f_BackgroundGDObjectFactory JR.null])
    (field [f_BulletGDObjectFactory JR.null])
    (field [f_LeftGDObjectFactory JR.null])
    (field [f_RightGDObjectFactory JR.null])
    (field [f_FireGDObjectFactory JR.null])
    (field [f_ScoreTEXTGDObjectFactory JR.null])
    (field [f_ScoreNUMGDObjectFactory JR.null])
    (field [f_UFOGDObjectFactory JR.null])
    (field [f_BombGDObjectFactory JR.null])
    (field [f_CountGDObjectFactory JR.null])
    (field [f_BombTextNUMGDObjectFactory JR.null])
    (field [f_BaseGDObjectFactory JR.null])
    (field [f_EnemyGDObjectFactoryList JR.null])
    (define/public (jm_getEnemyIndex_1 _name)
    (let ()
      (let/ec jreturn
        (if (eq? _name (JR.get-field f_INVADER1_OBJECT_NAME (JR.get-field f_globals this)))
            (begin
            (jreturn 0))
            (if (eq? _name (JR.get-field f_INVADER2_OBJECT_NAME (JR.get-field f_globals this)))
            (begin
            (jreturn 1))
            (when (eq? _name (JR.get-field f_INVADER3_OBJECT_NAME (JR.get-field f_globals this)))
            (begin
            (jreturn 2)))))
        (raise (JR.newException "RuntimeException" (JR.concat "Missing index for Name: " _name))))))
    (define/public (jm_getEnemyName_1 _name)
    (let ()
      (let/ec jreturn
        (if (eq? _name (JR.get-field f_INVADER1_OBJECT_NAME (JR.get-field f_globals this)))
            (begin
            (jreturn (JR.get-field f_INVADER1_OBJECT_NAME (JR.get-field f_globals this))))
            (if (eq? _name (JR.get-field f_INVADER2_OBJECT_NAME (JR.get-field f_globals this)))
            (begin
            (jreturn (JR.get-field f_INVADER2_OBJECT_NAME (JR.get-field f_globals this))))
            (if (eq? _name (JR.get-field f_INVADER3_OBJECT_NAME (JR.get-field f_globals this)))
            (begin
            (jreturn (JR.get-field f_INVADER3_OBJECT_NAME (JR.get-field f_globals this))))
            (if (equal? _name (JR.get-field f_INVADER1_OBJECT_NAME (JR.get-field f_globals this)))
            (begin
            (jreturn (JR.get-field f_INVADER1_OBJECT_NAME (JR.get-field f_globals this))))
            (if (equal? _name (JR.get-field f_INVADER2_OBJECT_NAME (JR.get-field f_globals this)))
            (begin
            (jreturn (JR.get-field f_INVADER2_OBJECT_NAME (JR.get-field f_globals this))))
            (when (equal? _name (JR.get-field f_INVADER3_OBJECT_NAME (JR.get-field f_globals this)))
            (begin
            (jreturn (JR.get-field f_INVADER3_OBJECT_NAME (JR.get-field f_globals this))))))))))
        (raise (JR.newException "RuntimeException" (JR.concat "Missing Name: " _name))))))))
(define (GD0GDObjectsFactory.jclassValue) GD0GDObjectsFactory%)
(JR.registerType "GD0GDObjectsFactory" GD0GDObjectsFactory%)

(define GD0GDObjectsFactory.jcell_instance 'jnone)
(define (GD0GDObjectsFactory.jstatic_instance)
  (when (eq? GD0GDObjectsFactory.jcell_instance 'jnone) (set! GD0GDObjectsFactory.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0GDObjectsFactory.jcell_instance)
(define (GD0GDObjectsFactory.jsetstatic_instance value) (set! GD0GDObjectsFactory.jcell_instance value))

(define (GD0GDObjectsFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_Invader1GDObjectFactory this (GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_Invader2GDObjectFactory this (GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_Invader3GDObjectFactory this (GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_ShipGDObjectFactory this (GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_BackgroundGDObjectFactory this (GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_BulletGDObjectFactory this (GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_LeftGDObjectFactory this (GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_RightGDObjectFactory this (GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_FireGDObjectFactory this (GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_ScoreTEXTGDObjectFactory this (GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_ScoreNUMGDObjectFactory this (GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_UFOGDObjectFactory this (GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_BombGDObjectFactory this (GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_CountGDObjectFactory this (GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_BombTextNUMGDObjectFactory this (GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_BaseGDObjectFactory this (GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_EnemyGDObjectFactoryList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send (JR.get-field f_EnemyGDObjectFactoryList this) jm_add_1 (JR.get-field f_Invader1GDObjectFactory this))
        (JR.send (JR.get-field f_EnemyGDObjectFactoryList this) jm_add_1 (JR.get-field f_Invader2GDObjectFactory this))
        (JR.send (JR.get-field f_EnemyGDObjectFactoryList this) jm_add_1 (JR.get-field f_Invader3GDObjectFactory this))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GD0GDObjectsFactory.jnew_0)
  (define this (new GD0GDObjectsFactory% [jclass "GD0GDObjectsFactory"]))
  (GD0GDObjectsFactory.jinit_0 this)
  this)

(define (GD0GDObjectsFactory.jm_getInstanceOrCreate_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0GDObjectsFactory.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0GDObjectsFactory.jcell_instance (GD0GDObjectsFactory.jnew_0))))
        (jreturn (GD0GDObjectsFactory.jstatic_instance)))))

(define (GD0GDObjectsFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GD0GDObjectsFactory.jstatic_instance)))))

;ObjectsGroups - GDObject
(define GD0GDObjectsFactory_Enemy%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Enemy")
    (field [f_jouter JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD0GDObjectsFactory_Enemy.jclassValue) GD0GDObjectsFactory_Enemy%)
(JR.registerType "GD0GDObjectsFactory_Enemy" GD0GDObjectsFactory_Enemy%)

(JR.registerClass! GD0GDObjectsFactory_Enemy% GDObject% #f)

(define (GD0GDObjectsFactory_Enemy.jinit_5 this _jouter _width _height _name _type)
  (GDObject.jinit_4 this _width _height _name _type)
        
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Enemy.jnew_5 _jouter _width _height _name _type)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Enemy% [jclass "GD0GDObjectsFactory_Enemy"]))
  (GD0GDObjectsFactory_Enemy.jinit_5 this _jouter _width _height _name _type)
  this)


(define GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory%
  (class GDObjectFactory%
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Invader1.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory" GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


(define GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Invader2.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory" GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


(define GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Invader3.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory" GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Ship%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Ship")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Ship.jclassValue) GD0GDObjectsFactory_Ship%)
(JR.registerType "GD0GDObjectsFactory_Ship" GD0GDObjectsFactory_Ship%)

(JR.registerClass! GD0GDObjectsFactory_Ship% GDObject% #f)

(define (GD0GDObjectsFactory_Ship.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector (JR.get-field f_SHIP (JR.get-field f_globals this))))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Ship.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Ship% [jclass "GD0GDObjectsFactory_Ship"]))
  (GD0GDObjectsFactory_Ship.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Ship.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory" GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Background%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Background")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Background.jclassValue) GD0GDObjectsFactory_Background%)
(JR.registerType "GD0GDObjectsFactory_Background" GD0GDObjectsFactory_Background%)

(JR.registerClass! GD0GDObjectsFactory_Background% GDObject% #f)

(define (GD0GDObjectsFactory_Background.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Background.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Background% [jclass "GD0GDObjectsFactory_Background"]))
  (GD0GDObjectsFactory_Background.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Background.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory" GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Bullet%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Bullet")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Bullet.jclassValue) GD0GDObjectsFactory_Bullet%)
(JR.registerType "GD0GDObjectsFactory_Bullet" GD0GDObjectsFactory_Bullet%)

(JR.registerClass! GD0GDObjectsFactory_Bullet% GDObject% #f)

(define (GD0GDObjectsFactory_Bullet.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Bullet.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Bullet% [jclass "GD0GDObjectsFactory_Bullet"]))
  (GD0GDObjectsFactory_Bullet.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Bullet.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory" GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Left%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Left")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Left.jclassValue) GD0GDObjectsFactory_Left%)
(JR.registerType "GD0GDObjectsFactory_Left" GD0GDObjectsFactory_Left%)

(JR.registerClass! GD0GDObjectsFactory_Left% GDObject% #f)

(define (GD0GDObjectsFactory_Left.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Left.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Left% [jclass "GD0GDObjectsFactory_Left"]))
  (GD0GDObjectsFactory_Left.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Left.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory" GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Right%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Right")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Right.jclassValue) GD0GDObjectsFactory_Right%)
(JR.registerType "GD0GDObjectsFactory_Right" GD0GDObjectsFactory_Right%)

(JR.registerClass! GD0GDObjectsFactory_Right% GDObject% #f)

(define (GD0GDObjectsFactory_Right.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Right.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Right% [jclass "GD0GDObjectsFactory_Right"]))
  (GD0GDObjectsFactory_Right.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Right.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory" GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Fire%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Fire")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Fire.jclassValue) GD0GDObjectsFactory_Fire%)
(JR.registerType "GD0GDObjectsFactory_Fire" GD0GDObjectsFactory_Fire%)

(JR.registerClass! GD0GDObjectsFactory_Fire% GDObject% #f)

(define (GD0GDObjectsFactory_Fire.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Fire.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Fire% [jclass "GD0GDObjectsFactory_Fire"]))
  (GD0GDObjectsFactory_Fire.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Fire.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory" GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_ScoreTEXT%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_ScoreTEXT")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD0GDObjectsFactory_ScoreTEXT.jclassValue) GD0GDObjectsFactory_ScoreTEXT%)
(JR.registerType "GD0GDObjectsFactory_ScoreTEXT" GD0GDObjectsFactory_ScoreTEXT%)

(JR.registerClass! GD0GDObjectsFactory_ScoreTEXT% GDObject% #f)

(define (GD0GDObjectsFactory_ScoreTEXT.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_ScoreTEXT.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_ScoreTEXT% [jclass "GD0GDObjectsFactory_ScoreTEXT"]))
  (GD0GDObjectsFactory_ScoreTEXT.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_ScoreTEXT.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory" GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_ScoreNUM%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_ScoreNUM")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD0GDObjectsFactory_ScoreNUM.jclassValue) GD0GDObjectsFactory_ScoreNUM%)
(JR.registerType "GD0GDObjectsFactory_ScoreNUM" GD0GDObjectsFactory_ScoreNUM%)

(JR.registerClass! GD0GDObjectsFactory_ScoreNUM% GDObject% #f)

(define (GD0GDObjectsFactory_ScoreNUM.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_ScoreNUM.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_ScoreNUM% [jclass "GD0GDObjectsFactory_ScoreNUM"]))
  (GD0GDObjectsFactory_ScoreNUM.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_ScoreNUM.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory" GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_UFO%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_UFO")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_UFO.jclassValue) GD0GDObjectsFactory_UFO%)
(JR.registerType "GD0GDObjectsFactory_UFO" GD0GDObjectsFactory_UFO%)

(JR.registerClass! GD0GDObjectsFactory_UFO% GDObject% #f)

(define (GD0GDObjectsFactory_UFO.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_UFO.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_UFO% [jclass "GD0GDObjectsFactory_UFO"]))
  (GD0GDObjectsFactory_UFO.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_UFO.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory" GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Bomb%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Bomb")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Bomb.jclassValue) GD0GDObjectsFactory_Bomb%)
(JR.registerType "GD0GDObjectsFactory_Bomb" GD0GDObjectsFactory_Bomb%)

(JR.registerClass! GD0GDObjectsFactory_Bomb% GDObject% #f)

(define (GD0GDObjectsFactory_Bomb.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Bomb.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Bomb% [jclass "GD0GDObjectsFactory_Bomb"]))
  (GD0GDObjectsFactory_Bomb.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Bomb.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory" GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Count%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Count")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD0GDObjectsFactory_Count.jclassValue) GD0GDObjectsFactory_Count%)
(JR.registerType "GD0GDObjectsFactory_Count" GD0GDObjectsFactory_Count%)

(JR.registerClass! GD0GDObjectsFactory_Count% GDObject% #f)

(define (GD0GDObjectsFactory_Count.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Count.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Count% [jclass "GD0GDObjectsFactory_Count"]))
  (GD0GDObjectsFactory_Count.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Count.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory" GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory.jnew_1 _jouter)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_BombTextNUM%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_BombTextNUM")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD0GDObjectsFactory_BombTextNUM.jclassValue) GD0GDObjectsFactory_BombTextNUM%)
(JR.registerType "GD0GDObjectsFactory_BombTextNUM" GD0GDObjectsFactory_BombTextNUM%)

(JR.registerClass! GD0GDObjectsFactory_BombTextNUM% GDObject% #f)

(define (GD0GDObjectsFactory_BombTextNUM.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_BombTextNUM.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_BombTextNUM% [jclass "GD0GDObjectsFactory_BombTextNUM"]))
  (GD0GDObjectsFactory_BombTextNUM.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_BombTextNUM.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory" GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Base%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Base")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Base.jclassValue) GD0GDObjectsFactory_Base%)
(JR.registerType "GD0GDObjectsFactory_Base" GD0GDObjectsFactory_Base%)

(JR.registerClass! GD0GDObjectsFactory_Base% GDObject% #f)

(define (GD0GDObjectsFactory_Base.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Base.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD0GDObjectsFactory_Base% [jclass "GD0GDObjectsFactory_Base"]))
  (GD0GDObjectsFactory_Base.jinit_4 this _jouter _width _height _name)
  this)


(define GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD0GDObjectsFactory_Base.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory.jclassValue) GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory%)
(JR.registerType "GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory" GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory%)

(JR.registerClass! GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory% [jclass "GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory"]))
  (GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Invader1%
  (class GD0GDObjectsFactory_Enemy%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Invader1")
    (field [f_globals JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Invader1.jclassValue) GD0GDObjectsFactory_Invader1%)
(JR.registerType "GD0GDObjectsFactory_Invader1" GD0GDObjectsFactory_Invader1%)

(JR.registerClass! GD0GDObjectsFactory_Invader1% GD0GDObjectsFactory_Enemy% #f)

(define (GD0GDObjectsFactory_Invader1.jinit_4 this _jouter _width _height _name)
  (GD0GDObjectsFactory_Enemy.jinit_5 this _jouter _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector (JR.get-field f_INVADER (JR.get-field f_globals this))))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Invader1.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GD0GDObjectsFactory_Enemy%)
  (define this (new GD0GDObjectsFactory_Invader1% [jclass "GD0GDObjectsFactory_Invader1"]))
  (GD0GDObjectsFactory_Invader1.jinit_4 this _jouter _width _height _name)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Invader2%
  (class GD0GDObjectsFactory_Enemy%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Invader2")
    (field [f_globals JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Invader2.jclassValue) GD0GDObjectsFactory_Invader2%)
(JR.registerType "GD0GDObjectsFactory_Invader2" GD0GDObjectsFactory_Invader2%)

(JR.registerClass! GD0GDObjectsFactory_Invader2% GD0GDObjectsFactory_Enemy% #f)

(define (GD0GDObjectsFactory_Invader2.jinit_4 this _jouter _width _height _name)
  (GD0GDObjectsFactory_Enemy.jinit_5 this _jouter _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Invader2.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GD0GDObjectsFactory_Enemy%)
  (define this (new GD0GDObjectsFactory_Invader2% [jclass "GD0GDObjectsFactory_Invader2"]))
  (GD0GDObjectsFactory_Invader2.jinit_4 this _jouter _width _height _name)
  this)


;Generic GDObject
(define GD0GDObjectsFactory_Invader3%
  (class GD0GDObjectsFactory_Enemy%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD0GDObjectsFactory_Invader3")
    (field [f_globals JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD0GDObjectsFactory_Invader3.jclassValue) GD0GDObjectsFactory_Invader3%)
(JR.registerType "GD0GDObjectsFactory_Invader3" GD0GDObjectsFactory_Invader3%)

(JR.registerClass! GD0GDObjectsFactory_Invader3% GD0GDObjectsFactory_Enemy% #f)

(define (GD0GDObjectsFactory_Invader3.jinit_4 this _jouter _width _height _name)
  (GD0GDObjectsFactory_Enemy.jinit_5 this _jouter _width _height _name (JR.get-field f_SPRITE (GD0SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0GDObjectsFactory_Invader3.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GD0GDObjectsFactory_Enemy%)
  (define this (new GD0GDObjectsFactory_Invader3% [jclass "GD0GDObjectsFactory_Invader3"]))
  (GD0GDObjectsFactory_Invader3.jinit_4 this _jouter _width _height _name)
  this)




</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>#lang racket/base
;;objectsGroupsAsString=,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/layout/GDObject.rkt"
  "../../../../org/allbinary/game/layout/GDObjectFactory.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil.rkt" (GDBehaviorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["./GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(provide (all-defined-out))

;LayoutGDObjects name=Title
(define GD1GDObjectsFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_stringUtil JR.null])
    (field [f_pointFactory JR.null])
    (field [f_basicColorUtil JR.null])
    (field [f_gdBehaviorUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_BackgroundGDObjectFactory JR.null])
    (field [f_TitleGDObjectFactory JR.null])
    (field [f_Instruction1GDObjectFactory JR.null])
    (field [f_Instruction2GDObjectFactory JR.null])
    (field [f_Instruction1bGDObjectFactory JR.null])))
(define (GD1GDObjectsFactory.jclassValue) GD1GDObjectsFactory%)
(JR.registerType "GD1GDObjectsFactory" GD1GDObjectsFactory%)

(define GD1GDObjectsFactory.jcell_instance 'jnone)
(define (GD1GDObjectsFactory.jstatic_instance)
  (when (eq? GD1GDObjectsFactory.jcell_instance 'jnone) (set! GD1GDObjectsFactory.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1GDObjectsFactory.jcell_instance)
(define (GD1GDObjectsFactory.jsetstatic_instance value) (set! GD1GDObjectsFactory.jcell_instance value))

(define (GD1GDObjectsFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_pointFactory this (PointFactory.jm_getInstance_0))
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_gdBehaviorUtil this (GDBehaviorUtil.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_BackgroundGDObjectFactory this (GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_TitleGDObjectFactory this (GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_Instruction1GDObjectFactory this (GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_Instruction2GDObjectFactory this (GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory.jnew_1 this))
    (set-field! f_Instruction1bGDObjectFactory this (GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory.jnew_1 this))
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GD1GDObjectsFactory.jnew_0)
  (define this (new GD1GDObjectsFactory% [jclass "GD1GDObjectsFactory"]))
  (GD1GDObjectsFactory.jinit_0 this)
  this)

(define (GD1GDObjectsFactory.jm_getInstanceOrCreate_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1GDObjectsFactory.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1GDObjectsFactory.jcell_instance (GD1GDObjectsFactory.jnew_0))))
        (jreturn (GD1GDObjectsFactory.jstatic_instance)))))

(define (GD1GDObjectsFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GD1GDObjectsFactory.jstatic_instance)))))

;ObjectsGroups - GDObject
(define GD1GDObjectsFactory_Enemy%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_Enemy")
    (field [f_jouter JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD1GDObjectsFactory_Enemy.jclassValue) GD1GDObjectsFactory_Enemy%)
(JR.registerType "GD1GDObjectsFactory_Enemy" GD1GDObjectsFactory_Enemy%)

(JR.registerClass! GD1GDObjectsFactory_Enemy% GDObject% #f)

(define (GD1GDObjectsFactory_Enemy.jinit_5 this _jouter _width _height _name _type)
  (GDObject.jinit_4 this _width _height _name _type)
        
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_Enemy.jnew_5 _jouter _width _height _name _type)
  (JR.clinitChain GDObject%)
  (define this (new GD1GDObjectsFactory_Enemy% [jclass "GD1GDObjectsFactory_Enemy"]))
  (GD1GDObjectsFactory_Enemy.jinit_5 this _jouter _width _height _name _type)
  this)


;Generic GDObject
(define GD1GDObjectsFactory_Background%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_Background")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (field [f_ANIMATION_NAMES JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))
    (define/override (jm_getAnimationFromIndex_1 _index)
    (let ()
      (let/ec jreturn
            (jreturn (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this))))))
    (define/override (jm_getAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName) 0)
                    (begin
                    (jreturn (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index)))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (raise (JR.newException "RuntimeException" _animationName)))))
    (define/override (jm_setAnimation_1 _animationName)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
            (set! _size (JR.length (JR.get-field f_ANIMATION_NAMES this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (&lt; _index _size)
                    (let/ec jcontinue
                (when (eq? (vector-ref (JR.get-field f_ANIMATION_NAMES this) _index) _animationName)
                    (begin
                    (if (not (eq? (JR.get-field f_animation this) _index))
                        (begin
                        (JR.set-field! f_animation this _index)
                        (jreturn #t))
                        (if (= (JR.length (JR.get-field f_ANIMATION_NAMES this)) 1)
                        (begin
                        (jreturn #t))
                        (begin
                        (jreturn #f)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (jreturn #f))))))
(define (GD1GDObjectsFactory_Background.jclassValue) GD1GDObjectsFactory_Background%)
(JR.registerType "GD1GDObjectsFactory_Background" GD1GDObjectsFactory_Background%)

(JR.registerClass! GD1GDObjectsFactory_Background% GDObject% #f)

(define (GD1GDObjectsFactory_Background.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_SPRITE (GD1SpecialAnimationGlobals.jm_getInstance_0)))
        
        (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
        (set-field! f_ANIMATION_NAMES this (vector))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_Background.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD1GDObjectsFactory_Background% [jclass "GD1GDObjectsFactory_Background"]))
  (GD1GDObjectsFactory_Background.jinit_4 this _jouter _width _height _name)
  this)


(define GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD1GDObjectsFactory_Background.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>(define (GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jclassValue) GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory%)
(JR.registerType "GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory" GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory%)

(JR.registerClass! GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory% [jclass "GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory"]))
  (GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD1GDObjectsFactory_Title%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_Title")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD1GDObjectsFactory_Title.jclassValue) GD1GDObjectsFactory_Title%)
(JR.registerType "GD1GDObjectsFactory_Title" GD1GDObjectsFactory_Title%)

(JR.registerClass! GD1GDObjectsFactory_Title% GDObject% #f)

(define (GD1GDObjectsFactory_Title.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        
        (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_Title.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD1GDObjectsFactory_Title% [jclass "GD1GDObjectsFactory_Title"]))
  (GD1GDObjectsFactory_Title.jinit_4 this _jouter _width _height _name)
  this)


(define GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD1GDObjectsFactory_Title.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory.jclassValue) GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory%)
(JR.registerType "GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory" GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory%)

(JR.registerClass! GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory% [jclass "GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory"]))
  (GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD1GDObjectsFactory_Instruction1%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_Instruction1")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD1GDObjectsFactory_Instruction1.jclassValue) GD1GDObjectsFactory_Instruction1%)
(JR.registerType "GD1GDObjectsFactory_Instruction1" GD1GDObjectsFactory_Instruction1%)

(JR.registerClass! GD1GDObjectsFactory_Instruction1% GDObject% #f)

(define (GD1GDObjectsFactory_Instruction1.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        
        (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_Instruction1.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD1GDObjectsFactory_Instruction1% [jclass "GD1GDObjectsFactory_Instruction1"]))
  (GD1GDObjectsFactory_Instruction1.jinit_4 this _jouter _width _height _name)
  this)


(define GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD1GDObjectsFactory_Instruction1.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory.jclassValue) GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory%)
(JR.registerType "GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory" GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory%)

(JR.registerClass! GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory% [jclass "GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory"]))
  (GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD1GDObjectsFactory_Instruction2%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_Instruction2")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD1GDObjectsFactory_Instruction2.jclassValue) GD1GDObjectsFactory_Instruction2%)
(JR.registerType "GD1GDObjectsFactory_Instruction2" GD1GDObjectsFactory_Instruction2%)

(JR.registerClass! GD1GDObjectsFactory_Instruction2% GDObject% #f)

(define (GD1GDObjectsFactory_Instruction2.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        
        (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_Instruction2.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD1GDObjectsFactory_Instruction2% [jclass "GD1GDObjectsFactory_Instruction2"]))
  (GD1GDObjectsFactory_Instruction2.jinit_4 this _jouter _width _height _name)
  this)


(define GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD1GDObjectsFactory_Instruction2.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory.jclassValue) GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory%)
(JR.registerType "GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory" GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory%)

(JR.registerClass! GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory% [jclass "GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory"]))
  (GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)


;Generic GDObject
(define GD1GDObjectsFactory_Instruction1b%
  (class GDObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_Instruction1b")
    (field [f_jouter JR.null])
    (field [f_globals JR.null])
    (field [f_stringUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/override (jm_reset_0)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_initialVariables this) jm_reset_0))))))
(define (GD1GDObjectsFactory_Instruction1b.jclassValue) GD1GDObjectsFactory_Instruction1b%)
(JR.registerType "GD1GDObjectsFactory_Instruction1b" GD1GDObjectsFactory_Instruction1b%)

(JR.registerClass! GD1GDObjectsFactory_Instruction1b% GDObject% #f)

(define (GD1GDObjectsFactory_Instruction1b.jinit_4 this _jouter _width _height _name)
  (GDObject.jinit_4 this _width _height _name (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
        
        (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
        (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>(define (GD1GDObjectsFactory_Instruction1b.jnew_4 _jouter _width _height _name)
  (JR.clinitChain GDObject%)
  (define this (new GD1GDObjectsFactory_Instruction1b% [jclass "GD1GDObjectsFactory_Instruction1b"]))
  (GD1GDObjectsFactory_Instruction1b.jinit_4 this _jouter _width _height _name)
  this)


(define GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory%
  (class GDObjectFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory")
    (field [f_jouter JR.null])
    (define/override (jm_get_3 _width _height _name)
    (let ()
      (let/ec jreturn
            (jreturn (GD1GDObjectsFactory_Instruction1b.jnew_4 (JR.get-field f_jouter this) _width _height _name)))))))
(define (GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory.jclassValue) GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory%)
(JR.registerType "GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory" GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory%)

(JR.registerClass! GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory% GDObjectFactory% #f)

(define (GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  (GDObjectFactory.jinit_0 this)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter))))
(define (GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory.jnew_1 _jouter)
  (JR.clinitChain GDObjectFactory%)
  (define this (new GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory% [jclass "GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory"]))
  (GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory.jinit_1 this _jouter)
  this)




</xsl:text>
</xsl:template>
</xsl:stylesheet>
