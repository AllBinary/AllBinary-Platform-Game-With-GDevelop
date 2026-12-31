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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationBuilder extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationBuilder* = POINTER TO RECORD (SpecialAnimation)
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_pointFactory*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameGlobalsFactory*: Object
    f_objectStrings*: Object
    f_gdNodeStatsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdGlobalsObjectsFactory*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0SpecialAnimationBuilder__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationBuilder__clinit*();
BEGIN
    IF GD0SpecialAnimationBuilder__sinit THEN RETURN END
    GD0SpecialAnimationBuilder__sinit := TRUE
    SpecialAnimation__clinit()
END GD0SpecialAnimationBuilder__clinit;
PROCEDURE GD0SpecialAnimationBuilder__initFields*(this: GD0SpecialAnimationBuilder);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdGlobalsObjectsFactory := GDGlobalsGDObjectsFactory__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0SpecialAnimationBuilder__initFields;
PROCEDURE (this: GD0SpecialAnimationBuilder) m_createSpecialAnimationImageResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N110814: JAny
    jexc_N110814: Object
    jtbrk_N110814: BOOLEAN
    jtcont_N110814: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N110814();
  BEGIN
            jretv := GD0SpecialAnimationImageResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N110814;
BEGIN
        jtbrk_N110814 := FALSE; jtcont_N110814 := FALSE; jres_N110814 := NIL
        PCALL(jres_N110814, jtry_N110814)
        IF jres_N110814 # NIL THEN
            jexc_N110814 := jr_excObj(jres_N110814)
            IF jisa_Exception(jexc_N110814) THEN
                l_e := jexc_N110814
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("GD0SpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N110814)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationImageResources_0__p_rO;
PROCEDURE (this: GD0SpecialAnimationBuilder) m_createSpecialAnimationTouchImageResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N110997: JAny
    jexc_N110997: Object
    jtbrk_N110997: BOOLEAN
    jtcont_N110997: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N110997();
  BEGIN
            jretv := GD0SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N110997;
BEGIN
        jtbrk_N110997 := FALSE; jtcont_N110997 := FALSE; jres_N110997 := NIL
        PCALL(jres_N110997, jtry_N110997)
        IF jres_N110997 # NIL THEN
            jexc_N110997 := jr_excObj(jres_N110997)
            IF jisa_Exception(jexc_N110997) THEN
                l_e := jexc_N110997
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("GD0SpecialAnimationTouchImageResources")), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N110997)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationTouchImageResources_0__p_rO;
PROCEDURE (this: GD0SpecialAnimationBuilder) m_createSpecialAnimationGDResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N111180: JAny
    jexc_N111180: Object
    jtbrk_N111180: BOOLEAN
    jtcont_N111180: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N111180();
  BEGIN
            jretv := GD0SpecialAnimationGDResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N111180;
BEGIN
        jtbrk_N111180 := FALSE; jtcont_N111180 := FALSE; jres_N111180 := NIL
        PCALL(jres_N111180, jtry_N111180)
        IF jres_N111180 # NIL THEN
            jexc_N111180 := jr_excObj(jres_N111180)
            IF jisa_Exception(jexc_N111180) THEN
                l_e := jexc_N111180
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N111180)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationGDResources_0__p_rO;
PROCEDURE (this: GD0SpecialAnimationBuilder) m_createGlobalSpecialAnimationImageResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N111354: JAny
    jexc_N111354: Object
    jtbrk_N111354: BOOLEAN
    jtcont_N111354: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N111354();
  BEGIN
            jretv := GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N111354;
