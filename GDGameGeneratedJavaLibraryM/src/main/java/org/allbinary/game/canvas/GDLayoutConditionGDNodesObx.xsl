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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationConditionGDNodes extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationConditionGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_stringUtil*: Object
    f_EMPTY_STRING*: Object
    f_touchScreenFactory*: Object
    f_touchMotionGestureFactory*: Object
    f_rectangleCollisionUtil*: Object
    f_smallIntegerSingletonFactory*: Object
    f_groupLayerManagerListener*: Object
    f_gameGlobalsFactory*: Object
    f_gdNodes*: Object
    f_objectStrings*: Object
    f_gdNodeStatsFactory*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes__sinit: BOOLEAN
  GD0SpecialAnimationConditionGDNodes__sv_instance*: Object
PROCEDURE GD0SpecialAnimationConditionGDNodes__sget_instance*(): Object; BEGIN GD0SpecialAnimationConditionGDNodes__clinit(); RETURN GD0SpecialAnimationConditionGDNodes__sv_instance END GD0SpecialAnimationConditionGDNodes__sget_instance;
PROCEDURE GD0SpecialAnimationConditionGDNodes__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationConditionGDNodes__clinit(); GD0SpecialAnimationConditionGDNodes__sv_instance := v; RETURN v END GD0SpecialAnimationConditionGDNodes__sset_instance;
PROCEDURE GD0SpecialAnimationConditionGDNodes__clinit*();
BEGIN
    IF GD0SpecialAnimationConditionGDNodes__sinit THEN RETURN END
    GD0SpecialAnimationConditionGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationConditionGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationConditionGDNodes__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes__initFields*(this: GD0SpecialAnimationConditionGDNodes);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_EMPTY_STRING := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_touchScreenFactory := TouchScreenFactory__s_getInstance_0__h()
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_groupLayerManagerListener := GroupLayerManagerListener__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdNodes := jm_getOrCreateInstance_1__hI__cGDNodeUtil(GDNodeUtil__s_getInstance_0__h(), 0)
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD0SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD0SpecialAnimationGDResources__s_getInstance_0__h()
END GD0SpecialAnimationConditionGDNodes__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationConditionGDNodes__clinit()
        IF (GD0SpecialAnimationConditionGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationConditionGDNodes__sget_instance() := GD0SpecialAnimationConditionGDNodes__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationConditionGDNodes(GD0SpecialAnimationConditionGDNodes__sget_instance())
    RETURN NIL
END GD0SpecialAnimationConditionGDNodes__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationConditionGDNodes__init_0__p*(this: GD0SpecialAnimationConditionGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>: Object
    l_NODE_17961: Object
    l_NODE_17981: Object
    l_NODE_18246: Object
    l_NODE_18306: Object
    l_NODE_18380: Object
    l_NODE_18461: Object
    l_NODE_18463: Object
    l_NODE_18481: Object
    l_NODE_18615: Object
    l_NODE_18617: Object
    l_NODE_18635: Object
    l_NODE_18775: Object
    l_NODE_18777: Object
    l_NODE_18795: Object
    l_NODE_18975: Object
    l_NODE_19034: Object
    l_NODE_19077: Object
    l_NODE_19171: Object
    l_NODE_19241: Object
    l_NODE_19301: Object
    l_NODE_19361: Object
    l_NODE_19421: Object
    l_NODE_19481: Object
    l_NODE_19564: Object
    l_NODE_19657: Object
    l_NODE_19681: Object
    l_NODE_19724: Object
    l_NODE_19748: Object
    l_NODE_19791: Object
    l_NODE_19815: Object
    l_NODE_19911: Object
    l_NODE_19930: Object
    l_NODE_19973: Object
    l_NODE_19992: Object
    l_NODE_20035: Object
    l_NODE_20054: Object
    l_NODE_20149: Object
    l_NODE_20263: Object
    l_NODE_20359: Object
    l_NODE_20460: Object
    l_NODE_20548: Object
    l_NODE_20608: Object
    l_NODE_20727: Object
    l_NODE_20749: Object
    l_NODE_20833: Object
    l_NODE_20882: Object
    l_NODE_21019: Object
    l_NODE_21177: Object
    l_NODE_21179: Object
    l_NODE_21198: Object
    l_e: Object
    jres_N112034: JAny
    jexc_N112034: Object
    jtbrk_N112034: BOOLEAN
    jtcont_N112034: BOOLEAN
  PROCEDURE jtry_N112034();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> := GD0SpecialAnimationConditionGDNodes_1__anew(this, </xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals), l_NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)
            l_NODE_17961 := GD0SpecialAnimationConditionGDNodes_2__anew(this, 17961)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17961__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17961")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17961__cGDGameGlobals(this.f_gameGlobals), l_NODE_17961)
            l_NODE_17981 := GD0SpecialAnimationConditionGDNodes_3__anew(this, 17981)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17981__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("17981")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_17981__cGDGameGlobals(this.f_gameGlobals), l_NODE_17981)
            l_NODE_18246 := GD0SpecialAnimationConditionGDNodes_4__anew(this, 18246)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18246__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18246")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18246__cGDGameGlobals(this.f_gameGlobals), l_NODE_18246)
            l_NODE_18306 := GD0SpecialAnimationConditionGDNodes_5__anew(this, 18306)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18306__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18306")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18306__cGDGameGlobals(this.f_gameGlobals), l_NODE_18306)
            l_NODE_18380 := GD0SpecialAnimationConditionGDNodes_6__anew(this, 18380)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18380__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18380")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18380__cGDGameGlobals(this.f_gameGlobals), l_NODE_18380)
            l_NODE_18461 := GD0SpecialAnimationConditionGDNodes_7__anew(this, 18461)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18461__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18461")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18461__cGDGameGlobals(this.f_gameGlobals), l_NODE_18461)
            l_NODE_18463 := GD0SpecialAnimationConditionGDNodes_8__anew(this, 18463)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18463__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18463")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18463__cGDGameGlobals(this.f_gameGlobals), l_NODE_18463)
            l_NODE_18481 := GD0SpecialAnimationConditionGDNodes_9__anew(this, 18481)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18481__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18481")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18481__cGDGameGlobals(this.f_gameGlobals), l_NODE_18481)
            l_NODE_18615 := GD0SpecialAnimationConditionGDNodes_10__anew(this, 18615)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18615__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18615")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18615__cGDGameGlobals(this.f_gameGlobals), l_NODE_18615)
            l_NODE_18617 := GD0SpecialAnimationConditionGDNodes_11__anew(this, 18617)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18617__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18617")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18617__cGDGameGlobals(this.f_gameGlobals), l_NODE_18617)
            l_NODE_18635 := GD0SpecialAnimationConditionGDNodes_12__anew(this, 18635)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18635__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18635")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18635__cGDGameGlobals(this.f_gameGlobals), l_NODE_18635)
            l_NODE_18775 := GD0SpecialAnimationConditionGDNodes_13__anew(this, 18775)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18775__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18775")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18775__cGDGameGlobals(this.f_gameGlobals), l_NODE_18775)
            l_NODE_18777 := GD0SpecialAnimationConditionGDNodes_14__anew(this, 18777)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18777__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18777")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18777__cGDGameGlobals(this.f_gameGlobals), l_NODE_18777)
            l_NODE_18795 := GD0SpecialAnimationConditionGDNodes_15__anew(this, 18795)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18795__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18795")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18795__cGDGameGlobals(this.f_gameGlobals), l_NODE_18795)
            l_NODE_18975 := GD0SpecialAnimationConditionGDNodes_16__anew(this, 18975)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18975__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("18975")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18975__cGDGameGlobals(this.f_gameGlobals), l_NODE_18975)
            l_NODE_19034 := GD0SpecialAnimationConditionGDNodes_17__anew(this, 19034)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19034__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19034")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19034__cGDGameGlobals(this.f_gameGlobals), l_NODE_19034)
            l_NODE_19077 := GD0SpecialAnimationConditionGDNodes_18__anew(this, 19077)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19077__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19077")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19077__cGDGameGlobals(this.f_gameGlobals), l_NODE_19077)
            l_NODE_19171 := GD0SpecialAnimationConditionGDNodes_19__anew(this, 19171)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19171__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19171")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19171__cGDGameGlobals(this.f_gameGlobals), l_NODE_19171)
            l_NODE_19241 := GD0SpecialAnimationConditionGDNodes_20__anew(this, 19241)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19241__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19241")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19241__cGDGameGlobals(this.f_gameGlobals), l_NODE_19241)
            l_NODE_19301 := GD0SpecialAnimationConditionGDNodes_21__anew(this, 19301)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19301__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19301")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19301__cGDGameGlobals(this.f_gameGlobals), l_NODE_19301)
            l_NODE_19361 := GD0SpecialAnimationConditionGDNodes_22__anew(this, 19361)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19361__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19361")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19361__cGDGameGlobals(this.f_gameGlobals), l_NODE_19361)
            l_NODE_19421 := GD0SpecialAnimationConditionGDNodes_23__anew(this, 19421)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19421__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19421")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19421__cGDGameGlobals(this.f_gameGlobals), l_NODE_19421)
            l_NODE_19481 := GD0SpecialAnimationConditionGDNodes_24__anew(this, 19481)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19481__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19481")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19481__cGDGameGlobals(this.f_gameGlobals), l_NODE_19481)
            l_NODE_19564 := GD0SpecialAnimationConditionGDNodes_25__anew(this, 19564)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19564__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19564")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19564__cGDGameGlobals(this.f_gameGlobals), l_NODE_19564)
            l_NODE_19657 := GD0SpecialAnimationConditionGDNodes_26__anew(this, 19657)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19657__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19657")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19657__cGDGameGlobals(this.f_gameGlobals), l_NODE_19657)
            jm_add_1__hO__cBasicArrayList(jgetf_runnableList__cGDNodes(this.f_gdNodes), jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19657__cGDGameGlobals(this.f_gameGlobals)))
            l_NODE_19681 := GD0SpecialAnimationConditionGDNodes_28__anew(this, 19681)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19681__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19681")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19681__cGDGameGlobals(this.f_gameGlobals), l_NODE_19681)
            l_NODE_19724 := GD0SpecialAnimationConditionGDNodes_29__anew(this, 19724)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19724__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19724")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19724__cGDGameGlobals(this.f_gameGlobals), l_NODE_19724)
            jm_add_1__hO__cBasicArrayList(jgetf_runnableList__cGDNodes(this.f_gdNodes), jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19724__cGDGameGlobals(this.f_gameGlobals)))
            l_NODE_19748 := GD0SpecialAnimationConditionGDNodes_31__anew(this, 19748)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19748__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19748")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19748__cGDGameGlobals(this.f_gameGlobals), l_NODE_19748)
            l_NODE_19791 := GD0SpecialAnimationConditionGDNodes_32__anew(this, 19791)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19791__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19791")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19791__cGDGameGlobals(this.f_gameGlobals), l_NODE_19791)
            jm_add_1__hO__cBasicArrayList(jgetf_runnableList__cGDNodes(this.f_gdNodes), jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19791__cGDGameGlobals(this.f_gameGlobals)))
            l_NODE_19815 := GD0SpecialAnimationConditionGDNodes_34__anew(this, 19815)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19815__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19815")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19815__cGDGameGlobals(this.f_gameGlobals), l_NODE_19815)
            l_NODE_19911 := GD0SpecialAnimationConditionGDNodes_35__anew(this, 19911)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19911__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19911")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19911__cGDGameGlobals(this.f_gameGlobals), l_NODE_19911)
            l_NODE_19930 := GD0SpecialAnimationConditionGDNodes_38__anew(this, 19930)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19930__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19930")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19930__cGDGameGlobals(this.f_gameGlobals), l_NODE_19930)
            l_NODE_19973 := GD0SpecialAnimationConditionGDNodes_39__anew(this, 19973)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19973__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19973")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19973__cGDGameGlobals(this.f_gameGlobals), l_NODE_19973)
            l_NODE_19992 := GD0SpecialAnimationConditionGDNodes_42__anew(this, 19992)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19992__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("19992")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19992__cGDGameGlobals(this.f_gameGlobals), l_NODE_19992)
            l_NODE_20035 := GD0SpecialAnimationConditionGDNodes_43__anew(this, 20035)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20035__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20035")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20035__cGDGameGlobals(this.f_gameGlobals), l_NODE_20035)
            l_NODE_20054 := GD0SpecialAnimationConditionGDNodes_46__anew(this, 20054)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20054__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20054")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20054__cGDGameGlobals(this.f_gameGlobals), l_NODE_20054)
            l_NODE_20149 := GD0SpecialAnimationConditionGDNodes_47__anew(this, 20149)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20149__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20149")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20149__cGDGameGlobals(this.f_gameGlobals), l_NODE_20149)
            l_NODE_20263 := GD0SpecialAnimationConditionGDNodes_48__anew(this, 20263)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20263__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20263")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20263__cGDGameGlobals(this.f_gameGlobals), l_NODE_20263)
            l_NODE_20359 := GD0SpecialAnimationConditionGDNodes_49__anew(this, 20359)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20359__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20359")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20359__cGDGameGlobals(this.f_gameGlobals), l_NODE_20359)
            l_NODE_20460 := GD0SpecialAnimationConditionGDNodes_50__anew(this, 20460)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20460__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20460")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20460__cGDGameGlobals(this.f_gameGlobals), l_NODE_20460)
            l_NODE_20548 := GD0SpecialAnimationConditionGDNodes_51__anew(this, 20548)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20548__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20548")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20548__cGDGameGlobals(this.f_gameGlobals), l_NODE_20548)
            l_NODE_20608 := GD0SpecialAnimationConditionGDNodes_52__anew(this, 20608)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20608__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20608")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20608__cGDGameGlobals(this.f_gameGlobals), l_NODE_20608)
            l_NODE_20727 := GD0SpecialAnimationConditionGDNodes_53__anew(this, 20727)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20727__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20727")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20727__cGDGameGlobals(this.f_gameGlobals), l_NODE_20727)
            l_NODE_20749 := GD0SpecialAnimationConditionGDNodes_54__anew(this, 20749)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20749__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20749")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20749__cGDGameGlobals(this.f_gameGlobals), l_NODE_20749)
            l_NODE_20833 := GD0SpecialAnimationConditionGDNodes_55__anew(this, 20833)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20833__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20833")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20833__cGDGameGlobals(this.f_gameGlobals), l_NODE_20833)
            l_NODE_20882 := GD0SpecialAnimationConditionGDNodes_56__anew(this, 20882)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20882__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("20882")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20882__cGDGameGlobals(this.f_gameGlobals), l_NODE_20882)
            l_NODE_21019 := GD0SpecialAnimationConditionGDNodes_57__anew(this, 21019)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21019__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21019")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21019__cGDGameGlobals(this.f_gameGlobals), l_NODE_21019)
            l_NODE_21177 := GD0SpecialAnimationConditionGDNodes_58__anew(this, 21177)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21177__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21177")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21177__cGDGameGlobals(this.f_gameGlobals), l_NODE_21177)
            l_NODE_21179 := GD0SpecialAnimationConditionGDNodes_59__anew(this, 21179)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21179__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21179")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21179__cGDGameGlobals(this.f_gameGlobals), l_NODE_21179)
            l_NODE_21198 := GD0SpecialAnimationConditionGDNodes_60__anew(this, 21198)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21198__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("21198")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21198__cGDGameGlobals(this.f_gameGlobals), l_NODE_21198)
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N112034;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationConditionGDNodes__initFields(this)
        jtbrk_N112034 := FALSE; jtcont_N112034 := FALSE; jres_N112034 := NIL
        PCALL(jres_N112034, jtry_N112034)
        IF jres_N112034 # NIL THEN
            jexc_N112034 := jr_excObj(jres_N112034)
            IF jisa_Exception(jexc_N112034) THEN
                l_e := jexc_N112034
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N112034)
            END
        END
