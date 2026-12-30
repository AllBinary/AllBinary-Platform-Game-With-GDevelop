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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment43"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/layout/GDNode.rkt")
(lazy-require ["../../../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources.rkt" (GD0SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(provide (all-defined-out))

;selectedNodeIdSet=1
(define GD0BuiltIn0GDNodes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_globals JR.null])
    (field [f_imageResources JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> JR.null])
    (field [f_NODE_17722 JR.null])
    (field [f_NODE_17773 JR.null])
    (field [f_NODE_17801 JR.null])
    (field [f_NODE_17831 JR.null])
    (field [f_NODE_17910 JR.null])
    (field [f_NODE_18211 JR.null])
    (field [f_NODE_18241 JR.null])
    (field [f_NODE_18301 JR.null])
    (field [f_NODE_18551 JR.null])
    (field [f_NODE_18610 JR.null])
    (field [f_NODE_18701 JR.null])
    (field [f_NODE_18711 JR.null])
    (field [f_NODE_18770 JR.null])
    (field [f_NODE_18890 JR.null])
    (field [f_NODE_18970 JR.null])
    (field [f_NODE_19072 JR.null])
    (field [f_NODE_19652 JR.null])
    (field [f_NODE_19743 JR.null])
    (field [f_NODE_19810 JR.null])
    (field [f_NODE_19883 JR.null])
    (field [f_NODE_20030 JR.null])
    (field [f_NODE_20121 JR.null])
    (field [f_NODE_20144 JR.null])
    (field [f_NODE_20354 JR.null])
    (field [f_NODE_20432 JR.null])
    (field [f_NODE_20520 JR.null])
    (field [f_NODE_20543 JR.null])
    (field [f_NODE_20603 JR.null])
    (field [f_NODE_20722 JR.null])
    (field [f_NODE_20744 JR.null])
    (field [f_NODE_20991 JR.null])
    (field [f_NODE_21014 JR.null])
    (field [f_NODE_21072 JR.null])
    (field [f_NODE_21142 JR.null])
    (field [f_NODE_21172 JR.null])
    (field [f_NODE_21241 JR.null])))
(define (GD0BuiltIn0GDNodes.jclassValue) GD0BuiltIn0GDNodes%)
(JR.registerType "GD0BuiltIn0GDNodes" GD0BuiltIn0GDNodes%)