BEGIN
        jtbrk_N111354 := FALSE; jtcont_N111354 := FALSE; jres_N111354 := NIL
        PCALL(jres_N111354, jtry_N111354)
        IF jres_N111354 # NIL THEN
            jexc_N111354 := jr_excObj(jres_N111354)
            IF jisa_Exception(jexc_N111354) THEN
                l_e := jexc_N111354
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("GDGlobalSpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N111354)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createGlobalSpecialAnimationImageResources_0__p_rO;
PROCEDURE (this: GD0SpecialAnimationBuilder) m_createGlobalsSpecialAnimationGDResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N111537: JAny
    jexc_N111537: Object
    jtbrk_N111537: BOOLEAN
    jtcont_N111537: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N111537();
  BEGIN
            jretv := GDGlobalsGDResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N111537;
BEGIN
        jtbrk_N111537 := FALSE; jtcont_N111537 := FALSE; jres_N111537 := NIL
        PCALL(jres_N111537, jtry_N111537)
        IF jres_N111537 # NIL THEN
            jexc_N111537 := jr_excObj(jres_N111537)
            IF jisa_Exception(jexc_N111537) THEN
                l_e := jexc_N111537
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N111537)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createGlobalsSpecialAnimationGDResources_0__p_rO;
PROCEDURE GD0SpecialAnimationBuilder__init_0__p*(this: GD0SpecialAnimationBuilder);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_externalEventNodes: Object
    l_externalLayoutNodes: Object
    l_externalActionNodes: Object
    l_externalConditionNodes: Object
    l_externalOtherEventNodes: Object
    l_externalObjectEventNodes: Object
    l_actionNodes: Object
    l_conditionNodes: Object
    l_otherEventNodes: Object
    l_objectEventNodes: Object
    l_nodeArray: JObjArray
    l_size: INT32
    l_globalImageResources: Object
    l_imageResources: Object
    l_touchImageResources: Object
    l_globalResources: Object
    l_resources: Object
    l_e: Object
    jres_N114352: JAny
    jexc_N114352: Object
    jtbrk_N114352: BOOLEAN
    jtcont_N114352: BOOLEAN
  PROCEDURE jtry_N114352();
  BEGIN
            jm_init_2__hOO__cGD0Game0CreateInstance(GD0Game0CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD0Game1CreateInstance(GD0Game1CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD0Game2CreateInstance(GD0Game2CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD0Game3CreateInstance(GD0Game3CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD0Game4CreateInstance(GD0Game4CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD0Game5CreateInstance(GD0Game5CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD0Game6CreateInstance(GD0Game6CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD0Game7CreateInstance(GD0Game7CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD0Game8CreateInstance(GD0Game8CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
  END jtry_N114352;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationBuilder__initFields(this)
        l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := 1.0S0
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jm_toString_0__h__cStringMaker(jm_appendfloat_1__hF__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(StringMaker__new_0__h(), jgetf_START__cCommonStrings(this.f_commonStrings)), jr_str(":GD0SpecialAnimationBuilder scale: ")), l_scale)), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        (* local class GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener *)
        jgetf_eventListenerInterfaceLastPoint__cGD0SpecialAnimationGlobals(this.f_globals) := GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__new_0__h()
        jgetf_lastPointGDNode__cGD0SpecialAnimationGlobals(this.f_globals) := GD0SpecialAnimationBuilder_1__anew(this, (-14489))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        jgetf_mouseButtonGDNode_19564__cGD0SpecialAnimationGlobals(this.f_globals) := GD0SpecialAnimationBuilder_2__anew(this, (-19564))
        
        
        
        
        
        
        
        
        
        
        l_nodeArray := jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals)
        l_size := jr_alen(l_nodeArray)
        l_globalImageResources := GD0SpecialAnimationBuilder__u_createGlobalSpecialAnimationImageResources_0__h(this)
        l_imageResources := GD0SpecialAnimationBuilder__u_createSpecialAnimationImageResources_0__h(this)
        l_touchImageResources := GD0SpecialAnimationBuilder__u_createSpecialAnimationTouchImageResources_0__h(this)
        l_globalResources := GD0SpecialAnimationBuilder__u_createGlobalsSpecialAnimationGDResources_0__h(this)
        l_resources := GD0SpecialAnimationBuilder__u_createSpecialAnimationGDResources_0__h(this)
        l_externalEventNodes := GD0SpecialAnimationExternalEventGDNodes__s_getInstance_0__h()
        l_externalLayoutNodes := GD0SpecialAnimationExternalLayoutGDNodes__s_getInstance_0__h()
        l_externalActionNodes := GD0SpecialAnimationExternalActionGDNodes__s_getInstance_0__h()
        l_externalConditionNodes := GD0SpecialAnimationExternalConditionGDNodes__s_getInstance_0__h()
        l_externalOtherEventNodes := GD0SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0__h()
        l_externalObjectEventNodes := GD0SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0__h()
        l_actionNodes := GD0SpecialAnimationActionGDNodes__s_getInstance_0__h()
        l_conditionNodes := GD0SpecialAnimationConditionGDNodes__s_getInstance_0__h()
        l_otherEventNodes := GD0SpecialAnimationOtherEventGDNodes__s_getInstance_0__h()
        l_objectEventNodes := GD0SpecialAnimationObjectEventGDNodes__s_getInstance_0__h()
        jtbrk_N114352 := FALSE; jtcont_N114352 := FALSE; jres_N114352 := NIL
        PCALL(jres_N114352, jtry_N114352)
        IF jres_N114352 # NIL THEN
            jexc_N114352 := jr_excObj(jres_N114352)
            IF jisa_Exception(jexc_N114352) THEN
                l_e := jexc_N114352
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N114352)
            END
        END
        GD0SpecialAnimationBuilder__u_build_0__h(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GD0SpecialAnimationBuilder__init_0__p;
PROCEDURE GD0SpecialAnimationBuilder__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationBuilder
BEGIN
    GD0SpecialAnimationBuilder__clinit()
    NEW(this)
    GD0SpecialAnimationBuilder__init_0__p(this)
    RETURN this
END GD0SpecialAnimationBuilder__new_0__p;
PROCEDURE (this: GD0SpecialAnimationBuilder) m_build_0__p_rV*();
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_tempGameLayerUtil: Object
    l_nodeList19171: Object
    l_nodeList20149: Object
    l_nodeList20263: Object
    l_nodeList20359: Object
    l_nodeList20608: Object
    l_nodeList20882: Object
    l_e: Object
    jres_N115036: JAny
    jexc_N115036: Object
    jtbrk_N115036: BOOLEAN
    jtcont_N115036: BOOLEAN
  PROCEDURE jtry_N115036();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_tempGameLayerUtil := TempGameLayerUtil__s_getInstance_0__h()
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
            l_nodeList19171 := BasicArrayListD__new_0__h()
            l_nodeList20149 := BasicArrayListD__new_0__h()
            l_nodeList20263 := BasicArrayListD__new_0__h()
            l_nodeList20359 := BasicArrayListD__new_0__h()
            l_nodeList20608 := BasicArrayListD__new_0__h()
            l_nodeList20882 := BasicArrayListD__new_0__h()
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19911__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19973__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20035__cGDGameGlobals(this.f_gameGlobals)))
            IF (jr_elemObjArray(jgetf_anyKeyProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals), 0) = NIL) THEN
                jr_asetObjArray(jgetf_anyKeyProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals), 0, GameInputProcessor__s_getInstance_0__h())
            END
            GameInputProcessorUtil__s_init_1__hAO(jgetf_inputProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals))
            GameInputProcessorUtil__s_init_1__hAO(jgetf_unmappedInputProcessorArray__cGD0SpecialAnimationGlobals(this.f_globals))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("DepartScene - completed newCanvas is now false"), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
            jgetf_newCanvas__cGameGlobalsFactory(this.f_gameGlobalsFactory) := FALSE
            jgetf_initialized__cGDMotionGestureEventListener(jgetf_eventListenerInterfaceLastPoint__cGD0SpecialAnimationGlobals(this.f_globals)) := TRUE
  END jtry_N115036;
BEGIN
        jtbrk_N115036 := FALSE; jtcont_N115036 := FALSE; jres_N115036 := NIL
        PCALL(jres_N115036, jtry_N115036)
        IF jres_N115036 # NIL THEN
            jexc_N115036 := jr_excObj(jres_N115036)
            IF jisa_Exception(jexc_N115036) THEN
                l_e := jexc_N115036
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N115036)
            END
        END
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
END m_build_0__p_rV;