END GD0SpecialAnimationConditionGDNodes__init_0__p;
PROCEDURE GD0SpecialAnimationConditionGDNodes__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes
BEGIN
    GD0SpecialAnimationConditionGDNodes__clinit()
    NEW(this)
    GD0SpecialAnimationConditionGDNodes__init_0__p(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes__new_0__p;

(*jclass GD0SpecialAnimationConditionGDNodes_1 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_1 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_1* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_1*: Object
    f_gameGlobalsFactory*: Object
    f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>*: Object
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>  END
VAR
  GD0SpecialAnimationConditionGDNodes_1__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_1__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_1__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_1__initFields*(this: GD0SpecialAnimationConditionGDNodes_1);
BEGIN
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> := jr_str("Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,")
END GD0SpecialAnimationConditionGDNodes_1__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_1__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_1
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_1 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_1__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_1__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_1) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_1__super_processStats_0__h(this)
                    IF jgetf_newCanvas__cGameGlobalsFactory(this.f_gameGlobalsFactory) THEN
                        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, this.f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                        RETURN TRUE
                    END
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_1__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_1) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_1__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_1__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_1) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N112708: JAny
    jexc_N112708: Object
    jtbrk_N112708: BOOLEAN
    jtcont_N112708: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N112708();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_1__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N112708;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_1__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N112708 := FALSE; jtcont_N112708 := FALSE; jres_N112708 := NIL
                    PCALL(jres_N112708, jtry_N112708)
                    IF jres_N112708 # NIL THEN
                        jexc_N112708 := jr_excObj(jres_N112708)
            IF jisa_Exception(jexc_N112708) THEN
                            l_e := jexc_N112708
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N112708)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_1__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_1) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_1__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_1__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_1) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_2 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_2 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_2* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_2*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_17961*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_2__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_2__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_2__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_2__initFields*(this: GD0SpecialAnimationConditionGDNodes_2);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_17961 := jr_str("Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: ")
END GD0SpecialAnimationConditionGDNodes_2__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_2__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_2
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_2 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_2__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_2__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_2) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_2__super_processStats_0__h(this)
                    IF (jgetf_invader1Count__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 9) THEN
                        GD0SpecialAnimationConditionGDNodes_2__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_2__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_2__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_2) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_2__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_2__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_2) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N113983: JAny
    jexc_N113983: Object
    jtbrk_N113983: BOOLEAN
    jtcont_N113983: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N113983();
  BEGIN
                        IF (jgetf_invader1Count__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 9) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N113983;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_2__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N113983 := FALSE; jtcont_N113983 := FALSE; jres_N113983 := NIL
                    PCALL(jres_N113983, jtry_N113983)
                    IF jres_N113983 # NIL THEN
                        jexc_N113983 := jr_excObj(jres_N113983)
            IF jisa_Exception(jexc_N113983) THEN
                            l_e := jexc_N113983
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_17961), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N113983)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_2__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_2) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_2__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_2__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_2) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_3 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_3 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_3* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_3*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_17981*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_3__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_3__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_3__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_3__initFields*(this: GD0SpecialAnimationConditionGDNodes_3);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_17981 := jr_str("Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: ")
END GD0SpecialAnimationConditionGDNodes_3__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_3__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_3
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_3 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_3__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_3__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_3) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_3__super_processStats_0__h(this)
                    IF (jgetf_invader1Count__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 9) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                        GD0SpecialAnimationConditionGDNodes_3__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_3__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_3__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_3) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_3__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_3__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_3) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N115294: JAny
    jexc_N115294: Object
    jtbrk_N115294: BOOLEAN
    jtcont_N115294: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N115294();
  BEGIN
                        IF (jgetf_invader1Count__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 9) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N115294;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_3__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N115294 := FALSE; jtcont_N115294 := FALSE; jres_N115294 := NIL
                    PCALL(jres_N115294, jtry_N115294)
                    IF jres_N115294 # NIL THEN
                        jexc_N115294 := jr_excObj(jres_N115294)
            IF jisa_Exception(jexc_N115294) THEN
                            l_e := jexc_N115294
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_17981), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N115294)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_3__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_3) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_3__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_3__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_3) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_4 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_4 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_4* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_4*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18246*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_4__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_4__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_4__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_4__initFields*(this: GD0SpecialAnimationConditionGDNodes_4);
BEGIN
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18246 := jr_str("Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,")
END GD0SpecialAnimationConditionGDNodes_4__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_4__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_4
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_4 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_4__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_4__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_4) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_4__super_processStats_0__h(this)
                    l_result := FALSE
                    IF (jgetf_controlsTimeoutTime__cGDGameGlobals(this.f_gameGlobals) = (-1L)) THEN
                        l_result := TRUE
                    ELSE
                    END
                    GD0SpecialAnimationConditionGDNodes_4__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_4) m_processIndex_1__pI_rZ*(l_index: INT32): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_4__super_processIndexStats_1__hI(this, l_index)
                    RETURN GD0SpecialAnimationConditionGDNodes_4__u_process_0__h(this)
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_4__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_4) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_4__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_4__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_4) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N116858: JAny
    jexc_N116858: Object
    jtbrk_N116858: BOOLEAN
    jtcont_N116858: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N116858();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_4__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N116858;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_4__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N116858 := FALSE; jtcont_N116858 := FALSE; jres_N116858 := NIL
                    PCALL(jres_N116858, jtry_N116858)
                    IF jres_N116858 # NIL THEN
                        jexc_N116858 := jr_excObj(jres_N116858)
            IF jisa_Exception(jexc_N116858) THEN
                            l_e := jexc_N116858
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18246), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N116858)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_4__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_4) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_4__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_4__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_4) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_5 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_5 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_5* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_5*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18306*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_5__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_5__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_5__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_5__initFields*(this: GD0SpecialAnimationConditionGDNodes_5);
BEGIN
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18306 := jr_str("Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,")
END GD0SpecialAnimationConditionGDNodes_5__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_5__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_5
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_5 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_5__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_5__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_5) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_5__super_processStats_0__h(this)
                    l_result := FALSE
                    IF (jgetf_controlsTimeoutTime__cGDGameGlobals(this.f_gameGlobals) &lt; (jgetf_startTime__cGameTickTimeDelayHelper(this.f_gameTickTimeDelayHelper) - 3000)) THEN
                        l_result := TRUE
                    ELSE
                    END
                    GD0SpecialAnimationConditionGDNodes_5__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_5) m_processIndex_1__pI_rZ*(l_index: INT32): BOOLEAN;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>BEGIN
                    GD0SpecialAnimationConditionGDNodes_5__super_processIndexStats_1__hI(this, l_index)
                    RETURN GD0SpecialAnimationConditionGDNodes_5__u_process_0__h(this)
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_5__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_5) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_5__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_5__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_5) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N118404: JAny
    jexc_N118404: Object
    jtbrk_N118404: BOOLEAN
    jtcont_N118404: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N118404();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_5__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N118404;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_5__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N118404 := FALSE; jtcont_N118404 := FALSE; jres_N118404 := NIL
                    PCALL(jres_N118404, jtry_N118404)
                    IF jres_N118404 # NIL THEN
                        jexc_N118404 := jr_excObj(jres_N118404)
            IF jisa_Exception(jexc_N118404) THEN
                            l_e := jexc_N118404
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18306), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N118404)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_5__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_5) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_5__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_5__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_5) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_6 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_6 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_6* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_6*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_resources*: Object
    f_EVENT_AS_STRING_18375*: Object
    f_CONDITION_AS_STRING_18380*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_6__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_6__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_6__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_6__initFields*(this: GD0SpecialAnimationConditionGDNodes_6);
BEGIN
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_resources := GD0SpecialAnimationGDResources__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_18375 := jr_str("Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable=")
    this.f_CONDITION_AS_STRING_18380 := jr_str("Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,")
END GD0SpecialAnimationConditionGDNodes_6__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_6__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_6
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_6 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_6__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_6__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_6) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_6__super_processStats_0__h(this)
                    jgetf_delay__cTimeDelayHelper(jgetf_InvaderTimerTimeDelayHelper__cGD0SpecialAnimationGlobals(this.f_globals)) := jr_l2i((jr_ldiv((1000 * jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_delayNominator__cGD0SpecialAnimationGlobals(this.f_globals))), jm_GlobalVariable_1__hI__cGDUtil(this.f_gdUtil, jgetf_defaultDenominator__cGDGameGlobals(this.f_gameGlobals)))))
                    IF jm_isTime_1__hJ__cTimeDelayHelper(jgetf_InvaderTimerTimeDelayHelper__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_startTime__cGameTickTimeDelayHelper(this.f_gameTickTimeDelayHelper)) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_6__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_6) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_6__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_6__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_6) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N119963: JAny
    jexc_N119963: Object
    jtbrk_N119963: BOOLEAN
    jtcont_N119963: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N119963();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_6__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N119963;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_6__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N119963 := FALSE; jtcont_N119963 := FALSE; jres_N119963 := NIL
                    PCALL(jres_N119963, jtry_N119963)
                    IF jres_N119963 # NIL THEN
                        jexc_N119963 := jr_excObj(jres_N119963)
            IF jisa_Exception(jexc_N119963) THEN
                            l_e := jexc_N119963
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18380), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N119963)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_6__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_6) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_6__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_6__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_6) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_7 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_7 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_7* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_7*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18461*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_7__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_7__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_7__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_7__initFields*(this: GD0SpecialAnimationConditionGDNodes_7);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18461 := jr_str("Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters=")
END GD0SpecialAnimationConditionGDNodes_7__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_7__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_7
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_7 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_7__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_7__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_7) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_7__super_processStats_0__h(this)
                    l_result := TRUE
                    IF (~jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18463__cGDGameGlobals(this.f_gameGlobals)))) THEN
                        l_result := FALSE
                    END
                    IF (~jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18481__cGDGameGlobals(this.f_gameGlobals)))) THEN
                        l_result := FALSE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_7__u_processSub_0__h(this)
                    END
                    RETURN l_result
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_7__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_7) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_7__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    l_result := TRUE
                    IF (~jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18463__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)) THEN
                        l_result := FALSE
                    END
                    IF (~jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18481__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)) THEN
                        l_result := FALSE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_7__u_processMotionSub_2__hOO(this, l_motionGestureEvent, l_lastMotionGestureInput)
                    END
                    RETURN l_result
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_7) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_7__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    l_result := TRUE
                    IF (~jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18463__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)) THEN
                        l_result := FALSE
                    END
                    IF (~jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18481__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)) THEN
                        l_result := FALSE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_7__u_processArraySub_1__hAO(this, l_gameLayerArray)
                    END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_7) m_processSub_0__p_rV*();
BEGIN
                    jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18506__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18528__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18506__cGDGameGlobals(this.f_gameGlobals)))
END m_processSub_0__p_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_7__m_processMotionSub_2__pOO_rV MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_7) m_processMotionSub_2__pOO_rV*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object);
BEGIN
                    jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18506__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18528__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18506__cGDGameGlobals(this.f_gameGlobals)))
END m_processMotionSub_2__pOO_rV;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_7) m_processArraySub_1__pAO_rV*(l_gameLayerArray: JObjArray);
BEGIN
                    jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18506__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                    jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18528__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                    jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18506__cGDGameGlobals(this.f_gameGlobals)))
END m_processArraySub_1__pAO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_7__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_7) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_7__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_7__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_7) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_8 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_8 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_8* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_8*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18463*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_8__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_8__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_8__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_8__initFields*(this: GD0SpecialAnimationConditionGDNodes_8);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18463 := jr_str("Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
END GD0SpecialAnimationConditionGDNodes_8__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_8__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_8
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_8 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_8__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_8__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_8) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_8__super_processStats_0__h(this)
                    IF (jgetf_bombCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_BOMB_MAX__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                        GD0SpecialAnimationConditionGDNodes_8__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_8__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_8__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_8) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_8__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_8__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_8) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_Invader1GDGameLayer: Object
    l_Invader1: Object
    l_e: Object
    jres_N123931: JAny
    jexc_N123931: Object
    jtbrk_N123931: BOOLEAN
    jtcont_N123931: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N123931();
  BEGIN
                        l_Invader1GDGameLayer := l_gameLayerArray.a[4]
                        l_Invader1 := jcast_Invader1(jgetf_gdObject__cGDGameLayer(l_Invader1GDGameLayer))
                        IF (jgetf_bombCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_BOMB_MAX__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N123931;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_8__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N123931 := FALSE; jtcont_N123931 := FALSE; jres_N123931 := NIL
                    PCALL(jres_N123931, jtry_N123931)
                    IF jres_N123931 # NIL THEN
                        jexc_N123931 := jr_excObj(jres_N123931)
            IF jisa_Exception(jexc_N123931) THEN
                            l_e := jexc_N123931
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18463), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N123931)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_8__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_8) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_8__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_8__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_8) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_9 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_9 GD0SpecialAnimationConditionGDNodes inner*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>TYPE
  GD0SpecialAnimationConditionGDNodes_9* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_9*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18481*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_9__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_9__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_9__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_9__initFields*(this: GD0SpecialAnimationConditionGDNodes_9);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18481 := jr_str("Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
END GD0SpecialAnimationConditionGDNodes_9__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_9__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_9
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_9 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_9__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_9__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_9) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_9__super_processStats_0__h(this)
                    IF (jgetf_randomValue__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_bombFrequency__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                        GD0SpecialAnimationConditionGDNodes_9__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_9__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_9__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_9) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_9__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_9__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_9) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_Invader1GDGameLayer: Object
    l_Invader1: Object
    l_e: Object
    jres_N125448: JAny
    jexc_N125448: Object
    jtbrk_N125448: BOOLEAN
    jtcont_N125448: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N125448();
  BEGIN
                        l_Invader1GDGameLayer := l_gameLayerArray.a[4]
                        l_Invader1 := jcast_Invader1(jgetf_gdObject__cGDGameLayer(l_Invader1GDGameLayer))
                        IF (jgetf_randomValue__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_bombFrequency__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N125448;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_9__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N125448 := FALSE; jtcont_N125448 := FALSE; jres_N125448 := NIL
                    PCALL(jres_N125448, jtry_N125448)
                    IF jres_N125448 # NIL THEN
                        jexc_N125448 := jr_excObj(jres_N125448)
            IF jisa_Exception(jexc_N125448) THEN
                            l_e := jexc_N125448
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18481), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N125448)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_9__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_9) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_9__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_9__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_9) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_10 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_10 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_10* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_10*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18615*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_10__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_10__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_10__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_10__initFields*(this: GD0SpecialAnimationConditionGDNodes_10);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18615 := jr_str("Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters=")
END GD0SpecialAnimationConditionGDNodes_10__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_10__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_10
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_10 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_10__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_10__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_10) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_10__super_processStats_0__h(this)
                    l_result := TRUE
                    IF (~jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18617__cGDGameGlobals(this.f_gameGlobals)))) THEN
                        l_result := FALSE
                    END
                    IF (~jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18635__cGDGameGlobals(this.f_gameGlobals)))) THEN
                        l_result := FALSE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_10__u_processSub_0__h(this)
                    END
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_10__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_10) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_10__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    l_result := TRUE
                    IF (~jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18617__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)) THEN
                        l_result := FALSE
                    END
                    IF (~jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18635__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)) THEN
                        l_result := FALSE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_10__u_processMotionSub_2__hOO(this, l_motionGestureEvent, l_lastMotionGestureInput)
                    END
                    RETURN l_result
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_10) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_10__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    l_result := TRUE
                    IF (~jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18617__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)) THEN
                        l_result := FALSE
                    END
                    IF (~jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18635__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)) THEN
                        l_result := FALSE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_10__u_processArraySub_1__hAO(this, l_gameLayerArray)
                    END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_10) m_processSub_0__p_rV*();
BEGIN
                    jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18660__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18682__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18660__cGDGameGlobals(this.f_gameGlobals)))
END m_processSub_0__p_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_10__m_processMotionSub_2__pOO_rV MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_10) m_processMotionSub_2__pOO_rV*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object);
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>BEGIN
                    jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18660__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18682__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18660__cGDGameGlobals(this.f_gameGlobals)))
END m_processMotionSub_2__pOO_rV;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_10) m_processArraySub_1__pAO_rV*(l_gameLayerArray: JObjArray);
BEGIN
                    jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18660__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                    jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18682__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                    jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18660__cGDGameGlobals(this.f_gameGlobals)))
END m_processArraySub_1__pAO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_10__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_10) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_10__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_10__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_10) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_11 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_11 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_11* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_11*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18617*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_11__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_11__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_11__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_11__initFields*(this: GD0SpecialAnimationConditionGDNodes_11);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18617 := jr_str("Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
END GD0SpecialAnimationConditionGDNodes_11__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_11__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_11
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_11 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_11__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_11__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_11) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_11__super_processStats_0__h(this)
                    IF (jgetf_bombCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_BOMB_MAX__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                        GD0SpecialAnimationConditionGDNodes_11__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_11__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_11__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_11) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_11__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_11__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_11) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_Invader2GDGameLayer: Object
    l_Invader2: Object
    l_e: Object
    jres_N129621: JAny
    jexc_N129621: Object
    jtbrk_N129621: BOOLEAN
    jtcont_N129621: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N129621();
  BEGIN
                        l_Invader2GDGameLayer := l_gameLayerArray.a[5]
                        l_Invader2 := jcast_Invader2(jgetf_gdObject__cGDGameLayer(l_Invader2GDGameLayer))
                        IF (jgetf_bombCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_BOMB_MAX__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N129621;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_11__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N129621 := FALSE; jtcont_N129621 := FALSE; jres_N129621 := NIL
                    PCALL(jres_N129621, jtry_N129621)
                    IF jres_N129621 # NIL THEN
                        jexc_N129621 := jr_excObj(jres_N129621)
            IF jisa_Exception(jexc_N129621) THEN
                            l_e := jexc_N129621
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18617), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N129621)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_11__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_11) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_11__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_11__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_11) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_12 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_12 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_12* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_12*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18635*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_12__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_12__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_12__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_12__initFields*(this: GD0SpecialAnimationConditionGDNodes_12);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18635 := jr_str("Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
END GD0SpecialAnimationConditionGDNodes_12__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_12__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_12
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_12 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_12__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_12__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_12) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_12__super_processStats_0__h(this)
                    IF (jgetf_randomValue__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_bombFrequency__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                        GD0SpecialAnimationConditionGDNodes_12__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_12__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_12__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_12) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_12__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_12__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_12) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_Invader2GDGameLayer: Object
    l_Invader2: Object
    l_e: Object
    jres_N131138: JAny
    jexc_N131138: Object
    jtbrk_N131138: BOOLEAN
    jtcont_N131138: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N131138();
  BEGIN
                        l_Invader2GDGameLayer := l_gameLayerArray.a[5]
                        l_Invader2 := jcast_Invader2(jgetf_gdObject__cGDGameLayer(l_Invader2GDGameLayer))
                        IF (jgetf_randomValue__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_bombFrequency__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N131138;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_12__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N131138 := FALSE; jtcont_N131138 := FALSE; jres_N131138 := NIL
                    PCALL(jres_N131138, jtry_N131138)
                    IF jres_N131138 # NIL THEN
                        jexc_N131138 := jr_excObj(jres_N131138)
            IF jisa_Exception(jexc_N131138) THEN
                            l_e := jexc_N131138
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18635), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N131138)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_12__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_12) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_12__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_12__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_12) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_13 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_13 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_13* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_13*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18775*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_13__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_13__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_13__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_13__initFields*(this: GD0SpecialAnimationConditionGDNodes_13);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18775 := jr_str("Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters=")
END GD0SpecialAnimationConditionGDNodes_13__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_13__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_13
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_13 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_13__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_13__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_13) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_13__super_processStats_0__h(this)
                    l_result := TRUE
                    IF (~jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18777__cGDGameGlobals(this.f_gameGlobals)))) THEN
                        l_result := FALSE
                    END
                    IF (~jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18795__cGDGameGlobals(this.f_gameGlobals)))) THEN
                        l_result := FALSE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_13__u_processSub_0__h(this)
                    END
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_13__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_13) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_13__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    l_result := TRUE
                    IF (~jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18777__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)) THEN
                        l_result := FALSE
                    END
                    IF (~jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18795__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)) THEN
                        l_result := FALSE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_13__u_processMotionSub_2__hOO(this, l_motionGestureEvent, l_lastMotionGestureInput)
                    END
                    RETURN l_result
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_13) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_13__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    l_result := TRUE
                    IF (~jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18777__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)) THEN
                        l_result := FALSE
                    END
                    IF (~jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18795__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)) THEN
                        l_result := FALSE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_13__u_processArraySub_1__hAO(this, l_gameLayerArray)
                    END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_13) m_processSub_0__p_rV*();
BEGIN
                    jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18842__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18860__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
END m_processSub_0__p_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_13__m_processMotionSub_2__pOO_rV MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_13) m_processMotionSub_2__pOO_rV*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object);
BEGIN
                    jm_processCreate_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18842__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18860__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
END m_processMotionSub_2__pOO_rV;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_13) m_processArraySub_1__pAO_rV*(l_gameLayerArray: JObjArray);
BEGIN
                    jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)), jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals))
                    jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18842__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                    jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18860__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
                    jm_processEnd_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