(define GD0BuiltIn0GDNodes.jcell_instance 'jnone)
(define (GD0BuiltIn0GDNodes.jstatic_instance)
  (when (eq? GD0BuiltIn0GDNodes.jcell_instance 'jnone) (set! GD0BuiltIn0GDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0BuiltIn0GDNodes.jcell_instance)
(define (GD0BuiltIn0GDNodes.jsetstatic_instance value) (set! GD0BuiltIn0GDNodes.jcell_instance value))

(define (GD0BuiltIn0GDNodes.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_imageResources this (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> this (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> this (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> this (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> this (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_17722 this (GD0BuiltIn0GDNodes_GD17722GDNode.jnew_1 this))
    (set-field! f_NODE_17773 this (GD0BuiltIn0GDNodes_GD17773GDNode.jnew_1 this))
    (set-field! f_NODE_17801 this (GD0BuiltIn0GDNodes_GD17801GDNode.jnew_1 this))
    (set-field! f_NODE_17831 this (GD0BuiltIn0GDNodes_GD17831GDNode.jnew_1 this))
    (set-field! f_NODE_17910 this (GD0BuiltIn0GDNodes_GD17910GDNode.jnew_1 this))
    (set-field! f_NODE_18211 this (GD0BuiltIn0GDNodes_GD18211GDNode.jnew_1 this))
    (set-field! f_NODE_18241 this (GD0BuiltIn0GDNodes_GD18241GDNode.jnew_1 this))
    (set-field! f_NODE_18301 this (GD0BuiltIn0GDNodes_GD18301GDNode.jnew_1 this))
    (set-field! f_NODE_18551 this (GD0BuiltIn0GDNodes_GD18551GDNode.jnew_1 this))
    (set-field! f_NODE_18610 this (GD0BuiltIn0GDNodes_GD18610GDNode.jnew_1 this))
    (set-field! f_NODE_18701 this (GD0BuiltIn0GDNodes_GD18701GDNode.jnew_1 this))
    (set-field! f_NODE_18711 this (GD0BuiltIn0GDNodes_GD18711GDNode.jnew_1 this))
    (set-field! f_NODE_18770 this (GD0BuiltIn0GDNodes_GD18770GDNode.jnew_1 this))
    (set-field! f_NODE_18890 this (GD0BuiltIn0GDNodes_GD18890GDNode.jnew_1 this))
    (set-field! f_NODE_18970 this (GD0BuiltIn0GDNodes_GD18970GDNode.jnew_1 this))
    (set-field! f_NODE_19072 this (GD0BuiltIn0GDNodes_GD19072GDNode.jnew_1 this))
    (set-field! f_NODE_19652 this (GD0BuiltIn0GDNodes_GD19652GDNode.jnew_1 this))
    (set-field! f_NODE_19743 this (GD0BuiltIn0GDNodes_GD19743GDNode.jnew_1 this))
    (set-field! f_NODE_19810 this (GD0BuiltIn0GDNodes_GD19810GDNode.jnew_1 this))
    (set-field! f_NODE_19883 this (GD0BuiltIn0GDNodes_GD19883GDNode.jnew_1 this))
    (set-field! f_NODE_20030 this (GD0BuiltIn0GDNodes_GD20030GDNode.jnew_1 this))
    (set-field! f_NODE_20121 this (GD0BuiltIn0GDNodes_GD20121GDNode.jnew_1 this))
    (set-field! f_NODE_20144 this (GD0BuiltIn0GDNodes_GD20144GDNode.jnew_1 this))
    (set-field! f_NODE_20354 this (GD0BuiltIn0GDNodes_GD20354GDNode.jnew_1 this))
    (set-field! f_NODE_20432 this (GD0BuiltIn0GDNodes_GD20432GDNode.jnew_1 this))
    (set-field! f_NODE_20520 this (GD0BuiltIn0GDNodes_GD20520GDNode.jnew_1 this))
    (set-field! f_NODE_20543 this (GD0BuiltIn0GDNodes_GD20543GDNode.jnew_1 this))
    (set-field! f_NODE_20603 this (GD0BuiltIn0GDNodes_GD20603GDNode.jnew_1 this))
    (set-field! f_NODE_20722 this (GD0BuiltIn0GDNodes_GD20722GDNode.jnew_1 this))
    (set-field! f_NODE_20744 this (GD0BuiltIn0GDNodes_GD20744GDNode.jnew_1 this))
    (set-field! f_NODE_20991 this (GD0BuiltIn0GDNodes_GD20991GDNode.jnew_1 this))
    (set-field! f_NODE_21014 this (GD0BuiltIn0GDNodes_GD21014GDNode.jnew_1 this))
    (set-field! f_NODE_21072 this (GD0BuiltIn0GDNodes_GD21072GDNode.jnew_1 this))
    (set-field! f_NODE_21142 this (GD0BuiltIn0GDNodes_GD21142GDNode.jnew_1 this))
    (set-field! f_NODE_21172 this (GD0BuiltIn0GDNodes_GD21172GDNode.jnew_1 this))
    (set-field! f_NODE_21241 this (GD0BuiltIn0GDNodes_GD21241GDNode.jnew_1 this))
    (let ()
      (let/ec jreturn (void))))
(define (GD0BuiltIn0GDNodes.jnew_0)
  (define this (new GD0BuiltIn0GDNodes% [jclass "GD0BuiltIn0GDNodes"]))
  (GD0BuiltIn0GDNodes.jinit_0 this)
  this)

(define (GD0BuiltIn0GDNodes.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0BuiltIn0GDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0BuiltIn0GDNodes.jcell_instance (GD0BuiltIn0GDNodes.jnew_0))))
        (jreturn (GD0BuiltIn0GDNodes.jstatic_instance)))))

;BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jclassValue) GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode" GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17091"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> this "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode% [jclass "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode"]))
  (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17688 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17831 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17956 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18127 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17688 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17831 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17956 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18127 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17688 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17831 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17956 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18127 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17688 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17831 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17956 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18127 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17688 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17831 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17956 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18127 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jclassValue) GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode" GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17114"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> this "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode% [jclass "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode"]))
  (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.jinit_1 this _jouter)
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>  this)


;BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_RightGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_RightGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _RightGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _RightGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 11 _RightGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jclassValue) GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode" GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17461"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> this "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode% [jclass "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode"]))
  (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_ShipGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_ShipGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _ShipGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _ShipGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 7 _ShipGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jclassValue) GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode" GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17551"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> this "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode% [jclass "GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode"]))
  (GD0BuiltIn0GDNodes_GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD17722GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD17722GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_17722 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            (set! _gdGameLayerList (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_BackgroundGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _BackgroundGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _BackgroundGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 8 _BackgroundGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17727 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17748 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn0GDNodes_GD17722GDNode.jclassValue) GD0BuiltIn0GDNodes_GD17722GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD17722GDNode" GD0BuiltIn0GDNodes_GD17722GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD17722GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD17722GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17722)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_17722 this "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD17722GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD17722GDNode% [jclass "GD0BuiltIn0GDNodes_GD17722GDNode"]))
  (GD0BuiltIn0GDNodes_GD17722GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD17773GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD17773GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_17773 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_BaseGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _BaseGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _BaseGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 19 _BaseGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17778 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn0GDNodes_GD17773GDNode.jclassValue) GD0BuiltIn0GDNodes_GD17773GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD17773GDNode" GD0BuiltIn0GDNodes_GD17773GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD17773GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD17773GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17773)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_17773 this "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD17773GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD17773GDNode% [jclass "GD0BuiltIn0GDNodes_GD17773GDNode"]))
  (GD0BuiltIn0GDNodes_GD17773GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD17801GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD17801GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn0GDNodes_GD17801GDNode.jclassValue) GD0BuiltIn0GDNodes_GD17801GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD17801GDNode" GD0BuiltIn0GDNodes_GD17801GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD17801GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD17801GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17801)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD17801GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD17801GDNode% [jclass "GD0BuiltIn0GDNodes_GD17801GDNode"]))
  (GD0BuiltIn0GDNodes_GD17801GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD17831GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD17831GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_17831 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17859 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17910 (JR.get-field f_gameGlobals this))) jm_process_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17859 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17910 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17859 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17910 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17859 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17910 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17859 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17910 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD17831GDNode.jclassValue) GD0BuiltIn0GDNodes_GD17831GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD17831GDNode" GD0BuiltIn0GDNodes_GD17831GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD17831GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD17831GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17831)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_17831 this "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD17831GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD17831GDNode% [jclass "GD0BuiltIn0GDNodes_GD17831GDNode"]))
  (GD0BuiltIn0GDNodes_GD17831GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD17910GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD17910GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_17910 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_BaseGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_BaseGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _BaseGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _BaseGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 19 _BaseGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17915 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17933 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn0GDNodes_GD17910GDNode.jclassValue) GD0BuiltIn0GDNodes_GD17910GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD17910GDNode" GD0BuiltIn0GDNodes_GD17910GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD17910GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD17910GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17910)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_17910 this "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD17910GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD17910GDNode% [jclass "GD0BuiltIn0GDNodes_GD17910GDNode"]))
  (GD0BuiltIn0GDNodes_GD17910GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18211GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18211GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn0GDNodes_GD18211GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18211GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18211GDNode" GD0BuiltIn0GDNodes_GD18211GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD18211GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18211GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18211)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18211GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18211GDNode% [jclass "GD0BuiltIn0GDNodes_GD18211GDNode"]))
  (GD0BuiltIn0GDNodes_GD18211GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18241GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18241GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18241 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18246 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18264 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18282 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18246 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18264 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18282 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18246 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18264 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18282 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18246 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18264 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18282 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18246 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18264 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18282 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD18241GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18241GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18241GDNode" GD0BuiltIn0GDNodes_GD18241GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD18241GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18241GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18241)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18241 this "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18241GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18241GDNode% [jclass "GD0BuiltIn0GDNodes_GD18241GDNode"]))
  (GD0BuiltIn0GDNodes_GD18241GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18301GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18301GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18301 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18306 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18324 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18338 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18350 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18362 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18306 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18324 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18338 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18350 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18362 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18306 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18324 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18338 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18350 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18362 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18306 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18324 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18338 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18350 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18362 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18306 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18324 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18338 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18350 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18362 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD18301GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18301GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18301GDNode" GD0BuiltIn0GDNodes_GD18301GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD18301GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18301GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18301)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18301 this "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18301GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18301GDNode% [jclass "GD0BuiltIn0GDNodes_GD18301GDNode"]))
  (GD0BuiltIn0GDNodes_GD18301GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18551GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18551GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18551 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_Invader2GDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_Invader2GDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_Invader2GDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _Invader2GDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _Invader2GDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 5 _Invader2GDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18574 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18592 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18610 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18701 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn0GDNodes_GD18551GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18551GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18551GDNode" GD0BuiltIn0GDNodes_GD18551GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD18551GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18551GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18551)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18551 this "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18551GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18551GDNode% [jclass "GD0BuiltIn0GDNodes_GD18551GDNode"]))
  (GD0BuiltIn0GDNodes_GD18551GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18610GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18610GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18610 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18615 (JR.get-field f_gameGlobals this))) jm_process_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18615 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18615 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18615 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18615 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD18610GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18610GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18610GDNode" GD0BuiltIn0GDNodes_GD18610GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD18610GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18610GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18610)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18610 this "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18610GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18610GDNode% [jclass "GD0BuiltIn0GDNodes_GD18610GDNode"]))
  (GD0BuiltIn0GDNodes_GD18610GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18701GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18701GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18701 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD18701GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18701GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18701GDNode" GD0BuiltIn0GDNodes_GD18701GDNode%)
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>
(JR.registerClass! GD0BuiltIn0GDNodes_GD18701GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18701GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18701)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18701 this "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18701GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18701GDNode% [jclass "GD0BuiltIn0GDNodes_GD18701GDNode"]))
  (GD0BuiltIn0GDNodes_GD18701GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18711GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18711GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18711 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_Invader3GDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_Invader3GDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_Invader3GDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _Invader3GDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _Invader3GDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 6 _Invader3GDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18716 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18734 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18752 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18770 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn0GDNodes_GD18711GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18711GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18711GDNode" GD0BuiltIn0GDNodes_GD18711GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD18711GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18711GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18711)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18711 this "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18711GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18711GDNode% [jclass "GD0BuiltIn0GDNodes_GD18711GDNode"]))
  (GD0BuiltIn0GDNodes_GD18711GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18770GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18770GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18770 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18775 (JR.get-field f_gameGlobals this))) jm_process_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18775 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18775 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18775 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18775 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD18770GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18770GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18770GDNode" GD0BuiltIn0GDNodes_GD18770GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD18770GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18770GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18770)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18770 this "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18770GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18770GDNode% [jclass "GD0BuiltIn0GDNodes_GD18770GDNode"]))
  (GD0BuiltIn0GDNodes_GD18770GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18890GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18890GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18890 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18895 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18909 (JR.get-field f_gameGlobals this))) jm_process_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18895 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18909 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18895 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18909 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18895 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18909 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18895 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18909 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD18890GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18890GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18890GDNode" GD0BuiltIn0GDNodes_GD18890GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD18890GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18890GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18890)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18890 this "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18890GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18890GDNode% [jclass "GD0BuiltIn0GDNodes_GD18890GDNode"]))
  (GD0BuiltIn0GDNodes_GD18890GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD18970GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD18970GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18970 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18975 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18993 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19011 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19029 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18975 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18993 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19011 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19029 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18975 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18993 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19011 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19029 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18975 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18993 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19011 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19029 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18975 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18993 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19011 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19029 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD18970GDNode.jclassValue) GD0BuiltIn0GDNodes_GD18970GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD18970GDNode" GD0BuiltIn0GDNodes_GD18970GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD18970GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD18970GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18970)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18970 this "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD18970GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD18970GDNode% [jclass "GD0BuiltIn0GDNodes_GD18970GDNode"]))
  (GD0BuiltIn0GDNodes_GD18970GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD19072GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD19072GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19072 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19077 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19095 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19113 (JR.get-field f_gameGlobals this))) jm_process_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19077 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19095 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19113 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19077 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19095 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19113 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19077 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19095 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19113 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19077 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19095 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19113 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD19072GDNode.jclassValue) GD0BuiltIn0GDNodes_GD19072GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD19072GDNode" GD0BuiltIn0GDNodes_GD19072GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD19072GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD19072GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19072)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19072 this "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD19072GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD19072GDNode% [jclass "GD0BuiltIn0GDNodes_GD19072GDNode"]))
  (GD0BuiltIn0GDNodes_GD19072GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD19652GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD19652GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19652 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19657 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19676 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19657 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19676 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19657 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19676 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD19652GDNode.jclassValue) GD0BuiltIn0GDNodes_GD19652GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD19652GDNode" GD0BuiltIn0GDNodes_GD19652GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD19652GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD19652GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19652)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19652 this "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD19652GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD19652GDNode% [jclass "GD0BuiltIn0GDNodes_GD19652GDNode"]))
  (GD0BuiltIn0GDNodes_GD19652GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD19743GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD19743GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19743 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19748 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19748 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19748 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19748 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19748 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD19743GDNode.jclassValue) GD0BuiltIn0GDNodes_GD19743GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD19743GDNode" GD0BuiltIn0GDNodes_GD19743GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD19743GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD19743GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19743)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19743 this "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD19743GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD19743GDNode% [jclass "GD0BuiltIn0GDNodes_GD19743GDNode"]))
  (GD0BuiltIn0GDNodes_GD19743GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD19810GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD19810GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19810 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19815 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19855 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19815 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19855 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19815 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19855 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19815 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19855 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19815 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19855 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19833 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD19810GDNode.jclassValue) GD0BuiltIn0GDNodes_GD19810GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD19810GDNode" GD0BuiltIn0GDNodes_GD19810GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD19810GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD19810GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19810)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19810 this "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD19810GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD19810GDNode% [jclass "GD0BuiltIn0GDNodes_GD19810GDNode"]))
  (GD0BuiltIn0GDNodes_GD19810GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD19883GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD19883GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19883 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn0GDNodes_GD19883GDNode.jclassValue) GD0BuiltIn0GDNodes_GD19883GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD19883GDNode" GD0BuiltIn0GDNodes_GD19883GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD19883GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD19883GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19883)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19883 this "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD19883GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD19883GDNode% [jclass "GD0BuiltIn0GDNodes_GD19883GDNode"]))
  (GD0BuiltIn0GDNodes_GD19883GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20030GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20030GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20030 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20035 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20049 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20035 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20049 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20035 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20049 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD20030GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20030GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20030GDNode" GD0BuiltIn0GDNodes_GD20030GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20030GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20030GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20030)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20030 this "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20030GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20030GDNode% [jclass "GD0BuiltIn0GDNodes_GD20030GDNode"]))
  (GD0BuiltIn0GDNodes_GD20030GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20121GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20121GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20121 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn0GDNodes_GD20121GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20121GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20121GDNode" GD0BuiltIn0GDNodes_GD20121GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20121GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20121GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20121)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20121 this "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20121GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20121GDNode% [jclass "GD0BuiltIn0GDNodes_GD20121GDNode"]))
  (GD0BuiltIn0GDNodes_GD20121GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20144GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20144GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20144 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20149 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20168 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20182 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20196 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20232 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20149 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20168 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20182 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20196 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20232 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20149 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20168 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20182 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20196 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20232 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20149 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20168 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20182 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20196 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20232 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20149 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20168 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20182 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20196 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20232 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD20144GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20144GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20144GDNode" GD0BuiltIn0GDNodes_GD20144GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20144GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20144GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20144)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20144 this "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20144GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20144GDNode% [jclass "GD0BuiltIn0GDNodes_GD20144GDNode"]))
  (GD0BuiltIn0GDNodes_GD20144GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20354GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20354GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20354 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20359 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20378 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20392 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20406 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20359 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20378 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20392 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20406 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20359 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20378 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20392 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20406 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20359 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20378 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20392 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20406 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20359 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20378 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20392 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20406 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD20354GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20354GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20354GDNode" GD0BuiltIn0GDNodes_GD20354GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20354GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20354GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20354)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20354 this "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20354GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20354GDNode% [jclass "GD0BuiltIn0GDNodes_GD20354GDNode"]))
  (GD0BuiltIn0GDNodes_GD20354GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20432GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20432GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20432 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_BulletGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_BulletGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _BulletGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _BulletGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 9 _BulletGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20437 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20455 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn0GDNodes_GD20432GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20432GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20432GDNode" GD0BuiltIn0GDNodes_GD20432GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20432GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20432GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20432)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20432 this "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20432GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20432GDNode% [jclass "GD0BuiltIn0GDNodes_GD20432GDNode"]))
  (GD0BuiltIn0GDNodes_GD20432GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20520GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20520GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20520 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_BombGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_BombGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_BombGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _BombGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _BombGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 16 _BombGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20525 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20543 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn0GDNodes_GD20520GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20520GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20520GDNode" GD0BuiltIn0GDNodes_GD20520GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20520GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20520GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20520)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20520 this "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20520GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20520GDNode% [jclass "GD0BuiltIn0GDNodes_GD20520GDNode"]))
  (GD0BuiltIn0GDNodes_GD20520GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20543GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20543GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20543 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20548 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20566 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20580 (JR.get-field f_gameGlobals this))) jm_process_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20548 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20566 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20580 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20548 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20566 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20580 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20548 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20566 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20580 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20548 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20566 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20580 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD20543GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20543GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20543GDNode" GD0BuiltIn0GDNodes_GD20543GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20543GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20543GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20543)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20543 this "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20543GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20543GDNode% [jclass "GD0BuiltIn0GDNodes_GD20543GDNode"]))
  (GD0BuiltIn0GDNodes_GD20543GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20603GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20603GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20603 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20608 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20627 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20641 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20655 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20673 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20608 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20627 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20641 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20655 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20673 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20608 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20627 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20641 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20655 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20673 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20608 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20627 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20641 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20655 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20673 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20608 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20627 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20641 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20655 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20673 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD20603GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20603GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20603GDNode" GD0BuiltIn0GDNodes_GD20603GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20603GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20603GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20603)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20603 this "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20603GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20603GDNode% [jclass "GD0BuiltIn0GDNodes_GD20603GDNode"]))
  (GD0BuiltIn0GDNodes_GD20603GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20722GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20722GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20722 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20727 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20744 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20727 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20744 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20727 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20744 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20727 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20744 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20727 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20744 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD20722GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20722GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20722GDNode" GD0BuiltIn0GDNodes_GD20722GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20722GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20722GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20722)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20722 this "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20722GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20722GDNode% [jclass "GD0BuiltIn0GDNodes_GD20722GDNode"]))
  (GD0BuiltIn0GDNodes_GD20722GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20744GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20744GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20744 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20749 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20789 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20749 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20789 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20749 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20789 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20749 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20789 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20749 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20789 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20767 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD20744GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20744GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20744GDNode" GD0BuiltIn0GDNodes_GD20744GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20744GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20744GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20744)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20744 this "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20744GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20744GDNode% [jclass "GD0BuiltIn0GDNodes_GD20744GDNode"]))
  (GD0BuiltIn0GDNodes_GD20744GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD20991GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD20991GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20991 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn0GDNodes_GD20991GDNode.jclassValue) GD0BuiltIn0GDNodes_GD20991GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD20991GDNode" GD0BuiltIn0GDNodes_GD20991GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD20991GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD20991GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20991)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20991 this "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD20991GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD20991GDNode% [jclass "GD0BuiltIn0GDNodes_GD20991GDNode"]))
  (GD0BuiltIn0GDNodes_GD20991GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD21014GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD21014GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_21014 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21019 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21037 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21019 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21037 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21019 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21037 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21019 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21037 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21019 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21037 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD21014GDNode.jclassValue) GD0BuiltIn0GDNodes_GD21014GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD21014GDNode" GD0BuiltIn0GDNodes_GD21014GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD21014GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD21014GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 21014)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_21014 this "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD21014GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD21014GDNode% [jclass "GD0BuiltIn0GDNodes_GD21014GDNode"]))
  (GD0BuiltIn0GDNodes_GD21014GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD21072GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD21072GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_21072 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn0GDNodes_GD21072GDNode.jclassValue) GD0BuiltIn0GDNodes_GD21072GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD21072GDNode" GD0BuiltIn0GDNodes_GD21072GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD21072GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD21072GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 21072)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_21072 this "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD21072GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD21072GDNode% [jclass "GD0BuiltIn0GDNodes_GD21072GDNode"]))
  (GD0BuiltIn0GDNodes_GD21072GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD21142GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD21142GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn0GDNodes_GD21142GDNode.jclassValue) GD0BuiltIn0GDNodes_GD21142GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD21142GDNode" GD0BuiltIn0GDNodes_GD21142GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD21142GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD21142GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 21142)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD21142GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD21142GDNode% [jclass "GD0BuiltIn0GDNodes_GD21142GDNode"]))
  (GD0BuiltIn0GDNodes_GD21142GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD21172GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD21172GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_21172 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21177 (JR.get-field f_gameGlobals this))) jm_process_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21177 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21177 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21177 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21177 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (jreturn #f))))))
(define (GD0BuiltIn0GDNodes_GD21172GDNode.jclassValue) GD0BuiltIn0GDNodes_GD21172GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD21172GDNode" GD0BuiltIn0GDNodes_GD21172GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD21172GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD21172GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 21172)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_21172 this "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD21172GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD21172GDNode% [jclass "GD0BuiltIn0GDNodes_GD21172GDNode"]))
  (GD0BuiltIn0GDNodes_GD21172GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn0GDNodes_GD21241GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes_GD21241GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_21241 JR.null])))