(*jclass GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener*)
(*jouter GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener GD0SpecialAnimationBuilder static*)
TYPE
  GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener* = POINTER TO RECORD (GDMotionGestureEventListener)
    f_gameGlobalsFactory*: Object
    f_globals*: Object
  END
VAR
  GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__clinit*();
BEGIN
    IF GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__sinit THEN RETURN END
    GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__sinit := TRUE
    GDMotionGestureEventListener__clinit()
END GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__clinit;
PROCEDURE GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__initFields*(this: GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener);
BEGIN
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
END GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__initFields;
PROCEDURE GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__init_0__p*(this: GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener);
BEGIN
    GDMotionGestureEventListener__init_0__h(this)
    GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__initFields(this)
END GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__init_0__p;
PROCEDURE GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener
BEGIN
    GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__clinit()
    NEW(this)
    GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__init_0__p(this)
    RETURN this
END GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__new_0__p;
(*jparams GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (this: GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) m_onMotionGestureEvent_1__pO_rV*(l_motionGestureEvent: Object);
  VAR
    l_logUtil: Object
    l_commonStrings: Object
    l_e: Object
    jres_N112133: JAny
    jexc_N112133: Object
    jtbrk_N112133: BOOLEAN
    jtcont_N112133: BOOLEAN
    jret: BOOLEAN
  PROCEDURE jtry_N112133();
  BEGIN
                    IF (~this.f_initialized) THEN
                        jret := TRUE; RETURN
                    END
                    jgetf_point__cGameGlobalsFactory(this.f_gameGlobalsFactory) := jm_getCurrentPoint_0__h__cMotionGestureEvent(l_motionGestureEvent)
                    jm_add_1__hO__cBasicArrayList(jr_elemObjArray(jgetf_motionEventListOfList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_inUseMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals)), l_motionGestureEvent)
  END jtry_N112133;