END m_processArraySub_1__pAO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_13__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_13) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_13__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_13__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_13) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_14 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_14 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_14* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_14*: Object
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18777*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_14__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_14__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_14__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_14__initFields*(this: GD0SpecialAnimationConditionGDNodes_14);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18777 := jr_str("Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: ")
END GD0SpecialAnimationConditionGDNodes_14__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_14__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_14
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_14 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_14__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_14__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_14) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_14__super_processStats_0__h(this)
                    IF (jgetf_bombCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_BOMB_MAX__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                        GD0SpecialAnimationConditionGDNodes_14__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_14__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_14__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_14) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_14__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_14__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_14) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_Invader3GDGameLayer: Object
    l_Invader3: Object
    l_e: Object
    jres_N135515: JAny
    jexc_N135515: Object
    jtbrk_N135515: BOOLEAN
    jtcont_N135515: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N135515();
  BEGIN
                        l_Invader3GDGameLayer := l_gameLayerArray.a[6]
                        l_Invader3 := jcast_Invader3(jgetf_gdObject__cGDGameLayer(l_Invader3GDGameLayer))
                        IF (jgetf_bombCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_BOMB_MAX__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N135515;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_14__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N135515 := FALSE; jtcont_N135515 := FALSE; jres_N135515 := NIL
                    PCALL(jres_N135515, jtry_N135515)
                    IF jres_N135515 # NIL THEN
                        jexc_N135515 := jr_excObj(jres_N135515)
            IF jisa_Exception(jexc_N135515) THEN
                            l_e := jexc_N135515
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18777), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N135515)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_14__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_14) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_14__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_14__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_14) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_15 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_15 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_15* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_15*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18795*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_15__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_15__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_15__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_15__initFields*(this: GD0SpecialAnimationConditionGDNodes_15);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18795 := jr_str("Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: ")
END GD0SpecialAnimationConditionGDNodes_15__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_15__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_15
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_15 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_15__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_15__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_15) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_15__super_processStats_0__h(this)
                    IF (jgetf_randomValue__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_bombFrequency__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                        GD0SpecialAnimationConditionGDNodes_15__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_15__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_15__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_15) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_15__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_15__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_15) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_Invader3GDGameLayer: Object
    l_Invader3: Object
    l_e: Object
    jres_N137032: JAny
    jexc_N137032: Object
    jtbrk_N137032: BOOLEAN
    jtcont_N137032: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N137032();
  BEGIN
                        l_Invader3GDGameLayer := l_gameLayerArray.a[6]
                        l_Invader3 := jcast_Invader3(jgetf_gdObject__cGDGameLayer(l_Invader3GDGameLayer))
                        IF (jgetf_randomValue__cGD0SpecialAnimationGlobals(this.f_globals) &lt; jm_Variable_1__hI__cGDUtil(this.f_gdUtil, jgetf_bombFrequency__cGD0SpecialAnimationGlobals(this.f_globals))) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N137032;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_15__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N137032 := FALSE; jtcont_N137032 := FALSE; jres_N137032 := NIL
                    PCALL(jres_N137032, jtry_N137032)
                    IF jres_N137032 # NIL THEN
                        jexc_N137032 := jr_excObj(jres_N137032)
            IF jisa_Exception(jexc_N137032) THEN
                            l_e := jexc_N137032
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18795), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N137032)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_15__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_15) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_15__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_15__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_15) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_16 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_16 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_16* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_16*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_18975*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_16__sinit: BOOLEAN
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>PROCEDURE GD0SpecialAnimationConditionGDNodes_16__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_16__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_16__initFields*(this: GD0SpecialAnimationConditionGDNodes_16);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_18975 := jr_str("Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,")
END GD0SpecialAnimationConditionGDNodes_16__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_16__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_16
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_16 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_16__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_16__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_16) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_16__super_processStats_0__h(this)
                    GD0SpecialAnimationConditionGDNodes_16__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_16__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_16) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_16__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_16__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_16) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_EnemyGDGameLayer: Object
    l_Enemy: Object
    l_e: Object
    jres_N138496: JAny
    jexc_N138496: Object
    jtbrk_N138496: BOOLEAN
    jtcont_N138496: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N138496();
  BEGIN
                        l_EnemyGDGameLayer := l_gameLayerArray.a[0]
                        l_Enemy := jcast_GD0GDObjectsFactory_Enemy(jgetf_gdObject__cGDGameLayer(l_EnemyGDGameLayer))
                        IF (jm_getXP_0__h__cGDGameLayer(l_EnemyGDGameLayer) &lt; 60) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N138496;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_16__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N138496 := FALSE; jtcont_N138496 := FALSE; jres_N138496 := NIL
                    PCALL(jres_N138496, jtry_N138496)
                    IF jres_N138496 # NIL THEN
                        jexc_N138496 := jr_excObj(jres_N138496)
            IF jisa_Exception(jexc_N138496) THEN
                            l_e := jexc_N138496
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_18975), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N138496)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_16__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_16) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_16__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_16__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_16) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_17 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_17 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_17* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_17*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19034*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_17__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_17__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_17__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_17__initFields*(this: GD0SpecialAnimationConditionGDNodes_17);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19034 := jr_str("Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: ")
END GD0SpecialAnimationConditionGDNodes_17__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_17__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_17
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_17 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_17__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_17__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_17) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_17__super_processStats_0__h(this)
                    IF (jr_d(jr_d(jgetf_delayNominator__cGD0SpecialAnimationGlobals(this.f_globals))) &gt; 0.1D0) THEN
                        GD0SpecialAnimationConditionGDNodes_17__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_17__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_17__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_17) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_17__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_17__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_17) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_EnemyGDGameLayer: Object
    l_Enemy: Object
    l_e: Object
    jres_N139920: JAny
    jexc_N139920: Object
    jtbrk_N139920: BOOLEAN
    jtcont_N139920: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N139920();
  BEGIN
                        l_EnemyGDGameLayer := l_gameLayerArray.a[0]
                        l_Enemy := jcast_GD0GDObjectsFactory_Enemy(jgetf_gdObject__cGDGameLayer(l_EnemyGDGameLayer))
                        IF (jr_d(jr_d(jgetf_delayNominator__cGD0SpecialAnimationGlobals(this.f_globals))) &gt; 0.1D0) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N139920;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_17__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N139920 := FALSE; jtcont_N139920 := FALSE; jres_N139920 := NIL
                    PCALL(jres_N139920, jtry_N139920)
                    IF jres_N139920 # NIL THEN
                        jexc_N139920 := jr_excObj(jres_N139920)
            IF jisa_Exception(jexc_N139920) THEN
                            l_e := jexc_N139920
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19034), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N139920)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_17__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_17) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_17__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_17__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_17) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_18 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_18 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_18* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_18*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19077*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_18__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_18__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_18__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_18__initFields*(this: GD0SpecialAnimationConditionGDNodes_18);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19077 := jr_str("Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),")
END GD0SpecialAnimationConditionGDNodes_18__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_18__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_18
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_18 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_18__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_18__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_18) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_18__super_processStats_0__h(this)
                    GD0SpecialAnimationConditionGDNodes_18__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_18__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_18) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_18__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_18__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_18) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_EnemyGDGameLayer: Object
    l_Enemy: Object
    l_e: Object
    jres_N141331: JAny
    jexc_N141331: Object
    jtbrk_N141331: BOOLEAN
    jtcont_N141331: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N141331();
  BEGIN
                        l_EnemyGDGameLayer := l_gameLayerArray.a[0]
                        l_Enemy := jcast_GD0GDObjectsFactory_Enemy(jgetf_gdObject__cGDGameLayer(l_EnemyGDGameLayer))
                        IF (jm_getXP_0__h__cGDGameLayer(l_EnemyGDGameLayer) &gt; jm_SceneWindowWidth_0__h__cGDUtil(this.f_gdUtil)) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N141331;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_18__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N141331 := FALSE; jtcont_N141331 := FALSE; jres_N141331 := NIL
                    PCALL(jres_N141331, jtry_N141331)
                    IF jres_N141331 # NIL THEN
                        jexc_N141331 := jr_excObj(jres_N141331)
            IF jisa_Exception(jexc_N141331) THEN
                            l_e := jexc_N141331
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19077), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N141331)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_18__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_18) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_18__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_18__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_18) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_19 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_19 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_19* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_19*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19171*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_19__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_19__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_19__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_19__initFields*(this: GD0SpecialAnimationConditionGDNodes_19);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19171 := jr_str("Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,")
END GD0SpecialAnimationConditionGDNodes_19__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_19__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_19
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_19 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_19__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_19__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_19) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_EnemySize2: INT32
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_index2: INT32
    l_initialSize2: INT32
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
    l_EnemyIndex2: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_19__super_processStats_0__h(this)
                    l_result := FALSE
                    l_EnemySize2 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
                    l_EnemyIndex2 := 0
                    WHILE (l_EnemyIndex2 &lt; l_EnemySize2) DO
                        l_gdGameLayerList2 := (jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_EnemyIndex2)))
                        l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        l_index2 := 0
                        WHILE (l_index2 &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) DO
                            l_initialSize2 := jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)
                            l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index2))
                            l_index := 0
                            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                                l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                                IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                    IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_19171, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                        RETURN l_result
                                    END
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 44, l_gameLayer)
                                    l_result := TRUE
                                END
                                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                    l_index := l_index - 1
                                END
                                l_index := l_index + 1
                            END
                            IF (l_initialSize2 &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) THEN
                                l_index2 := l_index2 - 1
                            END
                            l_index2 := l_index2 + 1
                        END
                        l_EnemyIndex2 := l_EnemyIndex2 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_19__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_19) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_EnemySize2: INT32
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
    l_EnemyIndex2: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_19__super_processStats_0__h(this)
                    l_result := FALSE
                    l_EnemySize2 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
                    l_EnemyIndex2 := 0
                    WHILE (l_EnemyIndex2 &lt; l_EnemySize2) DO
                        l_gdGameLayerList2 := (jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_EnemyIndex2)))
                        l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index3))
                        l_index := 0
                        WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                            l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_19171, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    RETURN l_result
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                                END
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 44, l_gameLayer)
                                l_result := TRUE
                            END
                            IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                l_index := l_index - 1
                            END
                            l_index := l_index + 1
                        END
                        l_EnemyIndex2 := l_EnemyIndex2 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_19__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_19__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_19) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_19__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_19__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_19) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_BaseGDGameLayerList: Object
    l_BaseGDGameLayer25: Object
    l_Base25: Object
    l_sizeG: INT32
    l_EnemyGDGameLayerList: Object
    l_EnemyGDGameLayer: Object
    l_Enemy: Object
    l_indexG: INT32
    l_e: Object
    jres_N145057: JAny
    jexc_N145057: Object
    jtbrk_N145057: BOOLEAN
    jtcont_N145057: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N145057();
  BEGIN
                        l_BaseGDGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BaseGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BaseGDGameLayer25 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BaseGDGameLayerList, 0))
                        l_Base25 := jcast_Base(jgetf_gdObject__cGDGameLayer(l_BaseGDGameLayer25))
                        l_sizeG := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
                        l_indexG := 0
                        WHILE (l_indexG &lt; l_sizeG) DO
                            l_EnemyGDGameLayerList := jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_indexG))
                            IF (jm_size_0__h__cBasicArrayList(l_EnemyGDGameLayerList) = 0) THEN
                                jretv := FALSE; jret := TRUE; RETURN
                            END
                            l_EnemyGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_EnemyGDGameLayerList, 0))
                            l_Enemy := jcast_GD0GDObjectsFactory_Enemy(jgetf_gdObject__cGDGameLayer(l_EnemyGDGameLayer))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_BaseGDGameLayer25), l_BaseGDGameLayer25, l_EnemyGDGameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_BaseGDGameLayer25) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_19171, jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    jretv := l_result; jret := TRUE; RETURN
                                END
                                l_gameLayerArray.a[0] := l_EnemyGDGameLayer
                                l_gameLayerArray.a[44] := l_BaseGDGameLayer25
                                l_result := TRUE
                            END
                            l_indexG := l_indexG + 1
                        END
  END jtry_N145057;
BEGIN
                    l_result := FALSE
                    jtbrk_N145057 := FALSE; jtcont_N145057 := FALSE; jres_N145057 := NIL
                    PCALL(jres_N145057, jtry_N145057)
                    IF jres_N145057 # NIL THEN
                        jexc_N145057 := jr_excObj(jres_N145057)
            IF jisa_Exception(jexc_N145057) THEN
                            l_e := jexc_N145057
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19171), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N145057)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_19__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_19) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_19__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_19__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_19) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_20 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_20 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_20* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_20*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19241*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_20__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_20__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_20__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_20__initFields*(this: GD0SpecialAnimationConditionGDNodes_20);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19241 := jr_str("Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: ")
END GD0SpecialAnimationConditionGDNodes_20__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_20__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_20
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_20 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_20__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_20__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_20) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_20__super_processStats_0__h(this)
                    IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 3) THEN
                        GD0SpecialAnimationConditionGDNodes_20__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_20__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_20__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_20) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_20__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_20__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_20) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N147219: JAny
    jexc_N147219: Object
    jtbrk_N147219: BOOLEAN
    jtcont_N147219: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N147219();
  BEGIN
                        IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 3) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N147219;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_20__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N147219 := FALSE; jtcont_N147219 := FALSE; jres_N147219 := NIL
                    PCALL(jres_N147219, jtry_N147219)
                    IF jres_N147219 # NIL THEN
                        jexc_N147219 := jr_excObj(jres_N147219)
            IF jisa_Exception(jexc_N147219) THEN
                            l_e := jexc_N147219
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19241), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N147219)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_20__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_20) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_20__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_20__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_20) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_21 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_21 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_21* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_21*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19301*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_21__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_21__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_21__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_21__initFields*(this: GD0SpecialAnimationConditionGDNodes_21);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19301 := jr_str("Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: ")
END GD0SpecialAnimationConditionGDNodes_21__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_21__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_21
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_21 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_21__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_21__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_21) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_21__super_processStats_0__h(this)
                    IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 7) THEN
                        GD0SpecialAnimationConditionGDNodes_21__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_21__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_21__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_21) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_21__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_21__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_21) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N148530: JAny
    jexc_N148530: Object
    jtbrk_N148530: BOOLEAN
    jtcont_N148530: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N148530();
  BEGIN
                        IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 7) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N148530;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_21__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N148530 := FALSE; jtcont_N148530 := FALSE; jres_N148530 := NIL
                    PCALL(jres_N148530, jtry_N148530)
                    IF jres_N148530 # NIL THEN
                        jexc_N148530 := jr_excObj(jres_N148530)
            IF jisa_Exception(jexc_N148530) THEN
                            l_e := jexc_N148530
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19301), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N148530)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_21__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_21) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_21__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_21__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_21) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_22 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_22 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_22* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_22*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19361*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_22__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_22__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_22__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_22__initFields*(this: GD0SpecialAnimationConditionGDNodes_22);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19361 := jr_str("Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: ")
END GD0SpecialAnimationConditionGDNodes_22__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_22__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_22
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_22 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_22__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_22__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_22) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_22__super_processStats_0__h(this)
                    IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 12) THEN
                        GD0SpecialAnimationConditionGDNodes_22__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_22__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_22__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_22) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_22__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_22__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_22) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N149841: JAny
    jexc_N149841: Object
    jtbrk_N149841: BOOLEAN
    jtcont_N149841: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N149841();
  BEGIN
                        IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 12) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N149841;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_22__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N149841 := FALSE; jtcont_N149841 := FALSE; jres_N149841 := NIL
                    PCALL(jres_N149841, jtry_N149841)
                    IF jres_N149841 # NIL THEN
                        jexc_N149841 := jr_excObj(jres_N149841)
            IF jisa_Exception(jexc_N149841) THEN
                            l_e := jexc_N149841
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19361), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N149841)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_22__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_22) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_22__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_22__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_22) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_23 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_23 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_23* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_23*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19421*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_23__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_23__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_23__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_23__initFields*(this: GD0SpecialAnimationConditionGDNodes_23);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19421 := jr_str("Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: ")
END GD0SpecialAnimationConditionGDNodes_23__initFields;
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>PROCEDURE GD0SpecialAnimationConditionGDNodes_23__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_23
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_23 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_23__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_23__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_23) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_23__super_processStats_0__h(this)
                    IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 18) THEN
                        GD0SpecialAnimationConditionGDNodes_23__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_23__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_23__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_23) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_23__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_23__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_23) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N151152: JAny
    jexc_N151152: Object
    jtbrk_N151152: BOOLEAN
    jtcont_N151152: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N151152();
  BEGIN
                        IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 18) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N151152;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_23__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N151152 := FALSE; jtcont_N151152 := FALSE; jres_N151152 := NIL
                    PCALL(jres_N151152, jtry_N151152)
                    IF jres_N151152 # NIL THEN
                        jexc_N151152 := jr_excObj(jres_N151152)
            IF jisa_Exception(jexc_N151152) THEN
                            l_e := jexc_N151152
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19421), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N151152)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_23__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_23) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_23__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_23__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_23) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_24 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_24 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_24* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_24*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19481*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_24__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_24__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_24__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_24__initFields*(this: GD0SpecialAnimationConditionGDNodes_24);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19481 := jr_str("Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: ")
END GD0SpecialAnimationConditionGDNodes_24__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_24__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_24
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_24 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_24__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_24__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_24) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_24__super_processStats_0__h(this)
                    IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 23) THEN
                        GD0SpecialAnimationConditionGDNodes_24__super_processStatsE_0__h(this)
                        RETURN TRUE
                    END
                    GD0SpecialAnimationConditionGDNodes_24__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_24__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_24) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_24__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_24__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_24) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N152463: JAny
    jexc_N152463: Object
    jtbrk_N152463: BOOLEAN
    jtcont_N152463: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N152463();
  BEGIN
                        IF (jgetf_enemyCount__cGD0SpecialAnimationGlobals(this.f_globals) &lt; 23) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N152463;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_24__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N152463 := FALSE; jtcont_N152463 := FALSE; jres_N152463 := NIL
                    PCALL(jres_N152463, jtry_N152463)
                    IF jres_N152463 # NIL THEN
                        jexc_N152463 := jr_excObj(jres_N152463)
            IF jisa_Exception(jexc_N152463) THEN
                            l_e := jexc_N152463
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19481), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N152463)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_24__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_24) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_24__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_24__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_24) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_25 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_25 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_25* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_25*: Object
    f_touchMotionGestureFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19564*: Object
    f_released*: BOOLEAN
  END
VAR
  GD0SpecialAnimationConditionGDNodes_25__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_25__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_25__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_25__initFields*(this: GD0SpecialAnimationConditionGDNodes_25);
BEGIN
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19564 := jr_str("Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,")
    this.f_released := TRUE
END GD0SpecialAnimationConditionGDNodes_25__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_25__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_25
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_25 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_25__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_25__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_25) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_25__super_processStats_0__h(this)
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19578__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19592__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19606__cGDGameGlobals(this.f_gameGlobals)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19620__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19634__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19652__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19719__cGDGameGlobals(this.f_gameGlobals)))
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19786__cGDGameGlobals(this.f_gameGlobals)))
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_25__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_25) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_25__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    IF (jm_getMotionGesture_0__h__cMotionGestureEvent(l_motionGestureEvent) = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                        this.f_released := TRUE
                        RETURN FALSE
                    END
                    IF (jm_getMotionGesture_0__h__cMotionGestureEvent(l_motionGestureEvent) = jgetf_PRESSED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                        this.f_released := FALSE
                    END
                    IF this.f_released THEN
                        RETURN FALSE
                    END
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19578__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19592__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19606__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19620__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19634__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19652__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19719__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19786__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_25) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_25__u_processReleasedStats_0__h(this)
                    jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19578__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19592__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19606__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19620__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19634__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19652__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19719__cGDGameGlobals(this.f_gameGlobals)))
                    jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19786__cGDGameGlobals(this.f_gameGlobals)))
                    RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_25) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N155525: JAny
    jexc_N155525: Object
    jtbrk_N155525: BOOLEAN
    jtcont_N155525: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N155525();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_25__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N155525;