(define (GD0BuiltIn0GDNodes_GD21241GDNode.jclassValue) GD0BuiltIn0GDNodes_GD21241GDNode%)
(JR.registerType "GD0BuiltIn0GDNodes_GD21241GDNode" GD0BuiltIn0GDNodes_GD21241GDNode%)

(JR.registerClass! GD0BuiltIn0GDNodes_GD21241GDNode% GDNode% #f)

(define (GD0BuiltIn0GDNodes_GD21241GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 21241)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_21241 this "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn0GDNodes_GD21241GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn0GDNodes_GD21241GDNode% [jclass "GD0BuiltIn0GDNodes_GD21241GDNode"]))
  (GD0BuiltIn0GDNodes_GD21241GDNode.jinit_1 this _jouter)
  this)




</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/layout/GDNode.rkt")
(lazy-require ["../../../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory.rkt" (GD0GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals.rkt" (GD0SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources.rkt" (GD0SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layout/GDStrings.rkt" (GDStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(provide (all-defined-out))

;selectedNodeIdSet=7
(define GD0BuiltIn1GDNodes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_globals JR.null])
    (field [f_imageResources JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> JR.null])
    (field [f_NODE_17658 JR.null])
    (field [f_NODE_17688 JR.null])
    (field [f_NODE_17859 JR.null])
    (field [f_NODE_17956 JR.null])
    (field [f_NODE_17979 JR.null])
    (field [f_NODE_18127 JR.null])
    (field [f_NODE_18188 JR.null])
    (field [f_NODE_18375 JR.null])
    (field [f_NODE_18397 JR.null])
    (field [f_NODE_18456 JR.null])
    (field [f_NODE_18935 JR.null])
    (field [f_NODE_18965 JR.null])
    (field [f_NODE_19029 JR.null])
    (field [f_NODE_19136 JR.null])
    (field [f_NODE_19166 JR.null])
    (field [f_NODE_19206 JR.null])
    (field [f_NODE_19236 JR.null])
    (field [f_NODE_19296 JR.null])
    (field [f_NODE_19356 JR.null])
    (field [f_NODE_19416 JR.null])
    (field [f_NODE_19476 JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> JR.null])
    (field [f_NODE_19559 JR.null])
    (field [f_NODE_19676 JR.null])
    (field [f_NODE_19719 JR.null])
    (field [f_NODE_19786 JR.null])
    (field [f_NODE_19906 JR.null])
    (field [f_NODE_19925 JR.null])
    (field [f_NODE_19968 JR.null])
    (field [f_NODE_19987 JR.null])
    (field [f_NODE_20049 JR.null])
    (field [f_NODE_20258 JR.null])
    (field [f_NODE_20455 JR.null])
    (field [f_NODE_20497 JR.null])
    (field [f_NODE_20699 JR.null])
    (field [f_NODE_20805 JR.null])
    (field [f_NODE_20828 JR.null])
    (field [f_NODE_20877 JR.null])
    (field [f_NODE_21095 JR.null])
    (field [f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> JR.null])
    (field [f_NODE_21267 JR.null])))
(define (GD0BuiltIn1GDNodes.jclassValue) GD0BuiltIn1GDNodes%)
(JR.registerType "GD0BuiltIn1GDNodes" GD0BuiltIn1GDNodes%)

(define GD0BuiltIn1GDNodes.jcell_instance 'jnone)
(define (GD0BuiltIn1GDNodes.jstatic_instance)
  (when (eq? GD0BuiltIn1GDNodes.jcell_instance 'jnone) (set! GD0BuiltIn1GDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD0BuiltIn1GDNodes.jcell_instance)
(define (GD0BuiltIn1GDNodes.jsetstatic_instance value) (set! GD0BuiltIn1GDNodes.jcell_instance value))

(define (GD0BuiltIn1GDNodes.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD0GDObjectsFactory.jm_getInstance_0))
    (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_imageResources this (GD0SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> this (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> this (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> this (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> this (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> this (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> this (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_17658 this (GD0BuiltIn1GDNodes_GD17658GDNode.jnew_1 this))
    (set-field! f_NODE_17688 this (GD0BuiltIn1GDNodes_GD17688GDNode.jnew_1 this))
    (set-field! f_NODE_17859 this (GD0BuiltIn1GDNodes_GD17859GDNode.jnew_1 this))
    (set-field! f_NODE_17956 this (GD0BuiltIn1GDNodes_GD17956GDNode.jnew_1 this))
    (set-field! f_NODE_17979 this (GD0BuiltIn1GDNodes_GD17979GDNode.jnew_1 this))
    (set-field! f_NODE_18127 this (GD0BuiltIn1GDNodes_GD18127GDNode.jnew_1 this))
    (set-field! f_NODE_18188 this (GD0BuiltIn1GDNodes_GD18188GDNode.jnew_1 this))
    (set-field! f_NODE_18375 this (GD0BuiltIn1GDNodes_GD18375GDNode.jnew_1 this))
    (set-field! f_NODE_18397 this (GD0BuiltIn1GDNodes_GD18397GDNode.jnew_1 this))
    (set-field! f_NODE_18456 this (GD0BuiltIn1GDNodes_GD18456GDNode.jnew_1 this))
    (set-field! f_NODE_18935 this (GD0BuiltIn1GDNodes_GD18935GDNode.jnew_1 this))
    (set-field! f_NODE_18965 this (GD0BuiltIn1GDNodes_GD18965GDNode.jnew_1 this))
    (set-field! f_NODE_19029 this (GD0BuiltIn1GDNodes_GD19029GDNode.jnew_1 this))
    (set-field! f_NODE_19136 this (GD0BuiltIn1GDNodes_GD19136GDNode.jnew_1 this))
    (set-field! f_NODE_19166 this (GD0BuiltIn1GDNodes_GD19166GDNode.jnew_1 this))
    (set-field! f_NODE_19206 this (GD0BuiltIn1GDNodes_GD19206GDNode.jnew_1 this))
    (set-field! f_NODE_19236 this (GD0BuiltIn1GDNodes_GD19236GDNode.jnew_1 this))
    (set-field! f_NODE_19296 this (GD0BuiltIn1GDNodes_GD19296GDNode.jnew_1 this))
    (set-field! f_NODE_19356 this (GD0BuiltIn1GDNodes_GD19356GDNode.jnew_1 this))
    (set-field! f_NODE_19416 this (GD0BuiltIn1GDNodes_GD19416GDNode.jnew_1 this))
    (set-field! f_NODE_19476 this (GD0BuiltIn1GDNodes_GD19476GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> this (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_19559 this (GD0BuiltIn1GDNodes_GD19559GDNode.jnew_1 this))
    (set-field! f_NODE_19676 this (GD0BuiltIn1GDNodes_GD19676GDNode.jnew_1 this))
    (set-field! f_NODE_19719 this (GD0BuiltIn1GDNodes_GD19719GDNode.jnew_1 this))
    (set-field! f_NODE_19786 this (GD0BuiltIn1GDNodes_GD19786GDNode.jnew_1 this))
    (set-field! f_NODE_19906 this (GD0BuiltIn1GDNodes_GD19906GDNode.jnew_1 this))
    (set-field! f_NODE_19925 this (GD0BuiltIn1GDNodes_GD19925GDNode.jnew_1 this))
    (set-field! f_NODE_19968 this (GD0BuiltIn1GDNodes_GD19968GDNode.jnew_1 this))
    (set-field! f_NODE_19987 this (GD0BuiltIn1GDNodes_GD19987GDNode.jnew_1 this))
    (set-field! f_NODE_20049 this (GD0BuiltIn1GDNodes_GD20049GDNode.jnew_1 this))
    (set-field! f_NODE_20258 this (GD0BuiltIn1GDNodes_GD20258GDNode.jnew_1 this))
    (set-field! f_NODE_20455 this (GD0BuiltIn1GDNodes_GD20455GDNode.jnew_1 this))
    (set-field! f_NODE_20497 this (GD0BuiltIn1GDNodes_GD20497GDNode.jnew_1 this))
    (set-field! f_NODE_20699 this (GD0BuiltIn1GDNodes_GD20699GDNode.jnew_1 this))
    (set-field! f_NODE_20805 this (GD0BuiltIn1GDNodes_GD20805GDNode.jnew_1 this))
    (set-field! f_NODE_20828 this (GD0BuiltIn1GDNodes_GD20828GDNode.jnew_1 this))
    (set-field! f_NODE_20877 this (GD0BuiltIn1GDNodes_GD20877GDNode.jnew_1 this))
    (set-field! f_NODE_21095 this (GD0BuiltIn1GDNodes_GD21095GDNode.jnew_1 this))
    (set-field! f_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> this (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jnew_1 this))
    (set-field! f_NODE_21267 this (GD0BuiltIn1GDNodes_GD21267GDNode.jnew_1 this))
    (let ()
      (let/ec jreturn (void))))
(define (GD0BuiltIn1GDNodes.jnew_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>  (define this (new GD0BuiltIn1GDNodes% [jclass "GD0BuiltIn1GDNodes"]))
  (GD0BuiltIn1GDNodes.jinit_0 this)
  this)

(define (GD0BuiltIn1GDNodes.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD0BuiltIn1GDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD0BuiltIn1GDNodes.jcell_instance (GD0BuiltIn1GDNodes.jnew_0))))
        (jreturn (GD0BuiltIn1GDNodes.jstatic_instance)))))

;BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jclassValue) GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode" GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17356"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode% [jclass "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode"]))
  (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jclassValue) GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode" GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17386"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode% [jclass "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode"]))
  (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_LeftGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_LeftGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _LeftGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _LeftGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 10 _LeftGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jclassValue) GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode" GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17416"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> this "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode% [jclass "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode"]))
  (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> JR.null])
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_FireGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_FireGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _FireGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _FireGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 12 _FireGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jclassValue) GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode" GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17506"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> this "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode% [jclass "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode"]))
  (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jclassValue) GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode" GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17596"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode% [jclass "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode"]))
  (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> JR.null])))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jclassValue) GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode" GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node17626"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> this "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode% [jclass "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode"]))
  (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD17658GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD17658GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn1GDNodes_GD17658GDNode.jclassValue) GD0BuiltIn1GDNodes_GD17658GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD17658GDNode" GD0BuiltIn1GDNodes_GD17658GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD17658GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD17658GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17658)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD17658GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD17658GDNode% [jclass "GD0BuiltIn1GDNodes_GD17658GDNode"]))
  (GD0BuiltIn1GDNodes_GD17658GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD17688GDNode%
  (class GDNode%
    (super-new)
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD17688GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_17688 JR.null])))
(define (GD0BuiltIn1GDNodes_GD17688GDNode.jclassValue) GD0BuiltIn1GDNodes_GD17688GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD17688GDNode" GD0BuiltIn1GDNodes_GD17688GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD17688GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD17688GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17688)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_17688 this "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD17688GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD17688GDNode% [jclass "GD0BuiltIn1GDNodes_GD17688GDNode"]))
  (GD0BuiltIn1GDNodes_GD17688GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD17859GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD17859GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_17859 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_BackgroundGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_BackgroundGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _BackgroundGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _BackgroundGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 8 _BackgroundGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17864 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17885 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn1GDNodes_GD17859GDNode.jclassValue) GD0BuiltIn1GDNodes_GD17859GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD17859GDNode" GD0BuiltIn1GDNodes_GD17859GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD17859GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD17859GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17859)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_17859 this "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD17859GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD17859GDNode% [jclass "GD0BuiltIn1GDNodes_GD17859GDNode"]))
  (GD0BuiltIn1GDNodes_GD17859GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD17956GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD17956GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_17956 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17961 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17979 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17961 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17979 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17961 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17979 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17961 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17979 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17961 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17979 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD17956GDNode.jclassValue) GD0BuiltIn1GDNodes_GD17956GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD17956GDNode" GD0BuiltIn1GDNodes_GD17956GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD17956GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD17956GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17956)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_17956 this "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD17956GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD17956GDNode% [jclass "GD0BuiltIn1GDNodes_GD17956GDNode"]))
  (GD0BuiltIn1GDNodes_GD17956GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD17979GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD17979GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_gdStrings JR.null])
    (field [f_EVENT_AS_STRING_17979 JR.null])
    (field [f_iterationTotal 0])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.set-field! f_iterationTotal this 0)
            (let/ec jbreak (let jloop () (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17981 (JR.get-field f_gameGlobals this))) jm_process_0)
                    (let/ec jcontinue
                (JR.update! (JR.get-field f_iterationTotal this) jold (JR.i64 (+ jold 1)))
                (when (= (remainder (JR.get-field f_iterationTotal this) 10000) 0)
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.get-field f_EVENT_AS_STRING_17979 this) (JR.get-field f_LONG_RUNNING_WHILE_LOOP (JR.get-field f_gdStrings this))) (JR.str (JR.get-field f_iterationTotal this))) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18027 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18067 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18107 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processEnd_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this))) jm_processEnd_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this))) jm_processEnd_0)) (jloop))))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.set-field! f_iterationTotal this 0)
            (let/ec jbreak (let jloop () (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17981 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                    (let/ec jcontinue
                (JR.update! (JR.get-field f_iterationTotal this) jold (JR.i64 (+ jold 1)))
                (when (= (remainder (JR.get-field f_iterationTotal this) 10000) 0)
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.get-field f_EVENT_AS_STRING_17979 this) (JR.get-field f_LONG_RUNNING_WHILE_LOOP (JR.get-field f_gdStrings this))) (JR.str (JR.get-field f_iterationTotal this))) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18027 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18067 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18107 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processEnd_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this))) jm_processEnd_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this))) jm_processEnd_0)) (jloop))))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.set-field! f_iterationTotal this 0)
            (let/ec jbreak (let jloop () (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17981 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                    (let/ec jcontinue
                (JR.update! (JR.get-field f_iterationTotal this) jold (JR.i64 (+ jold 1)))
                (when (= (remainder (JR.get-field f_iterationTotal this) 10000) 0)
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.get-field f_EVENT_AS_STRING_17979 this) (JR.get-field f_LONG_RUNNING_WHILE_LOOP (JR.get-field f_gdStrings this))) (JR.str (JR.get-field f_iterationTotal this))) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18027 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18067 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18107 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processEnd_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this))) jm_processEnd_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this))) jm_processEnd_0)) (jloop))))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.set-field! f_iterationTotal this 0)
            (let/ec jbreak (let jloop () (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_17981 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                    (let/ec jcontinue
                (JR.update! (JR.get-field f_iterationTotal this) jold (JR.i64 (+ jold 1)))
                (when (= (remainder (JR.get-field f_iterationTotal this) 10000) 0)
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.get-field f_EVENT_AS_STRING_17979 this) (JR.get-field f_LONG_RUNNING_WHILE_LOOP (JR.get-field f_gdStrings this))) (JR.str (JR.get-field f_iterationTotal this))) this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18027 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18067 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18107 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processEnd_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18045 (JR.get-field f_gameGlobals this))) jm_processEnd_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18085 (JR.get-field f_gameGlobals this))) jm_processEnd_0)) (jloop))))
            (jreturn #t))))))
(define (GD0BuiltIn1GDNodes_GD17979GDNode.jclassValue) GD0BuiltIn1GDNodes_GD17979GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD17979GDNode" GD0BuiltIn1GDNodes_GD17979GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD17979GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD17979GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 17979)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_gdStrings this (GDStrings.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_17979 this "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable=")
        
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD17979GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD17979GDNode% [jclass "GD0BuiltIn1GDNodes_GD17979GDNode"]))
  (GD0BuiltIn1GDNodes_GD17979GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD18127GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD18127GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18127 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18132 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18150 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18168 (JR.get-field f_gameGlobals this))) jm_process_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18132 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18150 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18168 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18132 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18150 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18168 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18132 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18150 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18168 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18132 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18150 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18168 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD18127GDNode.jclassValue) GD0BuiltIn1GDNodes_GD18127GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD18127GDNode" GD0BuiltIn1GDNodes_GD18127GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD18127GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD18127GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18127)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18127 this "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD18127GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD18127GDNode% [jclass "GD0BuiltIn1GDNodes_GD18127GDNode"]))
  (GD0BuiltIn1GDNodes_GD18127GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD18188GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD18188GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18188 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn1GDNodes_GD18188GDNode.jclassValue) GD0BuiltIn1GDNodes_GD18188GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD18188GDNode" GD0BuiltIn1GDNodes_GD18188GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD18188GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD18188GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18188)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18188 this "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD18188GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD18188GDNode% [jclass "GD0BuiltIn1GDNodes_GD18188GDNode"]))
  (GD0BuiltIn1GDNodes_GD18188GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD18375GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD18375GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18375 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18380 (JR.get-field f_gameGlobals this))) jm_process_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18397 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18551 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18711 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18890 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18965 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19166 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18380 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18397 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18551 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18711 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18890 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18965 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19166 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18380 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18397 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18551 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18711 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18890 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18965 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19166 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18380 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18397 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18551 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18711 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18890 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18965 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19166 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18380 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18397 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18551 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18711 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18890 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18965 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19166 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD18375GDNode.jclassValue) GD0BuiltIn1GDNodes_GD18375GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD18375GDNode" GD0BuiltIn1GDNodes_GD18375GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD18375GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD18375GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18375)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18375 this "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD18375GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD18375GDNode% [jclass "GD0BuiltIn1GDNodes_GD18375GDNode"]))
  (GD0BuiltIn1GDNodes_GD18375GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD18397GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD18397GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18397 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_Invader1GDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_Invader1GDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_Invader1GDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _Invader1GDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _Invader1GDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 4 _Invader1GDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18402 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18420 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18438 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18456 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn1GDNodes_GD18397GDNode.jclassValue) GD0BuiltIn1GDNodes_GD18397GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD18397GDNode" GD0BuiltIn1GDNodes_GD18397GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD18397GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD18397GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18397)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18397 this "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD18397GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD18397GDNode% [jclass "GD0BuiltIn1GDNodes_GD18397GDNode"]))
  (GD0BuiltIn1GDNodes_GD18397GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD18456GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD18456GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18456 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18461 (JR.get-field f_gameGlobals this))) jm_process_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18461 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18461 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18461 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18461 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD18456GDNode.jclassValue) GD0BuiltIn1GDNodes_GD18456GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD18456GDNode" GD0BuiltIn1GDNodes_GD18456GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD18456GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD18456GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18456)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18456 this "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD18456GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD18456GDNode% [jclass "GD0BuiltIn1GDNodes_GD18456GDNode"]))
  (GD0BuiltIn1GDNodes_GD18456GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD18935GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD18935GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn1GDNodes_GD18935GDNode.jclassValue) GD0BuiltIn1GDNodes_GD18935GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD18935GDNode" GD0BuiltIn1GDNodes_GD18935GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD18935GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD18935GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18935)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD18935GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD18935GDNode% [jclass "GD0BuiltIn1GDNodes_GD18935GDNode"]))
  (GD0BuiltIn1GDNodes_GD18935GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD18965GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD18965GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_18965 JR.null])
    (define/override (jm_process_0)
    (let ([_size3 JR.null][_gdGameLayerList JR.null][_index3 JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _size3 (JR.send (JR.get-field f_EnemyGDGameLayerListOfList (JR.get-field f_globals this)) jm_size_0))
            (begin
                (set! _index3 0)
                (let/ec jbreak (let jloop () (when (&lt; _index3 _size3)
                    (let/ec jcontinue
                (set! _gdGameLayerList (JR.send (JR.get-field f_EnemyGDGameLayerListOfList (JR.get-field f_globals this)) jm_get_1 _index3))
                (JR.send this jm_processList_1 _gdGameLayerList))
                    (set! _index3 (JR.i32 (+ _index3 1))) (jloop)))))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_size3 JR.null][_gdGameLayerList JR.null][_index3 JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _size3 (JR.send (JR.get-field f_EnemyGDGameLayerListOfList (JR.get-field f_globals this)) jm_size_0))
            (begin
                (set! _index3 0)
                (let/ec jbreak (let jloop () (when (&lt; _index3 _size3)
                    (let/ec jcontinue
                (set! _gdGameLayerList (JR.send (JR.get-field f_EnemyGDGameLayerListOfList (JR.get-field f_globals this)) jm_get_1 _index3))
                (JR.send this jm_processList_1 _gdGameLayerList))
                    (set! _index3 (JR.i32 (+ _index3 1))) (jloop)))))
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_EnemyGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _EnemyGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _EnemyGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 0 _EnemyGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_18970 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19072 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn1GDNodes_GD18965GDNode.jclassValue) GD0BuiltIn1GDNodes_GD18965GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD18965GDNode" GD0BuiltIn1GDNodes_GD18965GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD18965GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD18965GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 18965)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_18965 this "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD18965GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD18965GDNode% [jclass "GD0BuiltIn1GDNodes_GD18965GDNode"]))
  (GD0BuiltIn1GDNodes_GD18965GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19029GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19029GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19029 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19034 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19052 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19034 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19052 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19034 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19052 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19034 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19052 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19034 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19052 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19029GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19029GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19029GDNode" GD0BuiltIn1GDNodes_GD19029GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19029GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19029GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19029)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19029 this "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19029GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19029GDNode% [jclass "GD0BuiltIn1GDNodes_GD19029GDNode"]))
  (GD0BuiltIn1GDNodes_GD19029GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19136GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19136GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn1GDNodes_GD19136GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19136GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19136GDNode" GD0BuiltIn1GDNodes_GD19136GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19136GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19136GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19136)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19136GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19136GDNode% [jclass "GD0BuiltIn1GDNodes_GD19136GDNode"]))
  (GD0BuiltIn1GDNodes_GD19136GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19166GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19166GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19166 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19171 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19190 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19171 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19190 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19171 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19190 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19171 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19190 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19171 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19190 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19166GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19166GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19166GDNode" GD0BuiltIn1GDNodes_GD19166GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19166GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19166GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19166)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19166 this "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19166GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19166GDNode% [jclass "GD0BuiltIn1GDNodes_GD19166GDNode"]))
  (GD0BuiltIn1GDNodes_GD19166GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19206GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19206GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD0BuiltIn1GDNodes_GD19206GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19206GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19206GDNode" GD0BuiltIn1GDNodes_GD19206GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19206GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19206GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19206)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19206GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19206GDNode% [jclass "GD0BuiltIn1GDNodes_GD19206GDNode"]))
  (GD0BuiltIn1GDNodes_GD19206GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19236GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19236GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19236 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19241 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19259 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19277 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19241 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19259 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19277 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19241 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19259 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19277 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19241 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19259 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19277 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19241 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19259 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19277 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19236GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19236GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19236GDNode" GD0BuiltIn1GDNodes_GD19236GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19236GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19236GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19236)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19236 this "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19236GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19236GDNode% [jclass "GD0BuiltIn1GDNodes_GD19236GDNode"]))
  (GD0BuiltIn1GDNodes_GD19236GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19296GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19296GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19296 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19301 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19319 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19337 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19301 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19319 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19337 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19301 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19319 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19337 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19301 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19319 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19337 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19301 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19319 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19337 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19296GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19296GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19296GDNode" GD0BuiltIn1GDNodes_GD19296GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19296GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19296GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19296)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19296 this "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19296GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19296GDNode% [jclass "GD0BuiltIn1GDNodes_GD19296GDNode"]))
  (GD0BuiltIn1GDNodes_GD19296GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19356GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19356GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19356 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19361 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19379 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19397 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19361 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19379 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19397 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19361 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19379 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19397 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19361 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19379 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19397 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19361 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19379 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19397 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19356GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19356GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19356GDNode" GD0BuiltIn1GDNodes_GD19356GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19356GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19356GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19356)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19356 this "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19356GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19356GDNode% [jclass "GD0BuiltIn1GDNodes_GD19356GDNode"]))
  (GD0BuiltIn1GDNodes_GD19356GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19416GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19416GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19416 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19421 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19439 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19457 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19421 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19439 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19457 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19421 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19439 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19457 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19421 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19439 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19457 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19421 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19439 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19457 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19416GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19416GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19416GDNode" GD0BuiltIn1GDNodes_GD19416GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19416GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19416GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19416)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19416 this "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19416GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19416GDNode% [jclass "GD0BuiltIn1GDNodes_GD19416GDNode"]))
  (GD0BuiltIn1GDNodes_GD19416GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19476GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19476GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19476 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19481 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19499 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19517 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19481 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19499 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19517 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19481 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19499 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19517 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19481 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19499 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19517 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19481 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19499 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19517 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19476GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19476GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19476GDNode" GD0BuiltIn1GDNodes_GD19476GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19476GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19476GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19476)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19476 this "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19476GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19476GDNode% [jclass "GD0BuiltIn1GDNodes_GD19476GDNode"]))
  (GD0BuiltIn1GDNodes_GD19476GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jclassValue) GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode" GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node19536"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> this "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode% [jclass "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode"]))
  (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19559GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19559GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19559 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19564 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19578 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19592 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19606 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19620 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19634 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19652 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19719 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19786 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19564 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19578 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19592 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19606 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19620 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19634 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19652 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19719 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19786 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19564 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19578 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19592 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19606 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19620 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19634 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19652 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19719 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19786 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19559GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19559GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19559GDNode" GD0BuiltIn1GDNodes_GD19559GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19559GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19559GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19559)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19559 this "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19559GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19559GDNode% [jclass "GD0BuiltIn1GDNodes_GD19559GDNode"]))
  (GD0BuiltIn1GDNodes_GD19559GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19676GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19676GDNode")
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19676 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19681 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19699 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19681 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19699 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19681 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19699 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19681 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19699 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19681 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19699 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19676GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19676GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19676GDNode" GD0BuiltIn1GDNodes_GD19676GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19676GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19676GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19676)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19676 this "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19676GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19676GDNode% [jclass "GD0BuiltIn1GDNodes_GD19676GDNode"]))
  (GD0BuiltIn1GDNodes_GD19676GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19719GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19719GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19719 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19724 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19743 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19724 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19743 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19724 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19743 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19719GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19719GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19719GDNode" GD0BuiltIn1GDNodes_GD19719GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19719GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19719GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19719)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19719 this "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19719GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19719GDNode% [jclass "GD0BuiltIn1GDNodes_GD19719GDNode"]))
  (GD0BuiltIn1GDNodes_GD19719GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19786GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19786GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19786 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19791 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19810 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19791 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19810 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19791 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19810 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19786GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19786GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19786GDNode" GD0BuiltIn1GDNodes_GD19786GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19786GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19786GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19786)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19786 this "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19786GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19786GDNode% [jclass "GD0BuiltIn1GDNodes_GD19786GDNode"]))
  (GD0BuiltIn1GDNodes_GD19786GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19906GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19906GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19906 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19911 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19925 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19911 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19925 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19911 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19925 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19906GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19906GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19906GDNode" GD0BuiltIn1GDNodes_GD19906GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19906GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19906GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19906)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19906 this "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19906GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19906GDNode% [jclass "GD0BuiltIn1GDNodes_GD19906GDNode"]))
  (GD0BuiltIn1GDNodes_GD19906GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19925GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19925GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19925 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19930 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19948 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19930 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19948 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19930 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19948 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19930 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19948 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19930 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19948 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19925GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19925GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19925GDNode" GD0BuiltIn1GDNodes_GD19925GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19925GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19925GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19925)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19925 this "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19925GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19925GDNode% [jclass "GD0BuiltIn1GDNodes_GD19925GDNode"]))
  (GD0BuiltIn1GDNodes_GD19925GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19968GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19968GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19968 JR.null])
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19973 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19987 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19973 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19987 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19973 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19987 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19968GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19968GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19968GDNode" GD0BuiltIn1GDNodes_GD19968GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19968GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19968GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19968)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19968 this "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19968GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19968GDNode% [jclass "GD0BuiltIn1GDNodes_GD19968GDNode"]))
  (GD0BuiltIn1GDNodes_GD19968GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD19987GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD19987GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_19987 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19992 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20010 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19992 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20010 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19992 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20010 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19992 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20010 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_19992 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20010 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD19987GDNode.jclassValue) GD0BuiltIn1GDNodes_GD19987GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD19987GDNode" GD0BuiltIn1GDNodes_GD19987GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD19987GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD19987GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 19987)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_19987 this "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD19987GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD19987GDNode% [jclass "GD0BuiltIn1GDNodes_GD19987GDNode"]))
  (GD0BuiltIn1GDNodes_GD19987GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD20049GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD20049GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20049 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20054 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20094 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20054 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20094 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20054 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this))) jm_processCreate_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20094 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20054 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20094 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this))) jm_processEnd_0)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20054 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20094 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20072 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD20049GDNode.jclassValue) GD0BuiltIn1GDNodes_GD20049GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD20049GDNode" GD0BuiltIn1GDNodes_GD20049GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD20049GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD20049GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20049)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20049 this "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD20049GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD20049GDNode% [jclass "GD0BuiltIn1GDNodes_GD20049GDNode"]))
  (GD0BuiltIn1GDNodes_GD20049GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD20258GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD20258GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20258 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20263 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20282 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20296 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20328 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20263 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20282 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20296 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20328 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20263 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20282 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20296 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20328 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20263 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20282 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20296 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20328 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20263 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20282 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20296 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20328 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD20258GDNode.jclassValue) GD0BuiltIn1GDNodes_GD20258GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD20258GDNode" GD0BuiltIn1GDNodes_GD20258GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD20258GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD20258GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20258)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20258 this "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD20258GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD20258GDNode% [jclass "GD0BuiltIn1GDNodes_GD20258GDNode"]))
  (GD0BuiltIn1GDNodes_GD20258GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD20455GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD20455GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20455 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20460 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20478 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20460 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20478 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20460 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20478 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20460 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20478 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20460 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20478 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD20455GDNode.jclassValue) GD0BuiltIn1GDNodes_GD20455GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD20455GDNode" GD0BuiltIn1GDNodes_GD20455GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD20455GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD20455GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20455)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20455 this "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD20455GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD20455GDNode% [jclass "GD0BuiltIn1GDNodes_GD20455GDNode"]))
  (GD0BuiltIn1GDNodes_GD20455GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD20497GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD20497GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20497 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn1GDNodes_GD20497GDNode.jclassValue) GD0BuiltIn1GDNodes_GD20497GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD20497GDNode" GD0BuiltIn1GDNodes_GD20497GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD20497GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD20497GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20497)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20497 this "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD20497GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD20497GDNode% [jclass "GD0BuiltIn1GDNodes_GD20497GDNode"]))
  (GD0BuiltIn1GDNodes_GD20497GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD20699GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD20699GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20699 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn1GDNodes_GD20699GDNode.jclassValue) GD0BuiltIn1GDNodes_GD20699GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD20699GDNode" GD0BuiltIn1GDNodes_GD20699GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD20699GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD20699GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20699)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20699 this "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD20699GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD20699GDNode% [jclass "GD0BuiltIn1GDNodes_GD20699GDNode"]))
  (GD0BuiltIn1GDNodes_GD20699GDNode.jinit_1 this _jouter)
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>  this)


;BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD20805GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD20805GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20805 JR.null])
    (define/override (jm_process_0)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processStats_0)
            (set! _gdGameLayerList (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn (JR.send this jm_process_0)))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ([_gdGameLayerList JR.null])
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (set! _gdGameLayerList (JR.get-field f_UFOGDGameLayerList (JR.get-field f_globals this)))
            (JR.send this jm_processList_1 _gdGameLayerList)
            (jreturn #t))))
    (define/public (jm_processList_1 _gdGameLayerList)
    (let ([_UFOGDGameLayer JR.null][_index JR.null][_initialSize JR.null])
      (let/ec jreturn
            (set! _UFOGDGameLayer JR.null)
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (&lt; _index (JR.send _gdGameLayerList jm_size_0))
                    (let/ec jcontinue
                (set! _initialSize (JR.send _gdGameLayerList jm_size_0))
                (set! _UFOGDGameLayer (JR.send _gdGameLayerList jm_get_1 _index))
                (vector-set! (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)) 15 _UFOGDGameLayer)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20810 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20828 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (when (&gt; _initialSize (JR.send _gdGameLayerList jm_size_0))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))
                (set! _index (JR.i32 (+ _index 1)))) (jloop)))))))))
(define (GD0BuiltIn1GDNodes_GD20805GDNode.jclassValue) GD0BuiltIn1GDNodes_GD20805GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD20805GDNode" GD0BuiltIn1GDNodes_GD20805GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD20805GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD20805GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20805)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20805 this "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD20805GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD20805GDNode% [jclass "GD0BuiltIn1GDNodes_GD20805GDNode"]))
  (GD0BuiltIn1GDNodes_GD20805GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD20828GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD20828GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20828 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20833 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20847 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20833 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20847 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20833 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20847 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20833 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20847 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20833 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20847 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD20828GDNode.jclassValue) GD0BuiltIn1GDNodes_GD20828GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD20828GDNode" GD0BuiltIn1GDNodes_GD20828GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD20828GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD20828GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20828)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20828 this "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD20828GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD20828GDNode% [jclass "GD0BuiltIn1GDNodes_GD20828GDNode"]))
  (GD0BuiltIn1GDNodes_GD20828GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD20877GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD20877GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_20877 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20882 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20901 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20915 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20929 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20947 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20965 (JR.get-field f_gameGlobals this))) jm_processGD_1 (JR.get-field f_tempGameLayerArray (JR.get-field f_gameGlobals this)))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20882 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20901 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20915 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20929 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20947 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20965 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20882 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20901 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20915 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20929 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20947 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20965 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20882 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20901 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20915 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20929 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20947 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20965 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20882 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20901 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20915 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20929 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20947 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_20965 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD20877GDNode.jclassValue) GD0BuiltIn1GDNodes_GD20877GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD20877GDNode" GD0BuiltIn1GDNodes_GD20877GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD20877GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD20877GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 20877)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_20877 this "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD20877GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD20877GDNode% [jclass "GD0BuiltIn1GDNodes_GD20877GDNode"]))
  (GD0BuiltIn1GDNodes_GD20877GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD21095GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD21095GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_21095 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21100 (JR.get-field f_gameGlobals this))) jm_process_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21100 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21100 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21100 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21100 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD21095GDNode.jclassValue) GD0BuiltIn1GDNodes_GD21095GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD21095GDNode" GD0BuiltIn1GDNodes_GD21095GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD21095GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD21095GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 21095)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_21095 this "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD21095GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD21095GDNode% [jclass "GD0BuiltIn1GDNodes_GD21095GDNode"]))
  (GD0BuiltIn1GDNodes_GD21095GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (jreturn #t))))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jclassValue) GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode" GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this </xsl:text><xsl:value-of select="$node21119"/><xsl:text>)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> this "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode% [jclass "GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode"]))
  (GD0BuiltIn1GDNodes_GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD0BuiltIn1GDNodes_GD21267GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes_GD21267GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_21267 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21272 (JR.get-field f_gameGlobals this))) jm_process_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21290 (JR.get-field f_gameGlobals this))) jm_process_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21272 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21290 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21272 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21290 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21272 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21290 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21272 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_21290 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
            (jreturn #f))))))
(define (GD0BuiltIn1GDNodes_GD21267GDNode.jclassValue) GD0BuiltIn1GDNodes_GD21267GDNode%)
(JR.registerType "GD0BuiltIn1GDNodes_GD21267GDNode" GD0BuiltIn1GDNodes_GD21267GDNode%)

(JR.registerClass! GD0BuiltIn1GDNodes_GD21267GDNode% GDNode% #f)

(define (GD0BuiltIn1GDNodes_GD21267GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 21267)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_21267 this "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD0BuiltIn1GDNodes_GD21267GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD0BuiltIn1GDNodes_GD21267GDNode% [jclass "GD0BuiltIn1GDNodes_GD21267GDNode"]))
  (GD0BuiltIn1GDNodes_GD21267GDNode.jinit_1 this _jouter)
  this)




</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/layout/GDNode.rkt")
(lazy-require ["../../../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources.rkt" (GD1SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(provide (all-defined-out))

;selectedNodeIdSet=4
(define GD1BuiltIn0GDNodes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_globals JR.null])
    (field [f_imageResources JR.null])
    (field [f_NODE_22250 JR.null])
    (field [f_NODE_22424 JR.null])))
(define (GD1BuiltIn0GDNodes.jclassValue) GD1BuiltIn0GDNodes%)
(JR.registerType "GD1BuiltIn0GDNodes" GD1BuiltIn0GDNodes%)

(define GD1BuiltIn0GDNodes.jcell_instance 'jnone)
(define (GD1BuiltIn0GDNodes.jstatic_instance)
  (when (eq? GD1BuiltIn0GDNodes.jcell_instance 'jnone) (set! GD1BuiltIn0GDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1BuiltIn0GDNodes.jcell_instance)
(define (GD1BuiltIn0GDNodes.jsetstatic_instance value) (set! GD1BuiltIn0GDNodes.jcell_instance value))

(define (GD1BuiltIn0GDNodes.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_imageResources this (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_NODE_22250 this (GD1BuiltIn0GDNodes_GD22250GDNode.jnew_1 this))
    (set-field! f_NODE_22424 this (GD1BuiltIn0GDNodes_GD22424GDNode.jnew_1 this))
    (let ()
      (let/ec jreturn (void))))
(define (GD1BuiltIn0GDNodes.jnew_0)
  (define this (new GD1BuiltIn0GDNodes% [jclass "GD1BuiltIn0GDNodes"]))
  (GD1BuiltIn0GDNodes.jinit_0 this)
  this)

(define (GD1BuiltIn0GDNodes.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1BuiltIn0GDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1BuiltIn0GDNodes.jcell_instance (GD1BuiltIn0GDNodes.jnew_0))))
        (jreturn (GD1BuiltIn0GDNodes.jstatic_instance)))))

;BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD1BuiltIn0GDNodes_GD22250GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes_GD22250GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_22250 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22255 (JR.get-field f_gameGlobals this))) jm_process_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22266 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22284 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22302 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22320 (JR.get-field f_gameGlobals this))) jm_process_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22338 (JR.get-field f_gameGlobals this))) jm_process_0)))
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22255 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22266 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22284 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22302 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22320 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22338 (JR.get-field f_gameGlobals this))) jm_processIndex_1 _index3)))
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22255 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22266 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22284 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22302 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22320 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22338 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22255 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22266 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22284 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22302 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22320 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22338 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22255 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22266 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22284 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22302 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22320 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22338 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD1BuiltIn0GDNodes_GD22250GDNode.jclassValue) GD1BuiltIn0GDNodes_GD22250GDNode%)
(JR.registerType "GD1BuiltIn0GDNodes_GD22250GDNode" GD1BuiltIn0GDNodes_GD22250GDNode%)