BEGIN
                jtbrk_N112133 := FALSE; jtcont_N112133 := FALSE; jres_N112133 := NIL
                PCALL(jres_N112133, jtry_N112133)
                IF jres_N112133 # NIL THEN
                    jexc_N112133 := jr_excObj(jres_N112133)
                    IF jisa_Exception(jexc_N112133) THEN
                        l_e := jexc_N112133
                    l_logUtil := LogUtil__s_getInstance_0__h()
                    l_commonStrings := CommonStrings__s_getInstance_0__h()
                    jm_put_4__hTOTU__cLogUtil(l_logUtil, jgetf_EXCEPTION__cCommonStrings(l_commonStrings), this, jgetf_PROCESS__cCommonStrings(l_commonStrings), l_e)
                    ELSE
                        RAISE(jres_N112133)
                    END
                END
                IF jret THEN RETURN END
END m_onMotionGestureEvent_1__pO_rV;
(*jparams GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__m_onScrolledMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (this: GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) m_onScrolledMotionGestureEvent_1__pO_rV*(l_motionGestureEvent: Object);
BEGIN
                jm_add_1__hO__cBasicArrayList(jr_elemObjArray(jgetf_scrollingMotionEventListOfList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_inUseScrollingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals)), l_motionGestureEvent)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>END m_onScrolledMotionGestureEvent_1__pO_rV;

(*jclass GD0SpecialAnimationBuilder_1 extends GDNode*)
(*jouter GD0SpecialAnimationBuilder_1 GD0SpecialAnimationBuilder inner*)
TYPE
  GD0SpecialAnimationBuilder_1* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationBuilder_1*: Object
    f_touchMotionGestureFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
  END
VAR
  GD0SpecialAnimationBuilder_1__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationBuilder_1__clinit*(); BEGIN END GD0SpecialAnimationBuilder_1__clinit;
PROCEDURE GD0SpecialAnimationBuilder_1__initFields*(this: GD0SpecialAnimationBuilder_1);
BEGIN
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
END GD0SpecialAnimationBuilder_1__initFields;
PROCEDURE GD0SpecialAnimationBuilder_1__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationBuilder_1
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationBuilder_1 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationBuilder_1__initFields(this)
    RETURN this
END GD0SpecialAnimationBuilder_1__anew;
(*jparams GD0SpecialAnimationBuilder_1__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationBuilder_1) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;

(*jclass GD0SpecialAnimationBuilder_2 extends GDNode*)
(*jouter GD0SpecialAnimationBuilder_2 GD0SpecialAnimationBuilder inner*)
TYPE
  GD0SpecialAnimationBuilder_2* = POINTER TO RECORD (GDNode)
    f_jouter_GD0SpecialAnimationBuilder_2*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
  END
VAR
  GD0SpecialAnimationBuilder_2__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationBuilder_2__clinit*(); BEGIN END GD0SpecialAnimationBuilder_2__clinit;
PROCEDURE GD0SpecialAnimationBuilder_2__initFields*(this: GD0SpecialAnimationBuilder_2);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
END GD0SpecialAnimationBuilder_2__initFields;
PROCEDURE GD0SpecialAnimationBuilder_2__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD0SpecialAnimationBuilder_2
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationBuilder_2 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD0SpecialAnimationBuilder_2__initFields(this)
    RETURN this
END GD0SpecialAnimationBuilder_2__anew;
(*jparams GD0SpecialAnimationBuilder_2__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD0SpecialAnimationBuilder_2) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                RETURN jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19564__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD0SpecialAnimationBuilder_2) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
                RETURN jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19564__cGDGameGlobals(this.f_gameGlobals)))
    RETURN FALSE
END m_processReleased_0__p_rZ;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationBuilder extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationBuilder* = POINTER TO RECORD (SpecialAnimation)
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_pointFactory*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_gameTickDisplayInfoSingleton*: Object
    f_smallIntegerSingletonFactory*: Object
    f_gameGlobalsFactory*: Object
    f_objectStrings*: Object
    f_gdNodeStatsFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_globals*: Object
    f_gdGlobalsObjectsFactory*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD1SpecialAnimationBuilder__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationBuilder__clinit*();
BEGIN
    IF GD1SpecialAnimationBuilder__sinit THEN RETURN END
    GD1SpecialAnimationBuilder__sinit := TRUE
    SpecialAnimation__clinit()