BEGIN
                    jtbrk_N155525 := FALSE; jtcont_N155525 := FALSE; jres_N155525 := NIL
                    PCALL(jres_N155525, jtry_N155525)
                    IF jres_N155525 # NIL THEN
                        jexc_N155525 := jr_excObj(jres_N155525)
            IF jisa_Exception(jexc_N155525) THEN
                            l_e := jexc_N155525
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19564), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N155525)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_25__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_25) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_25__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_25__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_25) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_26 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_26 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_26* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_26*: Object
    f_touchMotionGestureFactory*: Object
    f_rectangleCollisionUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19657*: Object
    f_runnable*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_26__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_26__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_26__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_26__initFields*(this: GD0SpecialAnimationConditionGDNodes_26);
BEGIN
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19657 := jr_str("Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,")
    this.f_runnable := GD0SpecialAnimationConditionGDNodes_27__anew(this)
END GD0SpecialAnimationConditionGDNodes_26__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_26__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_26
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_26 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_26__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_26__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_26) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_26__super_processStats_0__h(this)
                    this.f_currentRunnable := this.f_runnable
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_26__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_26) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_gameLayer: Object
    l_point: Object
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_26__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    l_size := jm_size_0__h__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                    
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
                        l_point := jm_getCurrentPoint_0__h__cMotionGestureEvent(l_motionGestureEvent)
                        IF jm_isInside_6__hIIIIII__cRectangleCollisionUtil(this.f_rectangleCollisionUtil, jm_getXP_0__h__cGDGameLayer(l_gameLayer), (jm_getYP_0__h__cGDGameLayer(l_gameLayer) - 2), jm_getX2_0__h__cGDGameLayer(l_gameLayer), (jm_getY2_0__h__cGDGameLayer(l_gameLayer) + 2), jm_getX_0__h__cGPoint(l_point), jm_getY_0__h__cGPoint(l_point)) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                            IF (l_lastMotionGestureInput = jgetf_PRESSED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                                RETURN GD0SpecialAnimationConditionGDNodes_26__u_process_0__h(this)
                            ELSIF (l_lastMotionGestureInput = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                                GD0SpecialAnimationConditionGDNodes_26__u_processReleased_0__h(this)
                            END
                        ELSE
                            GD0SpecialAnimationConditionGDNodes_26__u_processReleased_0__h(this)
                        END
                        l_index := l_index + 1
                    END
                    RETURN FALSE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_26) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_26__super_processReleasedStats_0__h(this)
                    IF (this.f_currentRunnable # NullRunnable__s_getInstance_0__h()) THEN
                        this.f_currentRunnable := NullRunnable__s_getInstance_0__h()
                        jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19676__cGDGameGlobals(this.f_gameGlobals)))
                    ELSE
                    END
                    RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_26) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N158307: JAny
    jexc_N158307: Object
    jtbrk_N158307: BOOLEAN
    jtcont_N158307: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N158307();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_26__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N158307;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_26__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N158307 := FALSE; jtcont_N158307 := FALSE; jres_N158307 := NIL
                    PCALL(jres_N158307, jtry_N158307)
                    IF jres_N158307 # NIL THEN
                        jexc_N158307 := jr_excObj(jres_N158307)
            IF jisa_Exception(jexc_N158307) THEN
                            l_e := jexc_N158307
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19657), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N158307)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_26__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_26) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_26__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_26__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_26) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_27 extends ABRunnable*)
(*jouter GD0SpecialAnimationConditionGDNodes_27 GD0SpecialAnimationConditionGDNodes_26 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_27* = POINTER TO RECORD (ABRunnable)
    f_jouter_GD0SpecialAnimationConditionGDNodes_27*: Object
    f_globals*: Object
    f_logUtil*: Object
    f_commonStrings*: Object
    f_gdNodeStatsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_27__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_27__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_27__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_27__initFields*(this: GD0SpecialAnimationConditionGDNodes_27);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
END GD0SpecialAnimationConditionGDNodes_27__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_27__anew*(l_jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_27
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_27 := l_jouter
    ABRunnable__init_0__h(this)
    GD0SpecialAnimationConditionGDNodes_27__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_27__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_27) m_run_0__p_rV*();
  VAR
    l_e: Object
    jres_N156906: JAny
    jexc_N156906: Object
    jtbrk_N156906: BOOLEAN
    jtcont_N156906: BOOLEAN
  PROCEDURE jtry_N156906();
  BEGIN
                            jm_push_2__hII__cBaseGDNodeStats(this.f_gdNodeStatsFactory, 0, 19657)
                            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19676__cGDGameGlobals(this.f_gameGlobals)))
                            jm_push_2__hII__cBaseGDNodeStats(this.f_gdNodeStatsFactory, 1, 19657)
  END jtry_N156906;
BEGIN
                        jtbrk_N156906 := FALSE; jtcont_N156906 := FALSE; jres_N156906 := NIL
                        PCALL(jres_N156906, jtry_N156906)
                        IF jres_N156906 # NIL THEN
                            jexc_N156906 := jr_excObj(jres_N156906)
            IF jisa_Exception(jexc_N156906) THEN
                                l_e := jexc_N156906
                            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("Runnable")), this, jgetf_RUN__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                                RAISE(jres_N156906)
                            END
                        END
END m_run_0__p_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_28 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_28 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_28* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_28*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19681*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_28__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_28__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_28__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_28__initFields*(this: GD0SpecialAnimationConditionGDNodes_28);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19681 := jr_str("Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,")
END GD0SpecialAnimationConditionGDNodes_28__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_28__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_28
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_28 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_28__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_28__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_28) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
    l_ShipGDGameLayer: Object
    l_Ship: Object
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_28__super_processStats_0__h(this)
                    l_size := jm_size_0__h__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                    
                    
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        l_ShipGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
                        l_Ship := jgetf_gdObject__cGDGameLayer(l_ShipGDGameLayer)
                        IF (jm_getXP_0__h__cGDGameLayer(l_ShipGDGameLayer) &gt; 50) THEN
                            RETURN TRUE
                        END
                        l_index := l_index + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_28__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_28__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_28) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_28__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_28__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_28) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N159979: JAny
    jexc_N159979: Object
    jtbrk_N159979: BOOLEAN
    jtcont_N159979: BOOLEAN
  PROCEDURE jtry_N159979();
  BEGIN
                        IF TRUE THEN
                            jr_throw(RuntimeException__new_0__h())
                        END
  END jtry_N159979;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_28__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N159979 := FALSE; jtcont_N159979 := FALSE; jres_N159979 := NIL
                    PCALL(jres_N159979, jtry_N159979)
                    IF jres_N159979 # NIL THEN
                        jexc_N159979 := jr_excObj(jres_N159979)
            IF jisa_Exception(jexc_N159979) THEN
                            l_e := jexc_N159979
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19681), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>            ELSE
                            RAISE(jres_N159979)
                        END
                    END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_28__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_28) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_28__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_28__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_28) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_29 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_29 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_29* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_29*: Object
    f_touchMotionGestureFactory*: Object
    f_rectangleCollisionUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19724*: Object
    f_runnable*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_29__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_29__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_29__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_29__initFields*(this: GD0SpecialAnimationConditionGDNodes_29);
BEGIN
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19724 := jr_str("Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,")
    this.f_runnable := GD0SpecialAnimationConditionGDNodes_30__anew(this)
END GD0SpecialAnimationConditionGDNodes_29__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_29__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_29
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_29 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_29__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_29__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_29) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_29__super_processStats_0__h(this)
                    this.f_currentRunnable := this.f_runnable
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_29__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_29) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_gameLayer: Object
    l_point: Object
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_29__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    l_size := jm_size_0__h__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                    
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
                        l_point := jm_getCurrentPoint_0__h__cMotionGestureEvent(l_motionGestureEvent)
                        IF jm_isInside_6__hIIIIII__cRectangleCollisionUtil(this.f_rectangleCollisionUtil, jm_getXP_0__h__cGDGameLayer(l_gameLayer), (jm_getYP_0__h__cGDGameLayer(l_gameLayer) - 2), jm_getX2_0__h__cGDGameLayer(l_gameLayer), (jm_getY2_0__h__cGDGameLayer(l_gameLayer) + 2), jm_getX_0__h__cGPoint(l_point), jm_getY_0__h__cGPoint(l_point)) THEN
                            IF (l_lastMotionGestureInput = jgetf_PRESSED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                                RETURN GD0SpecialAnimationConditionGDNodes_29__u_process_0__h(this)
                            ELSIF (l_lastMotionGestureInput = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                                GD0SpecialAnimationConditionGDNodes_29__u_processReleased_0__h(this)
                            END
                        ELSE
                            GD0SpecialAnimationConditionGDNodes_29__u_processReleased_0__h(this)
                        END
                        l_index := l_index + 1
                    END
                    RETURN FALSE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_29) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_29__super_processReleasedStats_0__h(this)
                    IF (this.f_currentRunnable # NullRunnable__s_getInstance_0__h()) THEN
                        this.f_currentRunnable := NullRunnable__s_getInstance_0__h()
                        jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19743__cGDGameGlobals(this.f_gameGlobals)))
                    ELSE
                    END
                    RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_29) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N162770: JAny
    jexc_N162770: Object
    jtbrk_N162770: BOOLEAN
    jtcont_N162770: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N162770();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_29__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N162770;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_29__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N162770 := FALSE; jtcont_N162770 := FALSE; jres_N162770 := NIL
                    PCALL(jres_N162770, jtry_N162770)
                    IF jres_N162770 # NIL THEN
                        jexc_N162770 := jr_excObj(jres_N162770)
            IF jisa_Exception(jexc_N162770) THEN
                            l_e := jexc_N162770
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19724), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N162770)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_29__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_29) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_29__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_29__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_29) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_30 extends ABRunnable*)
(*jouter GD0SpecialAnimationConditionGDNodes_30 GD0SpecialAnimationConditionGDNodes_29 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_30* = POINTER TO RECORD (ABRunnable)
    f_jouter_GD0SpecialAnimationConditionGDNodes_30*: Object
    f_globals*: Object
    f_logUtil*: Object
    f_commonStrings*: Object
    f_gdNodeStatsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_30__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_30__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_30__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_30__initFields*(this: GD0SpecialAnimationConditionGDNodes_30);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
END GD0SpecialAnimationConditionGDNodes_30__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_30__anew*(l_jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_30
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_30 := l_jouter
    ABRunnable__init_0__h(this)
    GD0SpecialAnimationConditionGDNodes_30__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_30__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_30) m_run_0__p_rV*();
  VAR
    l_e: Object
    jres_N161369: JAny
    jexc_N161369: Object
    jtbrk_N161369: BOOLEAN
    jtcont_N161369: BOOLEAN
  PROCEDURE jtry_N161369();
  BEGIN
                            jm_push_2__hII__cBaseGDNodeStats(this.f_gdNodeStatsFactory, 0, 19724)
                            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19743__cGDGameGlobals(this.f_gameGlobals)))
                            jm_push_2__hII__cBaseGDNodeStats(this.f_gdNodeStatsFactory, 1, 19724)
  END jtry_N161369;
BEGIN
                        jtbrk_N161369 := FALSE; jtcont_N161369 := FALSE; jres_N161369 := NIL
                        PCALL(jres_N161369, jtry_N161369)
                        IF jres_N161369 # NIL THEN
                            jexc_N161369 := jr_excObj(jres_N161369)
            IF jisa_Exception(jexc_N161369) THEN
                                l_e := jexc_N161369
                            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("Runnable")), this, jgetf_RUN__cCommonStrings(this.f_commonStrings), l_e)
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>            ELSE
                                RAISE(jres_N161369)
                            END
                        END
END m_run_0__p_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_31 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_31 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_31* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_31*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19748*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_31__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_31__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_31__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_31__initFields*(this: GD0SpecialAnimationConditionGDNodes_31);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19748 := jr_str("Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),")
END GD0SpecialAnimationConditionGDNodes_31__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_31__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_31
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_31 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_31__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_31__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_31) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
    l_ShipGDGameLayer: Object
    l_Ship: Object
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_31__super_processStats_0__h(this)
                    l_size := jm_size_0__h__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                    
                    
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        l_ShipGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
                        l_Ship := jgetf_gdObject__cGDGameLayer(l_ShipGDGameLayer)
                        IF (jm_getXP_0__h__cGDGameLayer(l_ShipGDGameLayer) &lt; jm_SceneWindowWidth_0__h__cGDUtil(this.f_gdUtil)) THEN
                            RETURN TRUE
                        END
                        l_index := l_index + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_31__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_31__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_31) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_31__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_31__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_31) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N164457: JAny
    jexc_N164457: Object
    jtbrk_N164457: BOOLEAN
    jtcont_N164457: BOOLEAN
  PROCEDURE jtry_N164457();
  BEGIN
                        IF TRUE THEN
                            jr_throw(RuntimeException__new_0__h())
                        END
  END jtry_N164457;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_31__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N164457 := FALSE; jtcont_N164457 := FALSE; jres_N164457 := NIL
                    PCALL(jres_N164457, jtry_N164457)
                    IF jres_N164457 # NIL THEN
                        jexc_N164457 := jr_excObj(jres_N164457)
            IF jisa_Exception(jexc_N164457) THEN
                            l_e := jexc_N164457
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19748), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N164457)
                        END
                    END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_31__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_31) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_31__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_31__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_31) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_32 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_32 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_32* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_32*: Object
    f_touchMotionGestureFactory*: Object
    f_rectangleCollisionUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19791*: Object
    f_runnable*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_32__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_32__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_32__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_32__initFields*(this: GD0SpecialAnimationConditionGDNodes_32);
BEGIN
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19791 := jr_str("Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,")
    this.f_runnable := GD0SpecialAnimationConditionGDNodes_33__anew(this)
END GD0SpecialAnimationConditionGDNodes_32__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_32__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_32
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_32 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_32__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_32__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_32) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_32__super_processStats_0__h(this)
                    this.f_currentRunnable := this.f_runnable
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_32__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_32) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
  VAR
    l_size: INT32
    l_gameLayer: Object
    l_point: Object
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_32__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    l_size := jm_size_0__h__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                    
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
                        l_point := jm_getCurrentPoint_0__h__cMotionGestureEvent(l_motionGestureEvent)
                        IF jm_isInside_6__hIIIIII__cRectangleCollisionUtil(this.f_rectangleCollisionUtil, jm_getXP_0__h__cGDGameLayer(l_gameLayer), (jm_getYP_0__h__cGDGameLayer(l_gameLayer) - 2), jm_getX2_0__h__cGDGameLayer(l_gameLayer), (jm_getY2_0__h__cGDGameLayer(l_gameLayer) + 2), jm_getX_0__h__cGPoint(l_point), jm_getY_0__h__cGPoint(l_point)) THEN
                            IF (l_lastMotionGestureInput = jgetf_PRESSED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                                RETURN GD0SpecialAnimationConditionGDNodes_32__u_process_0__h(this)
                            ELSIF (l_lastMotionGestureInput = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                                GD0SpecialAnimationConditionGDNodes_32__u_processReleased_0__h(this)
                            END
                        ELSE
                            GD0SpecialAnimationConditionGDNodes_32__u_processReleased_0__h(this)
                        END
                        l_index := l_index + 1
                    END
                    RETURN FALSE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_32) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_32__super_processReleasedStats_0__h(this)
                    IF (this.f_currentRunnable # NullRunnable__s_getInstance_0__h()) THEN
                        this.f_currentRunnable := NullRunnable__s_getInstance_0__h()
                        jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19810__cGDGameGlobals(this.f_gameGlobals)))
                    ELSE
                    END
                    RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_32) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N167248: JAny
    jexc_N167248: Object
    jtbrk_N167248: BOOLEAN
    jtcont_N167248: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N167248();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_32__u_process_0__h(this); jret := TRUE; RETURN
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>  END jtry_N167248;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_32__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N167248 := FALSE; jtcont_N167248 := FALSE; jres_N167248 := NIL
                    PCALL(jres_N167248, jtry_N167248)
                    IF jres_N167248 # NIL THEN
                        jexc_N167248 := jr_excObj(jres_N167248)
            IF jisa_Exception(jexc_N167248) THEN
                            l_e := jexc_N167248
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19791), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N167248)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_32__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_32) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_32__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_32__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_32) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_33 extends ABRunnable*)
(*jouter GD0SpecialAnimationConditionGDNodes_33 GD0SpecialAnimationConditionGDNodes_32 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_33* = POINTER TO RECORD (ABRunnable)
    f_jouter_GD0SpecialAnimationConditionGDNodes_33*: Object
    f_globals*: Object
    f_logUtil*: Object
    f_commonStrings*: Object
    f_gdNodeStatsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_33__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_33__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_33__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_33__initFields*(this: GD0SpecialAnimationConditionGDNodes_33);
BEGIN
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
END GD0SpecialAnimationConditionGDNodes_33__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_33__anew*(l_jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_33
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_33 := l_jouter
    ABRunnable__init_0__h(this)
    GD0SpecialAnimationConditionGDNodes_33__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_33__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_33) m_run_0__p_rV*();
  VAR
    l_e: Object
    jres_N165847: JAny
    jexc_N165847: Object
    jtbrk_N165847: BOOLEAN
    jtcont_N165847: BOOLEAN
  PROCEDURE jtry_N165847();
  BEGIN
                            jm_push_2__hII__cBaseGDNodeStats(this.f_gdNodeStatsFactory, 0, 19791)
                            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19810__cGDGameGlobals(this.f_gameGlobals)))
                            jm_push_2__hII__cBaseGDNodeStats(this.f_gdNodeStatsFactory, 1, 19791)
  END jtry_N165847;
BEGIN
                        jtbrk_N165847 := FALSE; jtcont_N165847 := FALSE; jres_N165847 := NIL
                        PCALL(jres_N165847, jtry_N165847)
                        IF jres_N165847 # NIL THEN
                            jexc_N165847 := jr_excObj(jres_N165847)
            IF jisa_Exception(jexc_N165847) THEN
                                l_e := jexc_N165847
                            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("Runnable")), this, jgetf_RUN__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                                RAISE(jres_N165847)
                            END
                        END