(JR.registerClass! GD1BuiltIn0GDNodes_GD22250GDNode% GDNode% #f)

(define (GD1BuiltIn0GDNodes_GD22250GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 22250)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_22250 this "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD1BuiltIn0GDNodes_GD22250GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD1BuiltIn0GDNodes_GD22250GDNode% [jclass "GD1BuiltIn0GDNodes_GD22250GDNode"]))
  (GD1BuiltIn0GDNodes_GD22250GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD1BuiltIn0GDNodes_GD22424GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes_GD22424GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_22424 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22429 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22440 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22429 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22440 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22429 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22440 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD1BuiltIn0GDNodes_GD22424GDNode.jclassValue) GD1BuiltIn0GDNodes_GD22424GDNode%)
(JR.registerType "GD1BuiltIn0GDNodes_GD22424GDNode" GD1BuiltIn0GDNodes_GD22424GDNode%)

(JR.registerClass! GD1BuiltIn0GDNodes_GD22424GDNode% GDNode% #f)

(define (GD1BuiltIn0GDNodes_GD22424GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 22424)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_22424 this "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD1BuiltIn0GDNodes_GD22424GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD1BuiltIn0GDNodes_GD22424GDNode% [jclass "GD1BuiltIn0GDNodes_GD22424GDNode"]))
  (GD1BuiltIn0GDNodes_GD22424GDNode.jinit_1 this _jouter)
  this)




</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas.node.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/game/layout/GDNode.rkt")
(lazy-require ["../../../../../../org/allbinary/canvas/GameGlobalsFactory.rkt" (GameGlobalsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory.rkt" (GD1GDObjectsFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals.rkt" (GD1SpecialAnimationGlobals.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources.rkt" (GD1SpecialAnimationImageResources.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes.rkt" (GDExtensionGDNodes.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(provide (all-defined-out))

;selectedNodeIdSet=7
(define GD1BuiltIn1GDNodes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_nullUtil JR.null])
    (field [f_arrayUtil JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_gameTickDisplayInfoSingleton JR.null])
    (field [f_gameGlobalsFactory JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_gdObjectsFactory JR.null])
    (field [f_globals JR.null])
    (field [f_imageResources JR.null])
    (field [f_NODE_22357 JR.null])
    (field [f_NODE_22387 JR.null])))
(define (GD1BuiltIn1GDNodes.jclassValue) GD1BuiltIn1GDNodes%)
(JR.registerType "GD1BuiltIn1GDNodes" GD1BuiltIn1GDNodes%)

(define GD1BuiltIn1GDNodes.jcell_instance 'jnone)
(define (GD1BuiltIn1GDNodes.jstatic_instance)
  (when (eq? GD1BuiltIn1GDNodes.jcell_instance 'jnone) (set! GD1BuiltIn1GDNodes.jcell_instance (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  GD1BuiltIn1GDNodes.jcell_instance)
(define (GD1BuiltIn1GDNodes.jsetstatic_instance value) (set! GD1BuiltIn1GDNodes.jcell_instance value))

(define (GD1BuiltIn1GDNodes.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
    (set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    (set-field! f_gameTickDisplayInfoSingleton this (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (set-field! f_gameGlobalsFactory this (GameGlobalsFactory.jm_getInstance_0))
    (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
    (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
    (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
    (set-field! f_gdObjectsFactory this (GD1GDObjectsFactory.jm_getInstance_0))
    (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (set-field! f_imageResources this (GD1SpecialAnimationImageResources.jm_getInstance_0))
    (set-field! f_NODE_22357 this (GD1BuiltIn1GDNodes_GD22357GDNode.jnew_1 this))
    (set-field! f_NODE_22387 this (GD1BuiltIn1GDNodes_GD22387GDNode.jnew_1 this))
    (let ()
      (let/ec jreturn (void))))
(define (GD1BuiltIn1GDNodes.jnew_0)
  (define this (new GD1BuiltIn1GDNodes% [jclass "GD1BuiltIn1GDNodes"]))
  (GD1BuiltIn1GDNodes.jinit_0 this)
  this)

(define (GD1BuiltIn1GDNodes.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (GD1BuiltIn1GDNodes.jstatic_instance) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! GD1BuiltIn1GDNodes.jcell_instance (GD1BuiltIn1GDNodes.jnew_0))))
        (jreturn (GD1BuiltIn1GDNodes.jstatic_instance)))))

;BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD1BuiltIn1GDNodes_GD22357GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes_GD22357GDNode")
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])))
(define (GD1BuiltIn1GDNodes_GD22357GDNode.jclassValue) GD1BuiltIn1GDNodes_GD22357GDNode%)
(JR.registerType "GD1BuiltIn1GDNodes_GD22357GDNode" GD1BuiltIn1GDNodes_GD22357GDNode%)

(JR.registerClass! GD1BuiltIn1GDNodes_GD22357GDNode% GDNode% #f)

(define (GD1BuiltIn1GDNodes_GD22357GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 22357)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD1BuiltIn1GDNodes_GD22357GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD1BuiltIn1GDNodes_GD22357GDNode% [jclass "GD1BuiltIn1GDNodes_GD22357GDNode"]))
  (GD1BuiltIn1GDNodes_GD22357GDNode.jinit_1 this _jouter)
  this)


;BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
(define GD1BuiltIn1GDNodes_GD22387GDNode%
  (class GDNode%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes_GD22387GDNode")
    (inherit/super jm_processStats_0 jm_processMotionStats_1 jm_processGDStats_1 jm_processReleasedStats_0)
    (field [f_jouter JR.null])
    (field [f_nullUtil JR.null])
    (field [f_gdUtil JR.null])
    (field [f_gameGlobals JR.null])
    (field [f_gdExtensionGDNodes JR.null])
    (field [f_globals JR.null])
    (field [f_EVENT_AS_STRING_22387 JR.null])
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processIndex_1 _index3)
    (let ()
      (let/ec jreturn
            (super jm_processStats_0)
            (jreturn #t))))
    (define/override (jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
    (let ()
      (let/ec jreturn
            (super jm_processMotionStats_1 _motionGestureEvent)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22392 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22406 (JR.get-field f_gameGlobals this))) jm_processMotion_2 _motionGestureEvent _lastMotionGestureInput)))
            (jreturn #t))))
    (define/override (jm_processGD_1 _gameLayerArray)
    (let ()
      (let/ec jreturn
            (super jm_processGDStats_1 _gameLayerArray)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22392 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22406 (JR.get-field f_gameGlobals this))) jm_processGD_1 _gameLayerArray)))
            (jreturn #t))))
    (define/override (jm_processReleased_0)
    (let ()
      (let/ec jreturn
            (super jm_processReleasedStats_0)
            (when (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22392 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (begin
                (JR.send (vector-ref (JR.get-field f_nodeArray (JR.get-field f_gameGlobals this)) (JR.get-field f_NODE_22406 (JR.get-field f_gameGlobals this))) jm_processReleased_0)
                (jreturn #t)))
            (jreturn #f))))))
(define (GD1BuiltIn1GDNodes_GD22387GDNode.jclassValue) GD1BuiltIn1GDNodes_GD22387GDNode%)
(JR.registerType "GD1BuiltIn1GDNodes_GD22387GDNode" GD1BuiltIn1GDNodes_GD22387GDNode%)

(JR.registerClass! GD1BuiltIn1GDNodes_GD22387GDNode% GDNode% #f)

(define (GD1BuiltIn1GDNodes_GD22387GDNode.jinit_1 this _jouter)
  (GDNode.jinit_1 this 22387)
        
        (set-field! f_nullUtil this (NullUtil.jm_getInstance_0))
        (set-field! f_gdUtil this (GDUtil.jm_getInstance_0))
        (set-field! f_gameGlobals this (GDGameGlobals.jm_getInstance_0))
        (set-field! f_gdExtensionGDNodes this (GDExtensionGDNodes.jm_getInstance_0))
        (set-field! f_globals this (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (set-field! f_EVENT_AS_STRING_22387 this "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable=")
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_jouter this _jouter))))
(define (GD1BuiltIn1GDNodes_GD22387GDNode.jnew_1 _jouter)
  (JR.clinitChain GDNode%)
  (define this (new GD1BuiltIn1GDNodes_GD22387GDNode% [jclass "GD1BuiltIn1GDNodes_GD22387GDNode"]))
  (GD1BuiltIn1GDNodes_GD22387GDNode.jinit_1 this _jouter)
  this)




</xsl:text>
</xsl:template>
</xsl:stylesheet>