END GD1SpecialAnimationBuilder__clinit;
PROCEDURE GD1SpecialAnimationBuilder__initFields*(this: GD1SpecialAnimationBuilder);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
    this.f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory__s_getInstance_0__h()
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_objectStrings := GDObjectStrings__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdGlobalsObjectsFactory := GDGlobalsGDObjectsFactory__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
END GD1SpecialAnimationBuilder__initFields;
PROCEDURE (this: GD1SpecialAnimationBuilder) m_createSpecialAnimationImageResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N109035: JAny
    jexc_N109035: Object
    jtbrk_N109035: BOOLEAN
    jtcont_N109035: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N109035();
  BEGIN
            jretv := GD1SpecialAnimationImageResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N109035;
BEGIN
        jtbrk_N109035 := FALSE; jtcont_N109035 := FALSE; jres_N109035 := NIL
        PCALL(jres_N109035, jtry_N109035)
        IF jres_N109035 # NIL THEN
            jexc_N109035 := jr_excObj(jres_N109035)
            IF jisa_Exception(jexc_N109035) THEN
                l_e := jexc_N109035
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("GD1SpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N109035)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationImageResources_0__p_rO;
PROCEDURE (this: GD1SpecialAnimationBuilder) m_createSpecialAnimationTouchImageResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N109218: JAny
    jexc_N109218: Object
    jtbrk_N109218: BOOLEAN
    jtcont_N109218: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N109218();
  BEGIN
            jretv := GD1SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N109218;
BEGIN
        jtbrk_N109218 := FALSE; jtcont_N109218 := FALSE; jres_N109218 := NIL
        PCALL(jres_N109218, jtry_N109218)
        IF jres_N109218 # NIL THEN
            jexc_N109218 := jr_excObj(jres_N109218)
            IF jisa_Exception(jexc_N109218) THEN
                l_e := jexc_N109218
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("GD1SpecialAnimationTouchImageResources")), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N109218)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationTouchImageResources_0__p_rO;
PROCEDURE (this: GD1SpecialAnimationBuilder) m_createSpecialAnimationGDResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N109401: JAny
    jexc_N109401: Object
    jtbrk_N109401: BOOLEAN
    jtcont_N109401: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N109401();
  BEGIN
            jretv := GD1SpecialAnimationGDResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N109401;
BEGIN
        jtbrk_N109401 := FALSE; jtcont_N109401 := FALSE; jres_N109401 := NIL
        PCALL(jres_N109401, jtry_N109401)
        IF jres_N109401 # NIL THEN
            jexc_N109401 := jr_excObj(jres_N109401)
            IF jisa_Exception(jexc_N109401) THEN
                l_e := jexc_N109401
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N109401)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createSpecialAnimationGDResources_0__p_rO;
PROCEDURE (this: GD1SpecialAnimationBuilder) m_createGlobalSpecialAnimationImageResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N109575: JAny
    jexc_N109575: Object
    jtbrk_N109575: BOOLEAN
    jtcont_N109575: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N109575();
  BEGIN
            jretv := GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N109575;