END m_run_0__p_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_34 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_34 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_34* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_34*: Object
    f_groupLayerManagerListener*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19815*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_34__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_34__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_34__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_34__initFields*(this: GD0SpecialAnimationConditionGDNodes_34);
BEGIN
    this.f_groupLayerManagerListener := GroupLayerManagerListener__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19815 := jr_str("Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,")
END GD0SpecialAnimationConditionGDNodes_34__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_34__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_34
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_34 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_34__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_34__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_34) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_34__super_processStats_0__h(this)
                    l_result := GD0SpecialAnimationConditionGDNodes_34__u_processC_0__h(this)
                    GD0SpecialAnimationConditionGDNodes_34__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_34__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_34) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_34__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_34__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_34) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N168624: JAny
    jexc_N168624: Object
    jtbrk_N168624: BOOLEAN
    jtcont_N168624: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N168624();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_34__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N168624;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_34__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N168624 := FALSE; jtcont_N168624 := FALSE; jres_N168624 := NIL
                    PCALL(jres_N168624, jtry_N168624)
                    IF jres_N168624 # NIL THEN
                        jexc_N168624 := jr_excObj(jres_N168624)
            IF jisa_Exception(jexc_N168624) THEN
                            l_e := jexc_N168624
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19815), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N168624)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_34) m_processC_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
BEGIN
                    l_size := jm_getGroupSize_1__hO__cGroupLayerManagerListener(this.f_groupLayerManagerListener, jgetf_BulletGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals))
                    IF (l_size &lt; 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
    RETURN FALSE
END m_processC_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_34__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_34) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_34__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_34__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_34) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_35 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_35 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_35* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_35*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19911*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_35__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_35__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_35__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_35__initFields*(this: GD0SpecialAnimationConditionGDNodes_35);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19911 := jr_str("Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),")
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>END GD0SpecialAnimationConditionGDNodes_35__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_35__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_35
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_35 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_35__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_35__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_35) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_35__super_processStats_0__h(this)
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, this.f_CONDITION_AS_STRING_19911, this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                    jr_asetObjArray(jgetf_inputProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals), Canvas__sget_LEFT(), GD0SpecialAnimationConditionGDNodes_36__anew(this))
                    l_size := jgetf_MAX__cInputFactory(InputFactory__s_getInstance_0__h())
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        IF (l_index # Canvas__sget_LEFT()) THEN
                            jr_asetObjArray(jgetf_unmappedInputProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals), l_index, GD0SpecialAnimationConditionGDNodes_37__anew(this))
                        END
                        l_index := l_index + 1
                    END
                    jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19911__cGDGameGlobals(this.f_gameGlobals), GDNode__new_1__hI(19911))
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_35__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_35) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_35__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_35__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_35) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N171498: JAny
    jexc_N171498: Object
    jtbrk_N171498: BOOLEAN
    jtcont_N171498: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N171498();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_35__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N171498;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_35__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N171498 := FALSE; jtcont_N171498 := FALSE; jres_N171498 := NIL
                    PCALL(jres_N171498, jtry_N171498)
                    IF jres_N171498 # NIL THEN
                        jexc_N171498 := jr_excObj(jres_N171498)
            IF jisa_Exception(jexc_N171498) THEN
                            l_e := jexc_N171498
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19911), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N171498)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_35__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_35) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_35__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_35__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_35) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_36 extends GDRGameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_36 GD0SpecialAnimationConditionGDNodes_35 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_36* = POINTER TO RECORD (GDRGameInputProcessor)
    f_jouter_GD0SpecialAnimationConditionGDNodes_36*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_hasPressed*: BOOLEAN
  END
VAR
  GD0SpecialAnimationConditionGDNodes_36__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_36__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_36__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_36__initFields*(this: GD0SpecialAnimationConditionGDNodes_36);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_hasPressed := FALSE
END GD0SpecialAnimationConditionGDNodes_36__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_36__anew*(l_jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_36
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_36 := l_jouter
    GDRGameInputProcessor__init_0__h(this)
    GD0SpecialAnimationConditionGDNodes_36__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_36__anew;
(*jparams GD0SpecialAnimationConditionGDNodes_36__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_36) m_processEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
                            jm_processEvent_2__hOO(this.f_releasedGameInputProcessor, l_allbinaryLayerManager, l_gameKeyEvent)
                            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19925__cGDGameGlobals(this.f_gameGlobals)))
END m_processEvent_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_36__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_36) m_processReleasedEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
                            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19925__cGDGameGlobals(this.f_gameGlobals)))
                            jm_processReleasedEvent_2__hOO(this.f_releasedGameInputProcessor, l_allbinaryLayerManager, l_gameKeyEvent)
END m_processReleasedEvent_2__pOO_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_37 extends GameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_37 GD0SpecialAnimationConditionGDNodes_35 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_37* = POINTER TO RECORD (GameInputProcessor)
    f_jouter_GD0SpecialAnimationConditionGDNodes_37*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_hasPressed*: BOOLEAN
  END
VAR
  GD0SpecialAnimationConditionGDNodes_37__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_37__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_37__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_37__initFields*(this: GD0SpecialAnimationConditionGDNodes_37);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_hasPressed := FALSE
END GD0SpecialAnimationConditionGDNodes_37__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_37__anew*(l_jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_37
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_37 := l_jouter
    GameInputProcessor__init_0__h(this)
    GD0SpecialAnimationConditionGDNodes_37__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_37__anew;
(*jparams GD0SpecialAnimationConditionGDNodes_37__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_37) m_processEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
END m_processEvent_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_37__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_37) m_processReleasedEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
END m_processReleasedEvent_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_37__m_process_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_37) m_process_2__pOO_rV*(l_allbinaryLayerManager: Object; l_keyAsInteger: Object);
BEGIN
END m_process_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_37__m_processReleased_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_37) m_processReleased_2__pOO_rV*(l_allbinaryLayerManager: Object; l_keyAsInteger: Object);
BEGIN
END m_processReleased_2__pOO_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_38 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_38 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_38* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_38*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19930*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_38__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_38__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_38__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_38__initFields*(this: GD0SpecialAnimationConditionGDNodes_38);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19930 := jr_str("Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,")
END GD0SpecialAnimationConditionGDNodes_38__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_38__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_38
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_38 := l_jouter
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_38__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_38__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_38) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
    l_ShipGDGameLayer: Object
    l_Ship: Object
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_38__super_processStats_0__h(this)
                    l_size := jm_size_0__h__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                    
                    
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        l_ShipGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
                        l_Ship := jgetf_gdObject__cGDGameLayer(l_ShipGDGameLayer)
                        IF (jm_getXP_0__h__cGDGameLayer(l_ShipGDGameLayer) &gt; 50) THEN
                            RETURN TRUE
                        END
                        l_index := l_index + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_38__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_38__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_38) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_38__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_38__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_38) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N173094: JAny
    jexc_N173094: Object
    jtbrk_N173094: BOOLEAN
    jtcont_N173094: BOOLEAN
  PROCEDURE jtry_N173094();
  BEGIN
                        IF TRUE THEN
                            jr_throw(RuntimeException__new_0__h())
                        END
  END jtry_N173094;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_38__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N173094 := FALSE; jtcont_N173094 := FALSE; jres_N173094 := NIL
                    PCALL(jres_N173094, jtry_N173094)
                    IF jres_N173094 # NIL THEN
                        jexc_N173094 := jr_excObj(jres_N173094)
            IF jisa_Exception(jexc_N173094) THEN
                            l_e := jexc_N173094
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19930), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N173094)
                        END
                    END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_38__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_38) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_38__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_38__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_38) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_39 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_39 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_39* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_39*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19973*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_39__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_39__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_39__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_39__initFields*(this: GD0SpecialAnimationConditionGDNodes_39);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19973 := jr_str("Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),")
END GD0SpecialAnimationConditionGDNodes_39__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_39__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_39
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_39 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_39__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_39__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_39) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_39__super_processStats_0__h(this)
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, this.f_CONDITION_AS_STRING_19973, this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                    jr_asetObjArray(jgetf_inputProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals), Canvas__sget_RIGHT(), GD0SpecialAnimationConditionGDNodes_40__anew(this))
                    l_size := jgetf_MAX__cInputFactory(InputFactory__s_getInstance_0__h())
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        IF (l_index # Canvas__sget_RIGHT()) THEN
                            jr_asetObjArray(jgetf_unmappedInputProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals), l_index, GD0SpecialAnimationConditionGDNodes_41__anew(this))
                        END
                        l_index := l_index + 1
                    END
                    jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19973__cGDGameGlobals(this.f_gameGlobals), GDNode__new_1__hI(19973))
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_39__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_39) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_39__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_39__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_39) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N175787: JAny
    jexc_N175787: Object
    jtbrk_N175787: BOOLEAN
    jtcont_N175787: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N175787();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_39__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N175787;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_39__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N175787 := FALSE; jtcont_N175787 := FALSE; jres_N175787 := NIL
                    PCALL(jres_N175787, jtry_N175787)
                    IF jres_N175787 # NIL THEN
                        jexc_N175787 := jr_excObj(jres_N175787)
            IF jisa_Exception(jexc_N175787) THEN
                            l_e := jexc_N175787
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19973), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N175787)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_39__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_39) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_39__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_39__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_39) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_40 extends GDRGameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_40 GD0SpecialAnimationConditionGDNodes_39 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_40* = POINTER TO RECORD (GDRGameInputProcessor)
    f_jouter_GD0SpecialAnimationConditionGDNodes_40*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_hasPressed*: BOOLEAN
  END
VAR
  GD0SpecialAnimationConditionGDNodes_40__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_40__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_40__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_40__initFields*(this: GD0SpecialAnimationConditionGDNodes_40);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_hasPressed := FALSE
END GD0SpecialAnimationConditionGDNodes_40__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_40__anew*(l_jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_40
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_40 := l_jouter
    GDRGameInputProcessor__init_0__h(this)
    GD0SpecialAnimationConditionGDNodes_40__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_40__anew;
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>(*jparams GD0SpecialAnimationConditionGDNodes_40__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_40) m_processEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
                            jm_processEvent_2__hOO(this.f_releasedGameInputProcessor, l_allbinaryLayerManager, l_gameKeyEvent)
                            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19987__cGDGameGlobals(this.f_gameGlobals)))
END m_processEvent_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_40__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_40) m_processReleasedEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
                            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19987__cGDGameGlobals(this.f_gameGlobals)))
                            jm_processReleasedEvent_2__hOO(this.f_releasedGameInputProcessor, l_allbinaryLayerManager, l_gameKeyEvent)
END m_processReleasedEvent_2__pOO_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_41 extends GameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_41 GD0SpecialAnimationConditionGDNodes_39 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_41* = POINTER TO RECORD (GameInputProcessor)
    f_jouter_GD0SpecialAnimationConditionGDNodes_41*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_hasPressed*: BOOLEAN
  END
VAR
  GD0SpecialAnimationConditionGDNodes_41__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_41__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_41__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_41__initFields*(this: GD0SpecialAnimationConditionGDNodes_41);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_hasPressed := FALSE
END GD0SpecialAnimationConditionGDNodes_41__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_41__anew*(l_jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_41
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_41 := l_jouter
    GameInputProcessor__init_0__h(this)
    GD0SpecialAnimationConditionGDNodes_41__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_41__anew;
(*jparams GD0SpecialAnimationConditionGDNodes_41__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_41) m_processEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
END m_processEvent_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_41__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_41) m_processReleasedEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
END m_processReleasedEvent_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_41__m_process_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_41) m_process_2__pOO_rV*(l_allbinaryLayerManager: Object; l_keyAsInteger: Object);
BEGIN
END m_process_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_41__m_processReleased_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_41) m_processReleased_2__pOO_rV*(l_allbinaryLayerManager: Object; l_keyAsInteger: Object);
BEGIN
END m_processReleased_2__pOO_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_42 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_42 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_42* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_42*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_19992*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_42__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_42__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_42__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_42__initFields*(this: GD0SpecialAnimationConditionGDNodes_42);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_19992 := jr_str("Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,")
END GD0SpecialAnimationConditionGDNodes_42__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_42__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_42
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_42 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_42__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_42__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_42) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
    l_ShipGDGameLayer: Object
    l_Ship: Object
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_42__super_processStats_0__h(this)
                    l_size := jm_size_0__h__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                    
                    
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        l_ShipGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
                        l_Ship := jgetf_gdObject__cGDGameLayer(l_ShipGDGameLayer)
                        IF (jm_getXP_0__h__cGDGameLayer(l_ShipGDGameLayer) &lt; (jm_SceneWindowWidth_0__h__cGDUtil(this.f_gdUtil) - 50)) THEN
                            RETURN TRUE
                        END
                        l_index := l_index + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_42__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_42__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_42) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_42__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_42__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_42) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N177407: JAny
    jexc_N177407: Object
    jtbrk_N177407: BOOLEAN
    jtcont_N177407: BOOLEAN
  PROCEDURE jtry_N177407();
  BEGIN
                        IF TRUE THEN
                            jr_throw(RuntimeException__new_0__h())
                        END
  END jtry_N177407;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_42__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N177407 := FALSE; jtcont_N177407 := FALSE; jres_N177407 := NIL
                    PCALL(jres_N177407, jtry_N177407)
                    IF jres_N177407 # NIL THEN
                        jexc_N177407 := jr_excObj(jres_N177407)
            IF jisa_Exception(jexc_N177407) THEN
                            l_e := jexc_N177407
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_19992), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N177407)
                        END
                    END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_42__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_42) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_42__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_42__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_42) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_43 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_43 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_43* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_43*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20035*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_43__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_43__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_43__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_43__initFields*(this: GD0SpecialAnimationConditionGDNodes_43);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20035 := jr_str("Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),")
END GD0SpecialAnimationConditionGDNodes_43__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_43__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_43
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_43 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_43__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_43__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_43) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
    l_index: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_43__super_processStats_0__h(this)
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, this.f_CONDITION_AS_STRING_20035, this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                    jr_asetObjArray(jgetf_inputProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals), Canvas__sget_KEY_NUM0(), GD0SpecialAnimationConditionGDNodes_44__anew(this))
                    l_size := jgetf_MAX__cInputFactory(InputFactory__s_getInstance_0__h())
                    l_index := 0
                    WHILE (l_index &lt; l_size) DO
                        IF (l_index # Canvas__sget_KEY_NUM0()) THEN
                            jr_asetObjArray(jgetf_unmappedInputProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals), l_index, GD0SpecialAnimationConditionGDNodes_45__anew(this))
                        END
                        l_index := l_index + 1
                    END
                    jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20035__cGDGameGlobals(this.f_gameGlobals), GDNode__new_1__hI(20035))
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_43__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_43) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_43__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_43__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_43) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N180100: JAny
    jexc_N180100: Object
    jtbrk_N180100: BOOLEAN
    jtcont_N180100: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N180100();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_43__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N180100;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_43__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N180100 := FALSE; jtcont_N180100 := FALSE; jres_N180100 := NIL
                    PCALL(jres_N180100, jtry_N180100)
                    IF jres_N180100 # NIL THEN
                        jexc_N180100 := jr_excObj(jres_N180100)
            IF jisa_Exception(jexc_N180100) THEN
                            l_e := jexc_N180100
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20035), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N180100)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_43__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_43) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_43__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_43__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_43) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_44 extends GDRGameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_44 GD0SpecialAnimationConditionGDNodes_43 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_44* = POINTER TO RECORD (GDRGameInputProcessor)
    f_jouter_GD0SpecialAnimationConditionGDNodes_44*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_hasPressed*: BOOLEAN
  END
VAR
  GD0SpecialAnimationConditionGDNodes_44__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_44__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_44__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_44__initFields*(this: GD0SpecialAnimationConditionGDNodes_44);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_hasPressed := FALSE
END GD0SpecialAnimationConditionGDNodes_44__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_44__anew*(l_jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_44
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_44 := l_jouter
    GDRGameInputProcessor__init_0__h(this)
    GD0SpecialAnimationConditionGDNodes_44__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_44__anew;
(*jparams GD0SpecialAnimationConditionGDNodes_44__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_44) m_processEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
                            jm_processEvent_2__hOO(this.f_releasedGameInputProcessor, l_allbinaryLayerManager, l_gameKeyEvent)
                            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20049__cGDGameGlobals(this.f_gameGlobals)))
END m_processEvent_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_44__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_44) m_processReleasedEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
                            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20049__cGDGameGlobals(this.f_gameGlobals)))
                            jm_processReleasedEvent_2__hOO(this.f_releasedGameInputProcessor, l_allbinaryLayerManager, l_gameKeyEvent)
END m_processReleasedEvent_2__pOO_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_45 extends GameInputProcessor*)
(*jouter GD0SpecialAnimationConditionGDNodes_45 GD0SpecialAnimationConditionGDNodes_43 inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_45* = POINTER TO RECORD (GameInputProcessor)
    f_jouter_GD0SpecialAnimationConditionGDNodes_45*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_hasPressed*: BOOLEAN
  END
VAR
  GD0SpecialAnimationConditionGDNodes_45__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_45__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_45__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_45__initFields*(this: GD0SpecialAnimationConditionGDNodes_45);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_hasPressed := FALSE
END GD0SpecialAnimationConditionGDNodes_45__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_45__anew*(l_jouter: Object): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_45
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_45 := l_jouter
    GameInputProcessor__init_0__h(this)
    GD0SpecialAnimationConditionGDNodes_45__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_45__anew;
(*jparams GD0SpecialAnimationConditionGDNodes_45__m_processEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_45) m_processEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
END m_processEvent_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_45__m_processReleasedEvent_2__pOO_rV AllBinaryLayerManager,GameKeyEvent*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_45) m_processReleasedEvent_2__pOO_rV*(l_allbinaryLayerManager: Object; l_gameKeyEvent: Object);
BEGIN
END m_processReleasedEvent_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_45__m_process_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_45) m_process_2__pOO_rV*(l_allbinaryLayerManager: Object; l_keyAsInteger: Object);
BEGIN
END m_process_2__pOO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_45__m_processReleased_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_45) m_processReleased_2__pOO_rV*(l_allbinaryLayerManager: Object; l_keyAsInteger: Object);
BEGIN
END m_processReleased_2__pOO_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_46 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_46 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_46* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_46*: Object
    f_groupLayerManagerListener*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20054*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_46__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_46__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_46__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_46__initFields*(this: GD0SpecialAnimationConditionGDNodes_46);
BEGIN
    this.f_groupLayerManagerListener := GroupLayerManagerListener__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20054 := jr_str("Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,")
END GD0SpecialAnimationConditionGDNodes_46__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_46__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_46
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_46 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_46__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_46__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_46) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_46__super_processStats_0__h(this)
                    l_result := GD0SpecialAnimationConditionGDNodes_46__u_processC_0__h(this)
                    GD0SpecialAnimationConditionGDNodes_46__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_46__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_46) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>BEGIN
                    GD0SpecialAnimationConditionGDNodes_46__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_46__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_46) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N181400: JAny
    jexc_N181400: Object
    jtbrk_N181400: BOOLEAN
    jtcont_N181400: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N181400();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_46__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N181400;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_46__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N181400 := FALSE; jtcont_N181400 := FALSE; jres_N181400 := NIL
                    PCALL(jres_N181400, jtry_N181400)
                    IF jres_N181400 # NIL THEN
                        jexc_N181400 := jr_excObj(jres_N181400)
            IF jisa_Exception(jexc_N181400) THEN
                            l_e := jexc_N181400
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20054), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N181400)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_46) m_processC_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
BEGIN
                    l_size := jm_getGroupSize_1__hO__cGroupLayerManagerListener(this.f_groupLayerManagerListener, jgetf_BulletGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals))
                    IF (l_size &lt; 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
    RETURN FALSE
END m_processC_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_46__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_46) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_46__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_46__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_46) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_47 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_47 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_47* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_47*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20149*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_47__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_47__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_47__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_47__initFields*(this: GD0SpecialAnimationConditionGDNodes_47);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20149 := jr_str("Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,")
END GD0SpecialAnimationConditionGDNodes_47__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_47__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_47
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_47 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_47__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_47__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_47) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_EnemySize3: INT32
    l_gdGameLayerList: Object
    l_index2: INT32
    l_initialSize2: INT32
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
    l_EnemyIndex3: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_47__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_EnemySize3 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
                    l_EnemyIndex3 := 0
                    WHILE (l_EnemyIndex3 &lt; l_EnemySize3) DO
                        l_gdGameLayerList := (jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_EnemyIndex3)))
                        l_index2 := 0
                        WHILE (l_index2 &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) DO
                            l_initialSize2 := jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)
                            l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index2))
                            l_index := 0
                            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                                l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                                IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                    IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20149, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                        RETURN l_result
                                    END
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 9, l_gameLayer2)
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 25, l_gameLayer)
                                    l_result := TRUE
                                END
                                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                    l_index := l_index - 1
                                END
                                l_index := l_index + 1
                            END
                            IF (l_initialSize2 &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) THEN
                                l_index2 := l_index2 - 1
                            END
                            l_index2 := l_index2 + 1
                        END
                        l_EnemyIndex3 := l_EnemyIndex3 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_47__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_47) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_EnemySize3: INT32
    l_gdGameLayerList: Object
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
    l_EnemyIndex3: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_47__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_EnemySize3 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
                    l_EnemyIndex3 := 0
                    WHILE (l_EnemyIndex3 &lt; l_EnemySize3) DO
                        l_gdGameLayerList := (jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_EnemyIndex3)))
                        l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index3))
                        l_index := 0
                        WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                            l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20149, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    RETURN l_result
                                END
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 9, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 25, l_gameLayer)
                                l_result := TRUE
                            END
                            IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                                l_index := l_index - 1
                            END
                            l_index := l_index + 1
                        END
                        l_EnemyIndex3 := l_EnemyIndex3 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_47__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_47__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_47) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_47__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_47__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_47) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_BulletGDGameLayerList: Object
    l_BulletGDGameLayer: Object
    l_Bullet: Object
    l_sizeG25: INT32
    l_EnemyGDGameLayerList25: Object
    l_EnemyGDGameLayer25: Object
    l_Enemy25: Object
    l_indexG25: INT32
    l_e: Object
    jres_N185152: JAny
    jexc_N185152: Object
    jtbrk_N185152: BOOLEAN
    jtcont_N185152: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N185152();
  BEGIN
                        l_BulletGDGameLayerList := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BulletGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BulletGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BulletGDGameLayerList, 0))
                        l_Bullet := jcast_GD0GDObjectsFactory_Bullet(jgetf_gdObject__cGDGameLayer(l_BulletGDGameLayer))
                        l_sizeG25 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
                        l_indexG25 := 0
                        WHILE (l_indexG25 &lt; l_sizeG25) DO
                            l_EnemyGDGameLayerList25 := jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_indexG25))
                            IF (jm_size_0__h__cBasicArrayList(l_EnemyGDGameLayerList25) = 0) THEN
                                jretv := FALSE; jret := TRUE; RETURN
                            END
                            l_EnemyGDGameLayer25 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_EnemyGDGameLayerList25, 0))
                            l_Enemy25 := jcast_GD0GDObjectsFactory_Enemy(jgetf_gdObject__cGDGameLayer(l_EnemyGDGameLayer25))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_EnemyGDGameLayer25), l_EnemyGDGameLayer25, l_BulletGDGameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_EnemyGDGameLayer25) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20149, jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    jretv := l_result; jret := TRUE; RETURN
                                END
                                l_gameLayerArray.a[9] := l_BulletGDGameLayer
                                l_gameLayerArray.a[25] := l_EnemyGDGameLayer25
                                l_result := TRUE
                            END
                            l_indexG25 := l_indexG25 + 1
                        END
  END jtry_N185152;
BEGIN
                    l_result := FALSE
                    jtbrk_N185152 := FALSE; jtcont_N185152 := FALSE; jres_N185152 := NIL
                    PCALL(jres_N185152, jtry_N185152)
                    IF jres_N185152 # NIL THEN
                        jexc_N185152 := jr_excObj(jres_N185152)
            IF jisa_Exception(jexc_N185152) THEN
                            l_e := jexc_N185152
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20149), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N185152)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_47__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_47) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_47__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_47__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_47) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_48 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_48 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_48* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_48*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20263*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_48__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_48__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_48__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_48__initFields*(this: GD0SpecialAnimationConditionGDNodes_48);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20263 := jr_str("Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,")
END GD0SpecialAnimationConditionGDNodes_48__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_48__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_48
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_48 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_48__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_48__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_48) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_index2: INT32
    l_initialSize2: INT32
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_48__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_index2 := 0
                    WHILE (l_index2 &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) DO
                        l_initialSize2 := jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)
                        l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index2))
                        l_index := 0
                        WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                            l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20263, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    RETURN l_result
                                END
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 9, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 41, l_gameLayer)
                                l_result := TRUE
                            END
                            IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                l_index := l_index - 1
                            END
                            l_index := l_index + 1
                        END
                        IF (l_initialSize2 &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) THEN
                            l_index2 := l_index2 - 1
                        END
                        l_index2 := l_index2 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_48__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_48) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_48__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                    l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index3))
                    l_index := 0
                    WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                        l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                        l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20263, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                RETURN l_result
                            END
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 9, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 41, l_gameLayer)
                            l_result := TRUE
                        END
                        IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                            l_index := l_index - 1
                        END
                        l_index := l_index + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_48__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_48__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_48) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_48__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_48__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_48) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_BulletGDGameLayerList: Object
    l_BulletGDGameLayer: Object
    l_Bullet: Object
    l_BombGDGameLayerList: Object
    l_BombGDGameLayer25: Object
    l_Bomb25: Object
    l_e: Object
    jres_N189245: JAny
    jexc_N189245: Object
    jtbrk_N189245: BOOLEAN
    jtcont_N189245: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N189245();
  BEGIN
                        l_BulletGDGameLayerList := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BulletGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BulletGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BulletGDGameLayerList, 0))
                        l_Bullet := jcast_GD0GDObjectsFactory_Bullet(jgetf_gdObject__cGDGameLayer(l_BulletGDGameLayer))
                        l_BombGDGameLayerList := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BombGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BombGDGameLayer25 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BombGDGameLayerList, 0))
                        l_Bomb25 := jcast_Bomb(jgetf_gdObject__cGDGameLayer(l_BombGDGameLayer25))
                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_BombGDGameLayer25), l_BombGDGameLayer25, l_BulletGDGameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_BombGDGameLayer25) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20263, jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                jretv := l_result; jret := TRUE; RETURN
                            END
                            l_gameLayerArray.a[9] := l_BulletGDGameLayer
                            l_gameLayerArray.a[41] := l_BombGDGameLayer25
                            l_result := TRUE
                        END
  END jtry_N189245;
BEGIN
                    l_result := FALSE
                    jtbrk_N189245 := FALSE; jtcont_N189245 := FALSE; jres_N189245 := NIL
                    PCALL(jres_N189245, jtry_N189245)
                    IF jres_N189245 # NIL THEN
                        jexc_N189245 := jr_excObj(jres_N189245)
            IF jisa_Exception(jexc_N189245) THEN
                            l_e := jexc_N189245
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20263), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N189245)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_48__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_48) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_48__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_48__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_48) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_49 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_49 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_49* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_49*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20359*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_49__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_49__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_49__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_49__initFields*(this: GD0SpecialAnimationConditionGDNodes_49);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20359 := jr_str("Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,")
END GD0SpecialAnimationConditionGDNodes_49__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_49__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_49
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_49 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_49__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_49__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_49) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_index2: INT32
    l_initialSize2: INT32
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_49__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_index2 := 0
                    WHILE (l_index2 &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) DO
                        l_initialSize2 := jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)
                        l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index2))
                        l_index := 0
                        WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                            l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20359, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    RETURN l_result
                                END
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 9, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 44, l_gameLayer)
                                l_result := TRUE
                            END
                            IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                l_index := l_index - 1
                            END
                            l_index := l_index + 1
                        END
                        IF (l_initialSize2 &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                            l_index2 := l_index2 - 1
                        END
                        l_index2 := l_index2 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_49__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_49) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_49__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index3))
                    l_index := 0
                    WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                        l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                        l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20359, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                RETURN l_result
                            END
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 9, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 44, l_gameLayer)
                            l_result := TRUE
                        END
                        IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                            l_index := l_index - 1
                        END
                        l_index := l_index + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_49__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_49__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_49) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_49__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_49__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_49) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_BulletGDGameLayerList: Object
    l_BulletGDGameLayer: Object
    l_Bullet: Object
    l_BaseGDGameLayerList: Object
    l_BaseGDGameLayer25: Object
    l_Base25: Object
    l_e: Object
    jres_N193192: JAny
    jexc_N193192: Object
    jtbrk_N193192: BOOLEAN
    jtcont_N193192: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N193192();
  BEGIN
                        l_BulletGDGameLayerList := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BulletGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BulletGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BulletGDGameLayerList, 0))
                        l_Bullet := jcast_GD0GDObjectsFactory_Bullet(jgetf_gdObject__cGDGameLayer(l_BulletGDGameLayer))
                        l_BaseGDGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BaseGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BaseGDGameLayer25 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BaseGDGameLayerList, 0))
                        l_Base25 := jcast_Base(jgetf_gdObject__cGDGameLayer(l_BaseGDGameLayer25))
                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_BaseGDGameLayer25), l_BaseGDGameLayer25, l_BulletGDGameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_BaseGDGameLayer25) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20359, jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                jretv := l_result; jret := TRUE; RETURN
                            END
                            l_gameLayerArray.a[9] := l_BulletGDGameLayer
                            l_gameLayerArray.a[44] := l_BaseGDGameLayer25
                            l_result := TRUE
                        END
  END jtry_N193192;
BEGIN
                    l_result := FALSE
                    jtbrk_N193192 := FALSE; jtcont_N193192 := FALSE; jres_N193192 := NIL
                    PCALL(jres_N193192, jtry_N193192)
                    IF jres_N193192 # NIL THEN
                        jexc_N193192 := jr_excObj(jres_N193192)
            IF jisa_Exception(jexc_N193192) THEN
                            l_e := jexc_N193192
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20359), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N193192)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_49__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_49) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_49__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_49__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_49) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_50 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_50 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_50* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_50*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20460*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_50__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_50__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_50__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_50__initFields*(this: GD0SpecialAnimationConditionGDNodes_50);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20460 := jr_str("Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),")
END GD0SpecialAnimationConditionGDNodes_50__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_50__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_50
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_50 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_50__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_50__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_50) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_50__super_processStats_0__h(this)
                    GD0SpecialAnimationConditionGDNodes_50__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_50__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_50) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_50__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_50__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_50) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_BulletGDGameLayer: Object
    l_Bullet: Object
    l_e: Object
    jres_N195176: JAny
    jexc_N195176: Object
    jtbrk_N195176: BOOLEAN
    jtcont_N195176: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N195176();
  BEGIN
                        l_BulletGDGameLayer := l_gameLayerArray.a[9]
                        l_Bullet := jcast_GD0GDObjectsFactory_Bullet(jgetf_gdObject__cGDGameLayer(l_BulletGDGameLayer))
                        IF (jm_getYP_0__h__cGDGameLayer(l_BulletGDGameLayer) &lt; (-jm_Height_1__hN__cGD0GDObjectsFactory_Bullet(l_Bullet, NIL))) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N195176;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_50__super_processGDStats_1__hAO(this, l_gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>                    jtbrk_N195176 := FALSE; jtcont_N195176 := FALSE; jres_N195176 := NIL
                    PCALL(jres_N195176, jtry_N195176)
                    IF jres_N195176 # NIL THEN
                        jexc_N195176 := jr_excObj(jres_N195176)
            IF jisa_Exception(jexc_N195176) THEN
                            l_e := jexc_N195176
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20460), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N195176)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_50__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_50) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_50__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_50__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_50) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_51 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_51 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_51* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_51*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20548*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_51__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_51__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_51__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_51__initFields*(this: GD0SpecialAnimationConditionGDNodes_51);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20548 := jr_str("Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),")
END GD0SpecialAnimationConditionGDNodes_51__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_51__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_51
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_51 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_51__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_51__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_51) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_51__super_processStats_0__h(this)
                    GD0SpecialAnimationConditionGDNodes_51__super_processStatsE_0__h(this)
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_51__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_51) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_51__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_51__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_51) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_BombGDGameLayer: Object
    l_Bomb: Object
    l_e: Object
    jres_N196607: JAny
    jexc_N196607: Object
    jtbrk_N196607: BOOLEAN
    jtcont_N196607: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N196607();
  BEGIN
                        l_BombGDGameLayer := l_gameLayerArray.a[16]
                        l_Bomb := jcast_Bomb(jgetf_gdObject__cGDGameLayer(l_BombGDGameLayer))
                        IF (jm_getYP_0__h__cGDGameLayer(l_BombGDGameLayer) &gt; jm_SceneWindowHeight_0__h__cGDUtil(this.f_gdUtil)) THEN
                            jretv := TRUE; jret := TRUE; RETURN
                        END
  END jtry_N196607;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_51__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N196607 := FALSE; jtcont_N196607 := FALSE; jres_N196607 := NIL
                    PCALL(jres_N196607, jtry_N196607)
                    IF jres_N196607 # NIL THEN
                        jexc_N196607 := jr_excObj(jres_N196607)
            IF jisa_Exception(jexc_N196607) THEN
                            l_e := jexc_N196607
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20548), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N196607)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_51__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_51) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_51__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_51__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_51) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_52 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_52 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_52* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_52*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20608*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_52__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_52__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_52__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_52__initFields*(this: GD0SpecialAnimationConditionGDNodes_52);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20608 := jr_str("Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,")
END GD0SpecialAnimationConditionGDNodes_52__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_52__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_52
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_52 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_52__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_52__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_52) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_index2: INT32
    l_initialSize2: INT32
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_52__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_index2 := 0
                    WHILE (l_index2 &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) DO
                        l_initialSize2 := jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)
                        l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index2))
                        l_index := 0
                        WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                            l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20608, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    RETURN l_result
                                END
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 16, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 44, l_gameLayer)
                                l_result := TRUE
                            END
                            IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                l_index := l_index - 1
                            END
                            l_index := l_index + 1
                        END
                        IF (l_initialSize2 &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>                            l_index2 := l_index2 - 1
                        END
                        l_index2 := l_index2 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_52__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_52) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_52__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index3))
                    l_index := 0
                    WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                        l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                        l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20608, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                RETURN l_result
                            END
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 16, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 44, l_gameLayer)
                            l_result := TRUE
                        END
                        IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                            l_index := l_index - 1
                        END
                        l_index := l_index + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_52__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_52__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_52) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_52__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_52__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_52) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_BombGDGameLayerList: Object
    l_BombGDGameLayer: Object
    l_Bomb: Object
    l_BaseGDGameLayerList: Object
    l_BaseGDGameLayer25: Object
    l_Base25: Object
    l_e: Object
    jres_N200009: JAny
    jexc_N200009: Object
    jtbrk_N200009: BOOLEAN
    jtcont_N200009: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N200009();
  BEGIN
                        l_BombGDGameLayerList := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BombGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BombGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BombGDGameLayerList, 0))
                        l_Bomb := jcast_Bomb(jgetf_gdObject__cGDGameLayer(l_BombGDGameLayer))
                        l_BaseGDGameLayerList := jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BaseGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BaseGDGameLayer25 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BaseGDGameLayerList, 0))
                        l_Base25 := jcast_Base(jgetf_gdObject__cGDGameLayer(l_BaseGDGameLayer25))
                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_BaseGDGameLayer25), l_BaseGDGameLayer25, l_BombGDGameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_BaseGDGameLayer25) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20608, jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                jretv := l_result; jret := TRUE; RETURN
                            END
                            l_gameLayerArray.a[16] := l_BombGDGameLayer
                            l_gameLayerArray.a[44] := l_BaseGDGameLayer25
                            l_result := TRUE
                        END
  END jtry_N200009;
BEGIN
                    l_result := FALSE
                    jtbrk_N200009 := FALSE; jtcont_N200009 := FALSE; jres_N200009 := NIL
                    PCALL(jres_N200009, jtry_N200009)
                    IF jres_N200009 # NIL THEN
                        jexc_N200009 := jr_excObj(jres_N200009)
            IF jisa_Exception(jexc_N200009) THEN
                            l_e := jexc_N200009
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20608), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N200009)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_52__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_52) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_52__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_52__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_52) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_53 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_53 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_53* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_53*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_resources*: Object
    f_EVENT_AS_STRING_20722*: Object
    f_CONDITION_AS_STRING_20727*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_53__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_53__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_53__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_53__initFields*(this: GD0SpecialAnimationConditionGDNodes_53);
BEGIN
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_resources := GD0SpecialAnimationGDResources__s_getInstance_0__h()
    this.f_EVENT_AS_STRING_20722 := jr_str("Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable=")
    this.f_CONDITION_AS_STRING_20727 := jr_str("Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,")