BEGIN
        jtbrk_N109575 := FALSE; jtcont_N109575 := FALSE; jres_N109575 := NIL
        PCALL(jres_N109575, jtry_N109575)
        IF jres_N109575 # NIL THEN
            jexc_N109575 := jr_excObj(jres_N109575)
            IF jisa_Exception(jexc_N109575) THEN
                l_e := jexc_N109575
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jr_concat(jgetf_EXCEPTION_LABEL__cCommonStrings(this.f_commonStrings), jr_str("GDGlobalSpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N109575)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createGlobalSpecialAnimationImageResources_0__p_rO;
PROCEDURE (this: GD1SpecialAnimationBuilder) m_createGlobalsSpecialAnimationGDResources_0__p_rO*(): Object;
  VAR
    l_e: Object
    jres_N109758: JAny
    jexc_N109758: Object
    jtbrk_N109758: BOOLEAN
    jtcont_N109758: BOOLEAN
    jret: BOOLEAN
    jretv: Object
  PROCEDURE jtry_N109758();
  BEGIN
            jretv := GDGlobalsGDResources__s_getInstanceOrCreate_0__h(); jret := TRUE; RETURN
  END jtry_N109758;
BEGIN
        jtbrk_N109758 := FALSE; jtcont_N109758 := FALSE; jres_N109758 := NIL
        PCALL(jres_N109758, jtry_N109758)
        IF jres_N109758 # NIL THEN
            jexc_N109758 := jr_excObj(jres_N109758)
            IF jisa_Exception(jexc_N109758) THEN
                l_e := jexc_N109758
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N109758)
            END
        END
        IF jret THEN RETURN jretv END
        RETURN NIL
    RETURN NIL
END m_createGlobalsSpecialAnimationGDResources_0__p_rO;
PROCEDURE GD1SpecialAnimationBuilder__init_0__p*(this: GD1SpecialAnimationBuilder);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_externalEventNodes: Object
    l_externalLayoutNodes: Object
    l_externalActionNodes: Object
    l_externalConditionNodes: Object
    l_externalOtherEventNodes: Object
    l_externalObjectEventNodes: Object
    l_actionNodes: Object
    l_conditionNodes: Object
    l_otherEventNodes: Object
    l_objectEventNodes: Object
    l_nodeArray: JObjArray
    l_size: INT32
    l_globalImageResources: Object
    l_imageResources: Object
    l_touchImageResources: Object
    l_globalResources: Object
    l_resources: Object
    l_e: Object
    jres_N112608: JAny
    jexc_N112608: Object
    jtbrk_N112608: BOOLEAN
    jtcont_N112608: BOOLEAN
  PROCEDURE jtry_N112608();
  BEGIN
            jm_init_2__hOO__cGD1Game0CreateInstance(GD1Game0CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD1Game1CreateInstance(GD1Game1CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD1Game2CreateInstance(GD1Game2CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD1Game3CreateInstance(GD1Game3CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
            jm_init_2__hOO__cGD1Game4CreateInstance(GD1Game4CreateInstance__s_getInstance_0__h(), l_imageResources, l_resources)
  END jtry_N112608;
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationBuilder__initFields(this)
        l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jm_toString_0__h__cStringMaker(jm_appendfloat_1__hF__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(StringMaker__new_0__h(), jgetf_START__cCommonStrings(this.f_commonStrings)), jr_str(":GD1SpecialAnimationBuilder scale: ")), l_scale)), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        (* local class GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener *)
        jgetf_eventListenerInterfaceLastPoint__cGD1SpecialAnimationGlobals(this.f_globals) := GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__new_0__h()
        jgetf_lastPointGDNode__cGD1SpecialAnimationGlobals(this.f_globals) := GD1SpecialAnimationBuilder_1__anew(this, (-21310))
        jgetf_mouseButtonGDNode_22392__cGD1SpecialAnimationGlobals(this.f_globals) := GD1SpecialAnimationBuilder_2__anew(this, (-22392))
        
        
        
        
        
        
        
        
        
        
        l_nodeArray := jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals)
        l_size := jr_alen(l_nodeArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        l_globalImageResources := GD1SpecialAnimationBuilder__u_createGlobalSpecialAnimationImageResources_0__h(this)
        l_imageResources := GD1SpecialAnimationBuilder__u_createSpecialAnimationImageResources_0__h(this)
        l_touchImageResources := GD1SpecialAnimationBuilder__u_createSpecialAnimationTouchImageResources_0__h(this)
        l_globalResources := GD1SpecialAnimationBuilder__u_createGlobalsSpecialAnimationGDResources_0__h(this)
        l_resources := GD1SpecialAnimationBuilder__u_createSpecialAnimationGDResources_0__h(this)
        l_externalEventNodes := GD1SpecialAnimationExternalEventGDNodes__s_getInstance_0__h()
        l_externalLayoutNodes := GD1SpecialAnimationExternalLayoutGDNodes__s_getInstance_0__h()
        l_externalActionNodes := GD1SpecialAnimationExternalActionGDNodes__s_getInstance_0__h()
        l_externalConditionNodes := GD1SpecialAnimationExternalConditionGDNodes__s_getInstance_0__h()
        l_externalOtherEventNodes := GD1SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0__h()
        l_externalObjectEventNodes := GD1SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0__h()
        l_actionNodes := GD1SpecialAnimationActionGDNodes__s_getInstance_0__h()
        l_conditionNodes := GD1SpecialAnimationConditionGDNodes__s_getInstance_0__h()
        l_otherEventNodes := GD1SpecialAnimationOtherEventGDNodes__s_getInstance_0__h()
        l_objectEventNodes := GD1SpecialAnimationObjectEventGDNodes__s_getInstance_0__h()
        jtbrk_N112608 := FALSE; jtcont_N112608 := FALSE; jres_N112608 := NIL
        PCALL(jres_N112608, jtry_N112608)
        IF jres_N112608 # NIL THEN
            jexc_N112608 := jr_excObj(jres_N112608)
            IF jisa_Exception(jexc_N112608) THEN
                l_e := jexc_N112608
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N112608)
            END
        END
        GD1SpecialAnimationBuilder__u_build_0__h(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GD1SpecialAnimationBuilder__init_0__p;
PROCEDURE GD1SpecialAnimationBuilder__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationBuilder
BEGIN
    GD1SpecialAnimationBuilder__clinit()
    NEW(this)
    GD1SpecialAnimationBuilder__init_0__p(this)
    RETURN this
END GD1SpecialAnimationBuilder__new_0__p;
PROCEDURE (this: GD1SpecialAnimationBuilder) m_build_0__p_rV*();
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_tempGameLayerUtil: Object
    l_e: Object
    jres_N113088: JAny
    jexc_N113088: Object
    jtbrk_N113088: BOOLEAN
    jtcont_N113088: BOOLEAN
  PROCEDURE jtry_N113088();
  BEGIN
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            l_tempGameLayerUtil := TempGameLayerUtil__s_getInstance_0__h()
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22250__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22429__cGDGameGlobals(this.f_gameGlobals)))
            IF (jr_elemObjArray(jgetf_anyKeyProcessorArray__cGD1SpecialAnimationGlobals(this.f_globals), 0) = NIL) THEN
                jr_asetObjArray(jgetf_anyKeyProcessorArray__cGD1SpecialAnimationGlobals(this.f_globals), 0, GameInputProcessor__s_getInstance_0__h())
            END
            GameInputProcessorUtil__s_init_1__hAO(jgetf_inputProcessorArray__cGD1SpecialAnimationGlobals(this.f_globals))
            GameInputProcessorUtil__s_init_1__hAO(jgetf_unmappedInputProcessorArray__cGD1SpecialAnimationGlobals(this.f_globals))
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("DepartScene - completed newCanvas is now false"), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
            jgetf_newCanvas__cGameGlobalsFactory(this.f_gameGlobalsFactory) := FALSE
            jgetf_initialized__cGDMotionGestureEventListener(jgetf_eventListenerInterfaceLastPoint__cGD1SpecialAnimationGlobals(this.f_globals)) := TRUE
  END jtry_N113088;
BEGIN
        jtbrk_N113088 := FALSE; jtcont_N113088 := FALSE; jres_N113088 := NIL
        PCALL(jres_N113088, jtry_N113088)
        IF jres_N113088 # NIL THEN
            jexc_N113088 := jr_excObj(jres_N113088)
            IF jisa_Exception(jexc_N113088) THEN
                l_e := jexc_N113088
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N113088)
            END
        END
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
END m_build_0__p_rV;