END GD0SpecialAnimationConditionGDNodes_53__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_53__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_53
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_53 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_53__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_53__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_53) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_53__super_processStats_0__h(this)
                    jgetf_delay__cTimeDelayHelper(jgetf_UFOTimerTimeDelayHelper__cGD0SpecialAnimationGlobals(this.f_globals)) := ((1000 * 15))
                    IF jm_isTime_1__hJ__cTimeDelayHelper(jgetf_UFOTimerTimeDelayHelper__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_startTime__cGameTickTimeDelayHelper(this.f_gameTickTimeDelayHelper)) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_53__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_53) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_53__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_53__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_53) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N202226: JAny
    jexc_N202226: Object
    jtbrk_N202226: BOOLEAN
    jtcont_N202226: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N202226();
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_53__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N202226;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_53__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N202226 := FALSE; jtcont_N202226 := FALSE; jres_N202226 := NIL
                    PCALL(jres_N202226, jtry_N202226)
                    IF jres_N202226 # NIL THEN
                        jexc_N202226 := jr_excObj(jres_N202226)
            IF jisa_Exception(jexc_N202226) THEN
                            l_e := jexc_N202226
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20727), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N202226)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_53__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_53) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_53__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_53__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_53) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_54 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_54 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_54* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_54*: Object
    f_groupLayerManagerListener*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20749*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_54__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_54__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_54__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_54__initFields*(this: GD0SpecialAnimationConditionGDNodes_54);
BEGIN
    this.f_groupLayerManagerListener := GroupLayerManagerListener__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20749 := jr_str("Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,")
END GD0SpecialAnimationConditionGDNodes_54__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_54__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_54
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_54 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_54__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_54__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_54) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_54__super_processStats_0__h(this)
                    l_result := GD0SpecialAnimationConditionGDNodes_54__u_processC_0__h(this)
                    GD0SpecialAnimationConditionGDNodes_54__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_54__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_54) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_54__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_54__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_54) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N203526: JAny
    jexc_N203526: Object
    jtbrk_N203526: BOOLEAN
    jtcont_N203526: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N203526();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_54__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N203526;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_54__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N203526 := FALSE; jtcont_N203526 := FALSE; jres_N203526 := NIL
                    PCALL(jres_N203526, jtry_N203526)
                    IF jres_N203526 # NIL THEN
                        jexc_N203526 := jr_excObj(jres_N203526)
            IF jisa_Exception(jexc_N203526) THEN
                            l_e := jexc_N203526
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20749), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N203526)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_54) m_processC_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
BEGIN
                    l_size := jm_getGroupSize_1__hO__cGroupLayerManagerListener(this.f_groupLayerManagerListener, jgetf_UFOGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals))
                    IF (l_size &lt; 1) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
    RETURN FALSE
END m_processC_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_54__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_54) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_54__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_54__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_54) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_55 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_55 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_55* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_55*: Object
    f_CONDITION_AS_STRING_20833*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_55__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_55__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_55__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_55__initFields*(this: GD0SpecialAnimationConditionGDNodes_55);
BEGIN
    this.f_CONDITION_AS_STRING_20833 := jr_str("Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,")
END GD0SpecialAnimationConditionGDNodes_55__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_55__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_55
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_55 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_55__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_55__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_55) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_55__super_processStats_0__h(this)
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_55__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_55) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_55__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_55__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_55) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N204760: JAny
    jexc_N204760: Object
    jtbrk_N204760: BOOLEAN
    jtcont_N204760: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N204760();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_55__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N204760;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_55__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N204760 := FALSE; jtcont_N204760 := FALSE; jres_N204760 := NIL
                    PCALL(jres_N204760, jtry_N204760)
                    IF jres_N204760 # NIL THEN
                        jexc_N204760 := jr_excObj(jres_N204760)
            IF jisa_Exception(jexc_N204760) THEN
                            l_e := jexc_N204760
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20833), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N204760)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_55__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_55) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_55__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_55__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_55) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_56 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_56 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_56* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_56*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_20882*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_56__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_56__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_56__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_56__initFields*(this: GD0SpecialAnimationConditionGDNodes_56);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_20882 := jr_str("Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,")
END GD0SpecialAnimationConditionGDNodes_56__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_56__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_56
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_56 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_56__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_56__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_56) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_index2: INT32
    l_initialSize2: INT32
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_56__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_index2 := 0
                    WHILE (l_index2 &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) DO
                        l_initialSize2 := jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)
                        l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index2))
                        l_index := 0
                        WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                            l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20882, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    RETURN l_result
                                END
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 15, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 34, l_gameLayer)
                                l_result := TRUE
                            END
                            IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                l_index := l_index - 1
                            END
                            l_index := l_index + 1
                        END
                        IF (l_initialSize2 &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) THEN
                            l_index2 := l_index2 - 1
                        END
                        l_index2 := l_index2 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_56__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_56) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_56__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index3))
                    l_index := 0
                    WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                        l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                        l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20882, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                RETURN l_result
                            END
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 15, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 34, l_gameLayer)
                            l_result := TRUE
                        END
                        IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                            l_index := l_index - 1
                        END
                        l_index := l_index + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_56__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_56__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_56) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_56__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_56__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_56) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_BulletGDGameLayerList: Object
    l_BulletGDGameLayer25: Object
    l_Bullet25: Object
    l_UFOGDGameLayerList: Object
    l_UFOGDGameLayer: Object
    l_UFO: Object
    l_e: Object
    jres_N207982: JAny
    jexc_N207982: Object
    jtbrk_N207982: BOOLEAN
    jtcont_N207982: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N207982();
  BEGIN
                        l_BulletGDGameLayerList := jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BulletGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BulletGDGameLayer25 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BulletGDGameLayerList, 0))
                        l_Bullet25 := jcast_GD0GDObjectsFactory_Bullet(jgetf_gdObject__cGDGameLayer(l_BulletGDGameLayer25))
                        l_UFOGDGameLayerList := jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_UFOGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_UFOGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_UFOGDGameLayerList, 0))
                        l_UFO := jcast_UFO(jgetf_gdObject__cGDGameLayer(l_UFOGDGameLayer))
                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_BulletGDGameLayer25), l_BulletGDGameLayer25, l_UFOGDGameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_BulletGDGameLayer25) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_20882, jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                jretv := l_result; jret := TRUE; RETURN
                            END
                            l_gameLayerArray.a[15] := l_UFOGDGameLayer
                            l_gameLayerArray.a[34] := l_BulletGDGameLayer25
                            l_result := TRUE
                        END
  END jtry_N207982;
BEGIN
                    l_result := FALSE
                    jtbrk_N207982 := FALSE; jtcont_N207982 := FALSE; jres_N207982 := NIL
                    PCALL(jres_N207982, jtry_N207982)
                    IF jres_N207982 # NIL THEN
                        jexc_N207982 := jr_excObj(jres_N207982)
            IF jisa_Exception(jexc_N207982) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>                            l_e := jexc_N207982
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_20882), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N207982)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_56__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_56) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_56__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_56__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_56) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_57 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_57 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_57* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_57*: Object
    f_groupLayerManagerListener*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_21019*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_57__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_57__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_57__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_57__initFields*(this: GD0SpecialAnimationConditionGDNodes_57);
BEGIN
    this.f_groupLayerManagerListener := GroupLayerManagerListener__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_21019 := jr_str("Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,")
END GD0SpecialAnimationConditionGDNodes_57__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_57__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_57
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_57 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_57__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_57__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_57) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_57__super_processStats_0__h(this)
                    l_result := GD0SpecialAnimationConditionGDNodes_57__u_processC_0__h(this)
                    GD0SpecialAnimationConditionGDNodes_57__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_57__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_57) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_57__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_57__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_57) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N210007: JAny
    jexc_N210007: Object
    jtbrk_N210007: BOOLEAN
    jtcont_N210007: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N210007();
  BEGIN
                        jretv := GD0SpecialAnimationConditionGDNodes_57__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N210007;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_57__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N210007 := FALSE; jtcont_N210007 := FALSE; jres_N210007 := NIL
                    PCALL(jres_N210007, jtry_N210007)
                    IF jres_N210007 # NIL THEN
                        jexc_N210007 := jr_excObj(jres_N210007)
            IF jisa_Exception(jexc_N210007) THEN
                            l_e := jexc_N210007
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_21019), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N210007)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_57) m_processC_0__p_rZ*(): BOOLEAN;
  VAR
    l_size: INT32
BEGIN
                    l_size := jm_getGroupSize_1__hO__cGroupLayerManagerListener(this.f_groupLayerManagerListener, jgetf_EnemyGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals))
                    IF (l_size = 0) THEN
                        RETURN TRUE
                    ELSE
                        RETURN FALSE
                    END
    RETURN FALSE
END m_processC_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_57__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_57) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_57__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_57__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_57) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_58 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_58 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_58* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_58*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_21177*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_58__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_58__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_58__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_58__initFields*(this: GD0SpecialAnimationConditionGDNodes_58);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_21177 := jr_str("Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters=")
END GD0SpecialAnimationConditionGDNodes_58__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_58__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_58
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_58 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_58__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_58__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_58) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
BEGIN
                    GD0SpecialAnimationConditionGDNodes_58__super_processStats_0__h(this)
                    l_result := FALSE
                    IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21179__cGDGameGlobals(this.f_gameGlobals))) THEN
                        l_result := TRUE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_58__u_processSub_0__h(this)
                        RETURN l_result
                    END
                    IF jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21198__cGDGameGlobals(this.f_gameGlobals))) THEN
                        l_result := TRUE
                    END
                    IF l_result THEN
                        GD0SpecialAnimationConditionGDNodes_58__u_processSub_0__h(this)
                        RETURN l_result
                    END
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_58__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_58) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_58__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21179__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                        GD0SpecialAnimationConditionGDNodes_58__u_processMotionSub_2__hOO(this, l_motionGestureEvent, l_lastMotionGestureInput)
                        RETURN TRUE
                    END
                    IF jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21198__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput) THEN
                        GD0SpecialAnimationConditionGDNodes_58__u_processMotionSub_2__hOO(this, l_motionGestureEvent, l_lastMotionGestureInput)
                        RETURN TRUE
                    END
                    RETURN FALSE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_58) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_58__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21179__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>                        GD0SpecialAnimationConditionGDNodes_58__u_processArraySub_1__hAO(this, l_gameLayerArray)
                        RETURN TRUE
                    END
                    IF jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21198__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray) THEN
                        GD0SpecialAnimationConditionGDNodes_58__u_processArraySub_1__hAO(this, l_gameLayerArray)
                        RETURN TRUE
                    END
                    RETURN FALSE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_58) m_processSub_0__p_rV*();
BEGIN
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21224__cGDGameGlobals(this.f_gameGlobals)))
END m_processSub_0__p_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_58__m_processMotionSub_2__pOO_rV MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_58) m_processMotionSub_2__pOO_rV*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object);
BEGIN
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21224__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
END m_processMotionSub_2__pOO_rV;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_58) m_processArraySub_1__pAO_rV*(l_gameLayerArray: JObjArray);
BEGIN
                    jm_processGD_1__hAO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21224__cGDGameGlobals(this.f_gameGlobals)), l_gameLayerArray)
END m_processArraySub_1__pAO_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_58__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_58) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_58__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_58__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_58) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_59 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_59 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_59* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_59*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_21179*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_59__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_59__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_59__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_59__initFields*(this: GD0SpecialAnimationConditionGDNodes_59);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_21179 := jr_str("Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,")
END GD0SpecialAnimationConditionGDNodes_59__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_59__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_59
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_59 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_59__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_59__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_59) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_EnemySize3: INT32
    l_gdGameLayerList: Object
    l_index2: INT32
    l_initialSize2: INT32
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
    l_EnemyIndex3: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_59__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_EnemySize3 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
                    l_EnemyIndex3 := 0
                    WHILE (l_EnemyIndex3 &lt; l_EnemySize3) DO
                        l_gdGameLayerList := (jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_EnemyIndex3)))
                        l_index2 := 0
                        WHILE (l_index2 &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) DO
                            l_initialSize2 := jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)
                            l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index2))
                            l_index := 0
                            WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                                l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                                l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                                IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                    IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_21179, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                        RETURN l_result
                                    END
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 7, l_gameLayer2)
                                    jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 25, l_gameLayer)
                                    l_result := TRUE
                                END
                                IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                    l_index := l_index - 1
                                END
                                l_index := l_index + 1
                            END
                            IF (l_initialSize2 &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) THEN
                                l_index2 := l_index2 - 1
                            END
                            l_index2 := l_index2 + 1
                        END
                        l_EnemyIndex3 := l_EnemyIndex3 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_59__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_59) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_EnemySize3: INT32
    l_gdGameLayerList: Object
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
    l_EnemyIndex3: INT32
BEGIN
                    GD0SpecialAnimationConditionGDNodes_59__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_EnemySize3 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
                    l_EnemyIndex3 := 0
                    WHILE (l_EnemyIndex3 &lt; l_EnemySize3) DO
                        l_gdGameLayerList := (jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_EnemyIndex3)))
                        l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index3))
                        l_index := 0
                        WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                            l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_21179, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    RETURN l_result
                                END
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 7, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 25, l_gameLayer)
                                l_result := TRUE
                            END
                            IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                l_index := l_index - 1
                            END
                            l_index := l_index + 1
                        END
                        l_EnemyIndex3 := l_EnemyIndex3 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_59__super_processStatsE_0__h(this)
                    RETURN l_result
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_59__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_59) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_59__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_59__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_59) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_ShipGDGameLayerList: Object
    l_ShipGDGameLayer: Object
    l_Ship_j1: Object
    l_sizeG25: INT32
    l_EnemyGDGameLayerList25: Object
    l_EnemyGDGameLayer25: Object
    l_Enemy25: Object
    l_indexG25: INT32
    l_e: Object
    jres_N215985: JAny
    jexc_N215985: Object
    jtbrk_N215985: BOOLEAN
    jtcont_N215985: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N215985();
  BEGIN
                        l_ShipGDGameLayerList := jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_ShipGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_ShipGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_ShipGDGameLayerList, 0))
                        l_Ship_j1 := jcast_Ship(jgetf_gdObject__cGDGameLayer(l_ShipGDGameLayer))
                        l_sizeG25 := jm_size_0__h__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals))
                        l_indexG25 := 0
                        WHILE (l_indexG25 &lt; l_sizeG25) DO
                            l_EnemyGDGameLayerList25 := jcast_BasicArrayList(jm_get_1__hI__cBasicArrayList(jgetf_EnemyGDGameLayerListOfList__cGD0SpecialAnimationGlobals(this.f_globals), l_indexG25))
                            IF (jm_size_0__h__cBasicArrayList(l_EnemyGDGameLayerList25) = 0) THEN
                                jretv := FALSE; jret := TRUE; RETURN
                            END
                            l_EnemyGDGameLayer25 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_EnemyGDGameLayerList25, 0))
                            l_Enemy25 := jcast_GD0GDObjectsFactory_Enemy(jgetf_gdObject__cGDGameLayer(l_EnemyGDGameLayer25))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_EnemyGDGameLayer25), l_EnemyGDGameLayer25, l_ShipGDGameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_EnemyGDGameLayer25) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_21179, jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    jretv := l_result; jret := TRUE; RETURN
                                END
                                l_gameLayerArray.a[7] := l_ShipGDGameLayer
                                l_gameLayerArray.a[25] := l_EnemyGDGameLayer25
                                l_result := TRUE
                            END
                            l_indexG25 := l_indexG25 + 1
                        END
  END jtry_N215985;
BEGIN
                    l_result := FALSE
                    jtbrk_N215985 := FALSE; jtcont_N215985 := FALSE; jres_N215985 := NIL
                    PCALL(jres_N215985, jtry_N215985)
                    IF jres_N215985 # NIL THEN
                        jexc_N215985 := jr_excObj(jres_N215985)
            IF jisa_Exception(jexc_N215985) THEN
                            l_e := jexc_N215985
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_21179), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N215985)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_59__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_59) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_59__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_59__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_59) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD0SpecialAnimationConditionGDNodes_60 extends GDNode*)
(*jouter GD0SpecialAnimationConditionGDNodes_60 GD0SpecialAnimationConditionGDNodes inner*)
TYPE
  GD0SpecialAnimationConditionGDNodes_60* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationConditionGDNodes_60*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_21198*: Object
  END
VAR
  GD0SpecialAnimationConditionGDNodes_60__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationConditionGDNodes_60__clinit*(); BEGIN END GD0SpecialAnimationConditionGDNodes_60__clinit;
PROCEDURE GD0SpecialAnimationConditionGDNodes_60__initFields*(this: GD0SpecialAnimationConditionGDNodes_60);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_21198 := jr_str("Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,")
END GD0SpecialAnimationConditionGDNodes_60__initFields;
PROCEDURE GD0SpecialAnimationConditionGDNodes_60__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationConditionGDNodes_60
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationConditionGDNodes_60 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationConditionGDNodes_60__initFields(this)
    RETURN this
END GD0SpecialAnimationConditionGDNodes_60__anew;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_60) m_process_0__p_rZ*(): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_index2: INT32
    l_initialSize2: INT32
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_60__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_index2 := 0
                    WHILE (l_index2 &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) DO
                        l_initialSize2 := jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)
                        l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index2))
                        l_index := 0
                        WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                            l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
                            IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                                IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_21198, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                    RETURN l_result
                                END
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 7, l_gameLayer2)
                                jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 41, l_gameLayer)
                                l_result := TRUE
                            END
                            IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                                l_index := l_index - 1
                            END
                            l_index := l_index + 1
                        END
                        IF (l_initialSize2 &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList2)) THEN
                            l_index2 := l_index2 - 1
                        END
                        l_index2 := l_index2 + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_60__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_process_0__p_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_60) m_processIndex_1__pI_rZ*(l_index3: INT32): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_gdGameLayerList2: Object
    l_gdGameLayerList: Object
    l_gameLayer2: Object
    l_index: INT32
    l_initialSize: INT32
    l_gameLayer: Object
BEGIN
                    GD0SpecialAnimationConditionGDNodes_60__super_processStats_0__h(this)
                    l_result := FALSE
                    l_gdGameLayerList2 := jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gdGameLayerList := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                    l_gameLayer2 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList2, l_index3))
                    l_index := 0
                    WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) DO
                        l_initialSize := jm_size_0__h__cBasicArrayList(l_gdGameLayerList)
                        l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_gdGameLayerList, l_index))
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_gameLayer2), l_gameLayer2, l_gameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_gameLayer2) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_21198, jr_str(" Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                RETURN l_result
                            END
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 0, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 1, l_gameLayer)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 7, l_gameLayer2)
                            jr_asetObjArray(jgetf_tempGameLayerArray__cGDGameGlobals(this.f_gameGlobals), 41, l_gameLayer)
                            l_result := TRUE
                        END
                        IF (l_initialSize &gt; jm_size_0__h__cBasicArrayList(l_gdGameLayerList)) THEN
                            l_index := l_index - 1
                        END
                        l_index := l_index + 1
                    END
                    GD0SpecialAnimationConditionGDNodes_60__super_processStatsE_0__h(this)
                    RETURN l_result
    RETURN FALSE
END m_processIndex_1__pI_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_60__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_60) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD0SpecialAnimationConditionGDNodes_60__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD0SpecialAnimationConditionGDNodes_60__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_60) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_result: BOOLEAN
    l_ShipGDGameLayerList: Object
    l_ShipGDGameLayer: Object
    l_Ship_j1: Object
    l_BombGDGameLayerList: Object
    l_BombGDGameLayer25: Object
    l_Bomb25: Object
    l_e: Object
    jres_N220094: JAny
    jexc_N220094: Object
    jtbrk_N220094: BOOLEAN
    jtcont_N220094: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N220094();
  BEGIN
                        l_ShipGDGameLayerList := jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_ShipGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_ShipGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_ShipGDGameLayerList, 0))
                        l_Ship_j1 := jcast_Ship(jgetf_gdObject__cGDGameLayer(l_ShipGDGameLayer))
                        l_BombGDGameLayerList := jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)
                        IF (jm_size_0__h__cBasicArrayList(l_BombGDGameLayerList) = 0) THEN
                            jretv := FALSE; jret := TRUE; RETURN
                        END
                        l_BombGDGameLayer25 := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_BombGDGameLayerList, 0))
                        l_Bomb25 := jcast_Bomb(jgetf_gdObject__cGDGameLayer(l_BombGDGameLayer25))
                        IF jm_isCollision_2__hOO__cCollidableBaseBehavior(jm_getCollidableInferface_0__h__cGDGameLayer(l_BombGDGameLayer25), l_BombGDGameLayer25, l_ShipGDGameLayer) THEN
                            IF jm_isDestroyed_0__h__cGDGameLayer(l_BombGDGameLayer25) THEN
                                jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_concat(this.f_CONDITION_AS_STRING_21198, jr_str(" GD Collision not allowed is already destroyed")), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                                jretv := l_result; jret := TRUE; RETURN
                            END
                            l_gameLayerArray.a[7] := l_ShipGDGameLayer
                            l_gameLayerArray.a[41] := l_BombGDGameLayer25
                            l_result := TRUE
                        END
  END jtry_N220094;
BEGIN
                    l_result := FALSE
                    jtbrk_N220094 := FALSE; jtcont_N220094 := FALSE; jres_N220094 := NIL
                    PCALL(jres_N220094, jtry_N220094)
                    IF jres_N220094 # NIL THEN
                        jexc_N220094 := jr_excObj(jres_N220094)
            IF jisa_Exception(jexc_N220094) THEN
                            l_e := jexc_N220094
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_21198), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N220094)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN l_result
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD0SpecialAnimationConditionGDNodes_60__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_60) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD0SpecialAnimationConditionGDNodes_60__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD0SpecialAnimationConditionGDNodes_60__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationConditionGDNodes_60) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationConditionGDNodes extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationConditionGDNodes* = POINTER TO RECORD (SpecialAnimation)
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_stringUtil*: Object
    f_EMPTY_STRING*: Object
    f_touchScreenFactory*: Object
    f_touchMotionGestureFactory*: Object
    f_rectangleCollisionUtil*: Object
    f_smallIntegerSingletonFactory*: Object
    f_groupLayerManagerListener*: Object
    f_gameGlobalsFactory*: Object
    f_gdNodes*: Object
    f_objectStrings*: Object
    f_gdNodeStatsFactory*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
    f_imageResources*: Object
    f_resources*: Object
  END
VAR
  GD1SpecialAnimationConditionGDNodes__sinit: BOOLEAN
  GD1SpecialAnimationConditionGDNodes__sv_instance*: Object
PROCEDURE GD1SpecialAnimationConditionGDNodes__sget_instance*(): Object; BEGIN GD1SpecialAnimationConditionGDNodes__clinit(); RETURN GD1SpecialAnimationConditionGDNodes__sv_instance END GD1SpecialAnimationConditionGDNodes__sget_instance;
PROCEDURE GD1SpecialAnimationConditionGDNodes__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationConditionGDNodes__clinit(); GD1SpecialAnimationConditionGDNodes__sv_instance := v; RETURN v END GD1SpecialAnimationConditionGDNodes__sset_instance;
PROCEDURE GD1SpecialAnimationConditionGDNodes__clinit*();
BEGIN
    IF GD1SpecialAnimationConditionGDNodes__sinit THEN RETURN END
    GD1SpecialAnimationConditionGDNodes__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationConditionGDNodes__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationConditionGDNodes__clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes__initFields*(this: GD1SpecialAnimationConditionGDNodes);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_EMPTY_STRING := jgetf_EMPTY_STRING__cStringUtil(this.f_stringUtil)
    this.f_touchScreenFactory := TouchScreenFactory__s_getInstance_0__h()
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_groupLayerManagerListener := GroupLayerManagerListener__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_gdNodes := jm_getOrCreateInstance_1__hI__cGDNodeUtil(GDNodeUtil__s_getInstance_0__h(), 1)
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
    this.f_imageResources := GD1SpecialAnimationImageResources__s_getInstance_0__h()
    this.f_resources := GD1SpecialAnimationGDResources__s_getInstance_0__h()
END GD1SpecialAnimationConditionGDNodes__initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationConditionGDNodes__clinit()
        IF (GD1SpecialAnimationConditionGDNodes__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationConditionGDNodes__sget_instance() := GD1SpecialAnimationConditionGDNodes__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationConditionGDNodes(GD1SpecialAnimationConditionGDNodes__sget_instance())
    RETURN NIL
END GD1SpecialAnimationConditionGDNodes__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationConditionGDNodes__init_0__p*(this: GD1SpecialAnimationConditionGDNodes);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_NODE_22255: Object
    l_NODE_22392: Object
    l_NODE_22429: Object
    l_e: Object
    jres_N109895: JAny
    jexc_N109895: Object
    jtbrk_N109895: BOOLEAN
    jtcont_N109895: BOOLEAN
  PROCEDURE jtry_N109895();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            l_NODE_22255 := GD1SpecialAnimationConditionGDNodes_1__anew(this, 22255)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22255__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22255")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22255__cGDGameGlobals(this.f_gameGlobals), l_NODE_22255)
            l_NODE_22392 := GD1SpecialAnimationConditionGDNodes_2__anew(this, 22392)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22392__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22392")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22392__cGDGameGlobals(this.f_gameGlobals), l_NODE_22392)
            l_NODE_22429 := GD1SpecialAnimationConditionGDNodes_3__anew(this, 22429)
            IF (jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22429__cGDGameGlobals(this.f_gameGlobals)) # NIL) THEN
                jr_throw(RuntimeException__new_1__hT(jr_str("22429")))
            END
            jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22429__cGDGameGlobals(this.f_gameGlobals), l_NODE_22429)
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
  END jtry_N109895;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationConditionGDNodes__initFields(this)
        jtbrk_N109895 := FALSE; jtcont_N109895 := FALSE; jres_N109895 := NIL
        PCALL(jres_N109895, jtry_N109895)
        IF jres_N109895 # NIL THEN
            jexc_N109895 := jr_excObj(jres_N109895)
            IF jisa_Exception(jexc_N109895) THEN
                l_e := jexc_N109895
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N109895)
            END
        END
END GD1SpecialAnimationConditionGDNodes__init_0__p;
PROCEDURE GD1SpecialAnimationConditionGDNodes__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes
BEGIN
    GD1SpecialAnimationConditionGDNodes__clinit()
    NEW(this)
    GD1SpecialAnimationConditionGDNodes__init_0__p(this)
    RETURN this
END GD1SpecialAnimationConditionGDNodes__new_0__p;

(*jclass GD1SpecialAnimationConditionGDNodes_1 extends GDNode*)
(*jouter GD1SpecialAnimationConditionGDNodes_1 GD1SpecialAnimationConditionGDNodes inner*)
TYPE
  GD1SpecialAnimationConditionGDNodes_1* = POINTER TO RECORD (GDNode)
    f_jouter_GD1SpecialAnimationConditionGDNodes_1*: Object
    f_gameGlobalsFactory*: Object
    f_CONDITION_AS_STRING_22255*: Object
  END
VAR
  GD1SpecialAnimationConditionGDNodes_1__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationConditionGDNodes_1__clinit*(); BEGIN END GD1SpecialAnimationConditionGDNodes_1__clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes_1__initFields*(this: GD1SpecialAnimationConditionGDNodes_1);
BEGIN
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_22255 := jr_str("Condition nodeId=N87791 - 22255 type=DepartScene parameters=,")
END GD1SpecialAnimationConditionGDNodes_1__initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes_1__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes_1
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationConditionGDNodes_1 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD1SpecialAnimationConditionGDNodes_1__initFields(this)
    RETURN this
END GD1SpecialAnimationConditionGDNodes_1__anew;
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_1) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes_1__super_processStats_0__h(this)
                    IF jgetf_newCanvas__cGameGlobalsFactory(this.f_gameGlobalsFactory) THEN
                        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, this.f_CONDITION_AS_STRING_22255, this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                        RETURN TRUE
                    END
                    RETURN FALSE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_1__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_1) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes_1__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD1SpecialAnimationConditionGDNodes_1__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_1) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N110604: JAny
    jexc_N110604: Object
    jtbrk_N110604: BOOLEAN
    jtcont_N110604: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N110604();
  BEGIN
                        jretv := GD1SpecialAnimationConditionGDNodes_1__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N110604;
BEGIN
                    GD1SpecialAnimationConditionGDNodes_1__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N110604 := FALSE; jtcont_N110604 := FALSE; jres_N110604 := NIL
                    PCALL(jres_N110604, jtry_N110604)
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>                    IF jres_N110604 # NIL THEN
                        jexc_N110604 := jr_excObj(jres_N110604)
            IF jisa_Exception(jexc_N110604) THEN
                            l_e := jexc_N110604
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_22255), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N110604)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_1__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_1) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD1SpecialAnimationConditionGDNodes_1__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD1SpecialAnimationConditionGDNodes_1__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_1) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD1SpecialAnimationConditionGDNodes_2 extends GDNode*)
(*jouter GD1SpecialAnimationConditionGDNodes_2 GD1SpecialAnimationConditionGDNodes inner*)
TYPE
  GD1SpecialAnimationConditionGDNodes_2* = POINTER TO RECORD (GDNode)
    f_jouter_GD1SpecialAnimationConditionGDNodes_2*: Object
    f_touchMotionGestureFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_22392*: Object
    f_released*: BOOLEAN
  END
VAR
  GD1SpecialAnimationConditionGDNodes_2__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationConditionGDNodes_2__clinit*(); BEGIN END GD1SpecialAnimationConditionGDNodes_2__clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes_2__initFields*(this: GD1SpecialAnimationConditionGDNodes_2);
BEGIN
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_22392 := jr_str("Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,")
    this.f_released := TRUE
END GD1SpecialAnimationConditionGDNodes_2__initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes_2__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes_2
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationConditionGDNodes_2 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD1SpecialAnimationConditionGDNodes_2__initFields(this)
    RETURN this
END GD1SpecialAnimationConditionGDNodes_2__anew;
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_2) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes_2__super_processStats_0__h(this)
                    jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22406__cGDGameGlobals(this.f_gameGlobals)))
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_2__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_2) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes_2__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    IF (jm_getMotionGesture_0__h__cMotionGestureEvent(l_motionGestureEvent) = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                        this.f_released := TRUE
                        RETURN FALSE
                    END
                    IF (jm_getMotionGesture_0__h__cMotionGestureEvent(l_motionGestureEvent) = jgetf_PRESSED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                        this.f_released := FALSE
                    END
                    IF this.f_released THEN
                        RETURN FALSE
                    END
                    jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22406__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
                    RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_2) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes_2__u_processReleasedStats_0__h(this)
                    jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22406__cGDGameGlobals(this.f_gameGlobals)))
                    RETURN TRUE
    RETURN FALSE
END m_processReleased_0__p_rZ;
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_2) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N112279: JAny
    jexc_N112279: Object
    jtbrk_N112279: BOOLEAN
    jtcont_N112279: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N112279();
  BEGIN
                        jretv := GD1SpecialAnimationConditionGDNodes_2__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N112279;
BEGIN
                    jtbrk_N112279 := FALSE; jtcont_N112279 := FALSE; jres_N112279 := NIL
                    PCALL(jres_N112279, jtry_N112279)
                    IF jres_N112279 # NIL THEN
                        jexc_N112279 := jr_excObj(jres_N112279)
            IF jisa_Exception(jexc_N112279) THEN
                            l_e := jexc_N112279
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_22392), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N112279)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_2__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_2) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD1SpecialAnimationConditionGDNodes_2__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD1SpecialAnimationConditionGDNodes_2__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_2) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD1SpecialAnimationConditionGDNodes_3 extends GDNode*)
(*jouter GD1SpecialAnimationConditionGDNodes_3 GD1SpecialAnimationConditionGDNodes inner*)
TYPE
  GD1SpecialAnimationConditionGDNodes_3* = POINTER TO RECORD (GDNode)
    f_jouter_GD1SpecialAnimationConditionGDNodes_3*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_CONDITION_AS_STRING_22429*: Object
  END
VAR
  GD1SpecialAnimationConditionGDNodes_3__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationConditionGDNodes_3__clinit*(); BEGIN END GD1SpecialAnimationConditionGDNodes_3__clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes_3__initFields*(this: GD1SpecialAnimationConditionGDNodes_3);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_CONDITION_AS_STRING_22429 := jr_str("Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,")
END GD1SpecialAnimationConditionGDNodes_3__initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes_3__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes_3
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationConditionGDNodes_3 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD1SpecialAnimationConditionGDNodes_3__initFields(this)
    RETURN this
END GD1SpecialAnimationConditionGDNodes_3__anew;
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_3) m_process_0__p_rZ*(): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes_3__super_processStats_0__h(this)
                    jm_putF_3__hTOT__cLogUtil(this.f_logUtil, this.f_CONDITION_AS_STRING_22429, this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
                    jr_asetObjArray(jgetf_anyKeyProcessorArray__cGD1SpecialAnimationGlobals(this.f_globals), 0, GD1SpecialAnimationConditionGDNodes_4__anew(this))
                    jr_asetObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22429__cGDGameGlobals(this.f_gameGlobals), GDNode__new_1__hI(22429))
                    RETURN TRUE
    RETURN FALSE
END m_process_0__p_rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_3__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_3) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                    GD1SpecialAnimationConditionGDNodes_3__super_processMotionStats_1__hO(this, l_motionGestureEvent)
                    RETURN GD1SpecialAnimationConditionGDNodes_3__u_process_0__h(this)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_3) m_processGD_1__pAO_rZ*(l_gameLayerArray: JObjArray): BOOLEAN;
  VAR
    l_e: Object
    jres_N114181: JAny
    jexc_N114181: Object
    jtbrk_N114181: BOOLEAN
    jtcont_N114181: BOOLEAN
    jret: BOOLEAN
    jretv: BOOLEAN
  PROCEDURE jtry_N114181();
  BEGIN
                        jretv := GD1SpecialAnimationConditionGDNodes_3__u_process_0__h(this); jret := TRUE; RETURN
  END jtry_N114181;
BEGIN
                    GD1SpecialAnimationConditionGDNodes_3__super_processGDStats_1__hAO(this, l_gameLayerArray)
                    jtbrk_N114181 := FALSE; jtcont_N114181 := FALSE; jres_N114181 := NIL
                    PCALL(jres_N114181, jtry_N114181)
                    IF jres_N114181 # NIL THEN
                        jexc_N114181 := jr_excObj(jres_N114181)
            IF jisa_Exception(jexc_N114181) THEN
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>                            l_e := jexc_N114181
                        jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), this.f_CONDITION_AS_STRING_22429), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                            RAISE(jres_N114181)
                        END
                    END
                    IF jret THEN RETURN jretv END
                    RETURN TRUE
    RETURN FALSE
END m_processGD_1__pAO_rZ;
(*jparams GD1SpecialAnimationConditionGDNodes_3__m_processGDGameLayer_3__pOII_rV GDGameLayer,_,_*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_3) m_processGDGameLayer_3__pOII_rV*(l_gameLayer: Object; l_x: INT32; l_y: INT32);
  VAR
    l_gdObject: Object
BEGIN
                    l_gdObject := jgetf_gdObject__cGDGameLayer(l_gameLayer)
                    GD1SpecialAnimationConditionGDNodes_3__u_processGDObject_3__hOII(this, l_gdObject, l_x, l_y)
END m_processGDGameLayer_3__pOII_rV;
(*jparams GD1SpecialAnimationConditionGDNodes_3__m_processGDObject_3__pOII_rV GDObject,_,_*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_3) m_processGDObject_3__pOII_rV*(l_gdObject: Object; l_x: INT32; l_y: INT32);
BEGIN
                    jr_throw(RuntimeException__new_0__h())
END m_processGDObject_3__pOII_rV;

(*jclass GD1SpecialAnimationConditionGDNodes_4 extends GDRGameInputProcessor*)
(*jouter GD1SpecialAnimationConditionGDNodes_4 GD1SpecialAnimationConditionGDNodes_3 inner*)
TYPE
  GD1SpecialAnimationConditionGDNodes_4* = POINTER TO RECORD (GDRGameInputProcessor)
    f_jouter_GD1SpecialAnimationConditionGDNodes_4*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
  END
VAR
  GD1SpecialAnimationConditionGDNodes_4__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationConditionGDNodes_4__clinit*(); BEGIN END GD1SpecialAnimationConditionGDNodes_4__clinit;
PROCEDURE GD1SpecialAnimationConditionGDNodes_4__initFields*(this: GD1SpecialAnimationConditionGDNodes_4);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
END GD1SpecialAnimationConditionGDNodes_4__initFields;
PROCEDURE GD1SpecialAnimationConditionGDNodes_4__anew*(l_jouter: Object): Object;
  VAR this: GD1SpecialAnimationConditionGDNodes_4
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationConditionGDNodes_4 := l_jouter
    GDRGameInputProcessor__init_0__h(this)
    GD1SpecialAnimationConditionGDNodes_4__initFields(this)
    RETURN this
END GD1SpecialAnimationConditionGDNodes_4__anew;
(*jparams GD1SpecialAnimationConditionGDNodes_4__m_process_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_4) m_process_2__pOO_rV*(l_allbinaryLayerManager: Object; l_keyAsInteger: Object);
BEGIN
                            jm_process_2__hOO(this.f_releasedGameInputProcessor, l_allbinaryLayerManager, l_keyAsInteger)
                            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22440__cGDGameGlobals(this.f_gameGlobals)))
END m_process_2__pOO_rV;
(*jparams GD1SpecialAnimationConditionGDNodes_4__m_processReleased_2__pOO_rV AllBinaryLayerManager,Integer*)
PROCEDURE (this: GD1SpecialAnimationConditionGDNodes_4) m_processReleased_2__pOO_rV*(l_allbinaryLayerManager: Object; l_keyAsInteger: Object);
BEGIN
                            jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22440__cGDGameGlobals(this.f_gameGlobals)))
                            jm_processReleased_2__hOO(this.f_releasedGameInputProcessor, l_allbinaryLayerManager, l_keyAsInteger)
END m_processReleased_2__pOO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