(*jclass GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener*)
(*jouter GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener GD1SpecialAnimationBuilder static*)
TYPE
  GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener* = POINTER TO RECORD (GDMotionGestureEventListener)
    f_gameGlobalsFactory*: Object
    f_globals*: Object
  END
VAR
  GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__clinit*();
BEGIN
    IF GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__sinit THEN RETURN END
    GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__sinit := TRUE
    GDMotionGestureEventListener__clinit()
END GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__clinit;
PROCEDURE GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__initFields*(this: GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener);
BEGIN
    this.f_gameGlobalsFactory := GameGlobalsFactory__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
END GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__initFields;
PROCEDURE GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__init_0__p*(this: GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener);
BEGIN
    GDMotionGestureEventListener__init_0__h(this)
    GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__initFields(this)
END GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__init_0__p;
PROCEDURE GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener
BEGIN
    GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__clinit()
    NEW(this)
    GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__init_0__p(this)
    RETURN this
END GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__new_0__p;
(*jparams GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__m_onMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (this: GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) m_onMotionGestureEvent_1__pO_rV*(l_motionGestureEvent: Object);
  VAR
    l_logUtil: Object
    l_commonStrings: Object
    l_e: Object
    jres_N110389: JAny
    jexc_N110389: Object
    jtbrk_N110389: BOOLEAN
    jtcont_N110389: BOOLEAN
    jret: BOOLEAN
  PROCEDURE jtry_N110389();
  BEGIN
                    IF (~this.f_initialized) THEN
                        jret := TRUE; RETURN
                    END
                    jgetf_point__cGameGlobalsFactory(this.f_gameGlobalsFactory) := jm_getCurrentPoint_0__h__cMotionGestureEvent(l_motionGestureEvent)
                    jm_add_1__hO__cBasicArrayList(jr_elemObjArray(jgetf_motionEventListOfList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_inUseMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals)), l_motionGestureEvent)
  END jtry_N110389;
BEGIN
                jtbrk_N110389 := FALSE; jtcont_N110389 := FALSE; jres_N110389 := NIL
                PCALL(jres_N110389, jtry_N110389)
                IF jres_N110389 # NIL THEN
                    jexc_N110389 := jr_excObj(jres_N110389)
                    IF jisa_Exception(jexc_N110389) THEN
                        l_e := jexc_N110389
                    l_logUtil := LogUtil__s_getInstance_0__h()
                    l_commonStrings := CommonStrings__s_getInstance_0__h()
                    jm_put_4__hTOTU__cLogUtil(l_logUtil, jgetf_EXCEPTION__cCommonStrings(l_commonStrings), this, jgetf_PROCESS__cCommonStrings(l_commonStrings), l_e)
                    ELSE
                        RAISE(jres_N110389)
                    END
                END
                IF jret THEN RETURN END
END m_onMotionGestureEvent_1__pO_rV;
(*jparams GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener__m_onScrolledMotionGestureEvent_1__pO_rV MotionGestureEvent*)
PROCEDURE (this: GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) m_onScrolledMotionGestureEvent_1__pO_rV*(l_motionGestureEvent: Object);
BEGIN
                jm_add_1__hO__cBasicArrayList(jr_elemObjArray(jgetf_scrollingMotionEventListOfList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_inUseScrollingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals)), l_motionGestureEvent)
END m_onScrolledMotionGestureEvent_1__pO_rV;

(*jclass GD1SpecialAnimationBuilder_1 extends GDNode*)
(*jouter GD1SpecialAnimationBuilder_1 GD1SpecialAnimationBuilder inner*)
TYPE
  GD1SpecialAnimationBuilder_1* = POINTER TO RECORD (GDNode)
    f_jouter_GD1SpecialAnimationBuilder_1*: Object
    f_touchMotionGestureFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
  END
VAR
  GD1SpecialAnimationBuilder_1__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationBuilder_1__clinit*(); BEGIN END GD1SpecialAnimationBuilder_1__clinit;
PROCEDURE GD1SpecialAnimationBuilder_1__initFields*(this: GD1SpecialAnimationBuilder_1);
BEGIN
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
END GD1SpecialAnimationBuilder_1__initFields;
PROCEDURE GD1SpecialAnimationBuilder_1__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD1SpecialAnimationBuilder_1
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationBuilder_1 := l_jouter
    GDNode__init_1__hI(this, a1)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    GD1SpecialAnimationBuilder_1__initFields(this)
    RETURN this
END GD1SpecialAnimationBuilder_1__anew;
(*jparams GD1SpecialAnimationBuilder_1__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD1SpecialAnimationBuilder_1) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                RETURN TRUE
    RETURN FALSE
END m_processMotion_2__pOO_rZ;

(*jclass GD1SpecialAnimationBuilder_2 extends GDNode*)
(*jouter GD1SpecialAnimationBuilder_2 GD1SpecialAnimationBuilder inner*)
TYPE
  GD1SpecialAnimationBuilder_2* = POINTER TO RECORD (GDNode)
    f_jouter_GD1SpecialAnimationBuilder_2*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
  END
VAR
  GD1SpecialAnimationBuilder_2__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationBuilder_2__clinit*(); BEGIN END GD1SpecialAnimationBuilder_2__clinit;
PROCEDURE GD1SpecialAnimationBuilder_2__initFields*(this: GD1SpecialAnimationBuilder_2);
BEGIN
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
END GD1SpecialAnimationBuilder_2__initFields;
PROCEDURE GD1SpecialAnimationBuilder_2__anew*(l_jouter: Object; a1: INT32): Object;
  VAR this: GD1SpecialAnimationBuilder_2
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationBuilder_2 := l_jouter
    GDNode__init_1__hI(this, a1)
    GD1SpecialAnimationBuilder_2__initFields(this)
    RETURN this
END GD1SpecialAnimationBuilder_2__anew;
(*jparams GD1SpecialAnimationBuilder_2__m_processMotion_2__pOO_rZ MotionGestureEvent,MotionGestureInput*)
PROCEDURE (this: GD1SpecialAnimationBuilder_2) m_processMotion_2__pOO_rZ*(l_motionGestureEvent: Object; l_lastMotionGestureInput: Object): BOOLEAN;
BEGIN
                RETURN jm_processMotion_2__hOO__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22392__cGDGameGlobals(this.f_gameGlobals)), l_motionGestureEvent, l_lastMotionGestureInput)
    RETURN FALSE
END m_processMotion_2__pOO_rZ;
PROCEDURE (this: GD1SpecialAnimationBuilder_2) m_processReleased_0__p_rZ*(): BOOLEAN;
BEGIN
                RETURN jm_processReleased_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22392__cGDGameGlobals(this.f_gameGlobals)))
    RETURN FALSE
END m_processReleased_0__p_rZ;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
