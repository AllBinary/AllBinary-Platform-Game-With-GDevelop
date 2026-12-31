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
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimation extends GDSpecialAnimation*)
TYPE
  GD0SpecialAnimation* = POINTER TO RECORD (GDSpecialAnimation)
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_pointFactory*: Object
    f_rectangleCollisionUtil*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gdNodeStatsFactory*: Object
    f_stringBuilder*: Object
    f_gdNodes*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_gdGlobalsSpecialAnimation*: Object
    f_globals*: Object
    f_builder*: Object
    f_touchMotionGestureFactory*: Object
    f_clear*: BOOLEAN
  END
VAR
  GD0SpecialAnimation__sinit: BOOLEAN
  GD0SpecialAnimation__sv_instance*: Object
PROCEDURE GD0SpecialAnimation__sget_instance*(): Object; BEGIN GD0SpecialAnimation__clinit(); RETURN GD0SpecialAnimation__sv_instance END GD0SpecialAnimation__sget_instance;
PROCEDURE GD0SpecialAnimation__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimation__clinit(); GD0SpecialAnimation__sv_instance := v; RETURN v END GD0SpecialAnimation__sset_instance;
PROCEDURE GD0SpecialAnimation__clinit*();
BEGIN
    IF GD0SpecialAnimation__sinit THEN RETURN END
    GD0SpecialAnimation__sinit := TRUE
    GDSpecialAnimation__clinit()
    GD0SpecialAnimation__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimation__clinit;
PROCEDURE GD0SpecialAnimation__initFields*(this: GD0SpecialAnimation);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_stringBuilder := StringMaker__new_0__h()
    this.f_gdNodes := jm_getOrCreateInstance_1__hI__cGDNodeUtil(GDNodeUtil__s_getInstance_0__h(), 0)
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_gdGlobalsSpecialAnimation := GDGlobalsSpecialAnimation__s_getInstance_0__h()
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_clear := FALSE
END GD0SpecialAnimation__initFields;
(*jparams GD0SpecialAnimation__s_getInstance_2__pOO MyCanvas,AllBinaryGameLayerManager*)
PROCEDURE GD0SpecialAnimation__s_getInstance_2__pOO*(l_abCanvas: Object; l_allBinaryGameLayerManager: Object): Object;
  VAR
    l_abToGBUtil: Object
    l_myInstance: Object
BEGIN
    GD0SpecialAnimation__clinit()
        l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
        jgetf_abCanvas__cABToGBUtil(l_abToGBUtil) := l_abCanvas
        jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil) := l_allBinaryGameLayerManager
        IF (GD0SpecialAnimation__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimation__sget_instance() := GD0SpecialAnimation__new_0__h()
        ELSE
            l_myInstance := jcast_GD0SpecialAnimation(GD0SpecialAnimation__sget_instance())
            jm_reinitInstances_0__h__cGD0SpecialAnimation(l_myInstance)
        END
        RETURN jcast_GD0SpecialAnimation(GD0SpecialAnimation__sget_instance())
    RETURN NIL
END GD0SpecialAnimation__s_getInstance_2__pOO;
PROCEDURE GD0SpecialAnimation__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimation__clinit()
        RETURN jcast_GD0SpecialAnimation(GD0SpecialAnimation__sget_instance())
    RETURN NIL
END GD0SpecialAnimation__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimation__init_0__p*(this: GD0SpecialAnimation);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
BEGIN
    GDSpecialAnimation__init_0__h(this)
    GD0SpecialAnimation__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := 1.0S0
        jm_reset_0__h__cBaseGDNodeStats(this.f_gdNodeStatsFactory)
        this.f_globals := GD0SpecialAnimationGlobals__s_getInstanceOrCreate_0__h()
        GD0GDObjectsFactory__s_getInstanceOrCreate_0__h()
        this.f_builder := GD0SpecialAnimationBuilder__new_0__h()
        jm_log_2__hOO__cBaseGDNodeStats(this.f_gdNodeStatsFactory, this.f_stringBuilder, this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GD0SpecialAnimation__init_0__p;
PROCEDURE GD0SpecialAnimation__new_0__p*(): Object;
  VAR this: GD0SpecialAnimation
BEGIN
    GD0SpecialAnimation__clinit()
    NEW(this)
    GD0SpecialAnimation__init_0__p(this)
    RETURN this
END GD0SpecialAnimation__new_0__p;
PROCEDURE (this: GD0SpecialAnimation) m_processMotionEvents_0__p_rV*();
  VAR
    l_motionEventList: Object
    l_motionEventSize: INT32
    l_motionGestureEvent: Object
    l_motionGestureInput: Object
    l_pressedAlready: BOOLEAN
    l_index: INT32
    l_scrollingMotionEventList: Object
BEGIN
        l_motionEventList := jcast_BasicArrayList(jr_elemObjArray(jgetf_motionEventListOfList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_processingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals)))
        l_motionEventSize := jm_size_0__h__cBasicArrayList(l_motionEventList)
        
        
        l_pressedAlready := FALSE
        l_index := 0
        LOOP
            IF ~((l_index &lt; l_motionEventSize)) THEN EXIT END
            l_motionGestureEvent := jcast_MotionGestureEvent(jm_get_1__hI__cBasicArrayList(l_motionEventList, l_index))
            l_motionGestureInput := jm_getMotionGesture_0__h__cMotionGestureEvent(l_motionGestureEvent)
            IF (l_motionGestureInput = jgetf_PRESSED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                jgetf_lastMotionGestureInput__cGD0SpecialAnimationGlobals(this.f_globals) := l_motionGestureInput
                l_pressedAlready := TRUE
            ELSIF (l_motionGestureInput = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                IF l_pressedAlready THEN
                    l_motionEventSize := l_index
                    EXIT
                END
                jgetf_lastMotionGestureInput__cGD0SpecialAnimationGlobals(this.f_globals) := l_motionGestureInput
            END
            jm_processMotion_2__hOO__cGDNode(jgetf_lastPointGDNode__cGD0SpecialAnimationGlobals(this.f_globals), l_motionGestureEvent, jgetf_lastMotionGestureInput__cGD0SpecialAnimationGlobals(this.f_globals))
            jm_processMotion_2__hOO__cGDNode(jgetf_mouseButtonGDNode_19564__cGD0SpecialAnimationGlobals(this.f_globals), l_motionGestureEvent, jgetf_lastMotionGestureInput__cGD0SpecialAnimationGlobals(this.f_globals))
            IF (l_motionGestureInput = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                jm_processReleased_0__h__cGDNode(jgetf_mouseButtonGDNode_19564__cGD0SpecialAnimationGlobals(this.f_globals))
            END
            l_index := l_index + 1
        END
        l_index := 0
        WHILE (l_index &lt; l_motionEventSize) DO
            jm_removeAt_1__hI__cBasicArrayList(l_motionEventList, 0)
            l_index := l_index + 1
        END
        l_scrollingMotionEventList := jcast_BasicArrayList(jr_elemObjArray(jgetf_scrollingMotionEventListOfList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_processingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals)))
        l_motionEventSize := jm_size_0__h__cBasicArrayList(l_scrollingMotionEventList)
        l_pressedAlready := FALSE
        l_index := 0
        LOOP
            IF ~((l_index &lt; l_motionEventSize)) THEN EXIT END
            l_motionGestureEvent := jcast_MotionGestureEvent(jm_get_1__hI__cBasicArrayList(l_scrollingMotionEventList, l_index))
            l_motionGestureInput := jm_getMotionGesture_0__h__cMotionGestureEvent(l_motionGestureEvent)
            IF (l_motionGestureInput = jgetf_PRESSED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                jgetf_lastMotionGestureInput__cGD0SpecialAnimationGlobals(this.f_globals) := l_motionGestureInput
                l_pressedAlready := TRUE
            ELSIF (l_motionGestureInput = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                IF l_pressedAlready THEN
                    l_motionEventSize := l_index
                    EXIT
                END
                jgetf_lastScrollingMotionGestureInput__cGD0SpecialAnimationGlobals(this.f_globals) := l_motionGestureInput
            END
            l_index := l_index + 1
        END
        l_index := 0
        WHILE (l_index &lt; l_motionEventSize) DO
            jm_removeAt_1__hI__cBasicArrayList(l_scrollingMotionEventList, 0)
            l_index := l_index + 1
        END
END m_processMotionEvents_0__p_rV;
PROCEDURE (this: GD0SpecialAnimation) m_process_0__p_rV*();
  VAR
    l_size: INT32
    l_gameLayer: Object
    l_index: INT32
    l_removeList: Object
    l_gdGameLayer: Object
    l_e: Object
    jres_N105373: JAny
    jexc_N105373: Object
    jtbrk_N105373: BOOLEAN
    jtcont_N105373: BOOLEAN
  PROCEDURE jtry_N105373();
  BEGIN
            jm_loop_0__h__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil))
            IF (jgetf_processingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) = 0) THEN
                jgetf_processingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) := 1
                jgetf_inUseMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) := 0
            ELSE
                jgetf_processingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) := 0
                jgetf_inUseMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) := 1
            END
            IF (jgetf_processingScrollingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) = 0) THEN
                jgetf_processingScrollingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) := 1
                jgetf_inUseScrollingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) := 0
            ELSE
                jgetf_processingScrollingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) := 0
                jgetf_inUseScrollingMotionEventListIndex__cGD0SpecialAnimationGlobals(this.f_globals) := 1
            END
            GD0SpecialAnimation__u_processMotionEvents_0__h(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            jm_process_0__h__cGDNodes(this.f_gdNodes)
            jm_process_1__hJ__cGDGlobalsSpecialAnimation(this.f_gdGlobalsSpecialAnimation, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18188__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18241__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18301__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_18375__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19236__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19296__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19356__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19416__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19476__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19559__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19883__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19906__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_19968__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20030__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20121__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20144__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20258__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20354__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20432__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20497__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20520__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20603__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20699__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20722__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20805__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20877__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_20991__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21014__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21072__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21095__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21172__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21241__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_21267__cGDGameGlobals(this.f_gameGlobals)))
            
            IF (jgetf_objectArray__cBasicArrayList(jgetf_Invader1GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_Invader1GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Invader1GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_Invader2GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_Invader2GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Invader2GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_Invader3GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_Invader3GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Invader3GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_removeList := BasicArrayListD__new_0__h()
                l_size := jm_size_0__h__cBasicArrayList(jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    IF jm_process_3__hOIO__cGDBehavior(jgetf_destroyOutsideBehavior__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
                        jm_add_1__hO__cBasicArrayList(l_removeList, jm_get_1__hI__cBasicArrayList(jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
                    END
                    l_index := l_index + 1
                END
                
                l_index := 0
                WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_removeList)) DO
                    l_gdGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_removeList, l_index))
                    jm_setDestroyed_1__hZ__cGDGameLayer(l_gdGameLayer, TRUE)
                    l_index := l_index + 1
                END
                l_size := jm_size_0__h__cBasicArrayList(jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_removeList := BasicArrayListD__new_0__h()
                l_size := jm_size_0__h__cBasicArrayList(jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    IF jm_process_3__hOIO__cGDBehavior(jgetf_destroyOutsideBehavior__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)) THEN
                        jm_add_1__hO__cBasicArrayList(l_removeList, jm_get_1__hI__cBasicArrayList(jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
                    END
                    l_index := l_index + 1
                END
                
                l_index := 0
                WHILE (l_index &lt; jm_size_0__h__cBasicArrayList(l_removeList)) DO
                    l_gdGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(l_removeList, l_index))
                    jm_setDestroyed_1__hZ__cGDGameLayer(l_gdGameLayer, TRUE)
                    l_index := l_index + 1
                END
                l_size := jm_size_0__h__cBasicArrayList(jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            jgetf_lastStartTime__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)) := jgetf_startTime__cGameTickTimeDelayHelper(this.f_gameTickTimeDelayHelper)
  END jtry_N105373;
BEGIN
        jtbrk_N105373 := FALSE; jtcont_N105373 := FALSE; jres_N105373 := NIL
        PCALL(jres_N105373, jtry_N105373)
        IF jres_N105373 # NIL THEN
            jexc_N105373 := jr_excObj(jres_N105373)
            IF jisa_Exception(jexc_N105373) THEN
                l_e := jexc_N105373
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N105373)
            END
        END
END m_process_0__p_rV;
(*jparams GD0SpecialAnimation__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (this: GD0SpecialAnimation) m_paint_3__pOII_rV*(l_graphics: Object; l_x: INT32; l_y: INT32);
  VAR
    l_basicColorUtil: Object
BEGIN
        l_basicColorUtil := BasicColorSetUtil__s_getInstance_0__h()
        jm_setBasicColorP3_3__hOOI__cBasicColorSetUtil(l_basicColorUtil, l_graphics, jgetf_RED__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h()), jm_intValue_0__h__cBasicColor(jgetf_RED__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h())))
        GD0SpecialAnimation__u_textObjectText5_2__hII(this, l_x, l_y)
        GD0SpecialAnimation__u_textObjectText6_2__hII(this, l_x, l_y)
        GD0SpecialAnimation__u_textObjectText7_2__hII(this, l_x, l_y)
        GD0SpecialAnimation__u_textObjectText8_2__hII(this, l_x, l_y)
END m_paint_3__pOII_rV;
PROCEDURE (this: GD0SpecialAnimation) m_textObjectText5_2__pII_rV*(l_x: INT32; l_y: INT32);
  VAR
    l_CountSize: INT32
    l_CountGDGameLayer: Object
    l_CountGDobject: Object
    l_CountX: INT32
    l_CountY: INT32
    l_CountRectangle: Object
BEGIN
        l_CountSize := jm_size_0__h__cBasicArrayList(jgetf_CountRectangleList__cGD0SpecialAnimationGlobals(this.f_globals))
        IF (l_CountSize # 0) THEN
            l_CountGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 0))
            l_CountGDobject := jcast_Count(jgetf_gdObject__cGDGameLayer(l_CountGDGameLayer))
            l_CountX := (l_x + jgetf_xP__cCount(l_CountGDobject))
            l_CountY := (l_y + jgetf_yP__cCount(l_CountGDobject))
            l_CountRectangle := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, l_CountX, l_CountY), jm_Width_1__hO__cCount(l_CountGDobject, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)), jm_Height_1__hO__cCount(l_CountGDobject, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)))
            jm_add_1__hO__cBasicArrayList(jgetf_CountRectangleList__cGD0SpecialAnimationGlobals(this.f_globals), l_CountRectangle)
        END
END m_textObjectText5_2__pII_rV;
PROCEDURE (this: GD0SpecialAnimation) m_textObjectText6_2__pII_rV*(l_x: INT32; l_y: INT32);
  VAR
    l_ScoreNUMSize: INT32
    l_ScoreNUMGDGameLayer: Object
    l_ScoreNUMGDobject: Object
    l_ScoreNUMX: INT32
    l_ScoreNUMY: INT32
    l_ScoreNUMRectangle: Object
BEGIN
        l_ScoreNUMSize := jm_size_0__h__cBasicArrayList(jgetf_ScoreNUMRectangleList__cGD0SpecialAnimationGlobals(this.f_globals))
        IF (l_ScoreNUMSize # 0) THEN
            l_ScoreNUMGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 0))
            l_ScoreNUMGDobject := jcast_ScoreNUM(jgetf_gdObject__cGDGameLayer(l_ScoreNUMGDGameLayer))
            l_ScoreNUMX := (l_x + jgetf_xP__cScoreNUM(l_ScoreNUMGDobject))
            l_ScoreNUMY := (l_y + jgetf_yP__cScoreNUM(l_ScoreNUMGDobject))
            l_ScoreNUMRectangle := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, l_ScoreNUMX, l_ScoreNUMY), jm_Width_1__hO__cScoreNUM(l_ScoreNUMGDobject, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)), jm_Height_1__hO__cScoreNUM(l_ScoreNUMGDobject, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)))
            jm_add_1__hO__cBasicArrayList(jgetf_ScoreNUMRectangleList__cGD0SpecialAnimationGlobals(this.f_globals), l_ScoreNUMRectangle)
        END
END m_textObjectText6_2__pII_rV;
PROCEDURE (this: GD0SpecialAnimation) m_textObjectText7_2__pII_rV*(l_x: INT32; l_y: INT32);
  VAR
    l_ScoreTEXTSize: INT32
    l_ScoreTEXTGDGameLayer: Object
    l_ScoreTEXTGDobject: Object
    l_ScoreTEXTX: INT32
    l_ScoreTEXTY: INT32
    l_ScoreTEXTRectangle: Object
BEGIN
        l_ScoreTEXTSize := jm_size_0__h__cBasicArrayList(jgetf_ScoreTEXTRectangleList__cGD0SpecialAnimationGlobals(this.f_globals))
        IF (l_ScoreTEXTSize # 0) THEN
            l_ScoreTEXTGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 0))
            l_ScoreTEXTGDobject := jcast_ScoreTEXT(jgetf_gdObject__cGDGameLayer(l_ScoreTEXTGDGameLayer))
            l_ScoreTEXTX := (l_x + jgetf_xP__cScoreTEXT(l_ScoreTEXTGDobject))
            l_ScoreTEXTY := (l_y + jgetf_yP__cScoreTEXT(l_ScoreTEXTGDobject))
            l_ScoreTEXTRectangle := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, l_ScoreTEXTX, l_ScoreTEXTY), jm_Width_1__hO__cScoreTEXT(l_ScoreTEXTGDobject, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)), jm_Height_1__hO__cScoreTEXT(l_ScoreTEXTGDobject, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)))
            jm_add_1__hO__cBasicArrayList(jgetf_ScoreTEXTRectangleList__cGD0SpecialAnimationGlobals(this.f_globals), l_ScoreTEXTRectangle)
        END
END m_textObjectText7_2__pII_rV;
PROCEDURE (this: GD0SpecialAnimation) m_textObjectText8_2__pII_rV*(l_x: INT32; l_y: INT32);
  VAR
    l_BombTextNUMSize: INT32
    l_BombTextNUMGDGameLayer: Object
    l_BombTextNUMGDobject: Object
    l_BombTextNUMX: INT32
    l_BombTextNUMY: INT32
    l_BombTextNUMRectangle: Object
BEGIN
        l_BombTextNUMSize := jm_size_0__h__cBasicArrayList(jgetf_BombTextNUMRectangleList__cGD0SpecialAnimationGlobals(this.f_globals))
        IF (l_BombTextNUMSize # 0) THEN
            l_BombTextNUMGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 0))
            l_BombTextNUMGDobject := jcast_BombTextNUM(jgetf_gdObject__cGDGameLayer(l_BombTextNUMGDGameLayer))
            l_BombTextNUMX := (l_x + jgetf_xP__cBombTextNUM(l_BombTextNUMGDobject))
            l_BombTextNUMY := (l_y + jgetf_yP__cBombTextNUM(l_BombTextNUMGDobject))
            l_BombTextNUMRectangle := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, l_BombTextNUMX, l_BombTextNUMY), jm_Width_1__hO__cBombTextNUM(l_BombTextNUMGDobject, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)), jm_Height_1__hO__cBombTextNUM(l_BombTextNUMGDobject, jgetf_graphics__cGD0SpecialAnimationGlobals(this.f_globals)))
            jm_add_1__hO__cBasicArrayList(jgetf_BombTextNUMRectangleList__cGD0SpecialAnimationGlobals(this.f_globals), l_BombTextNUMRectangle)
        END
END m_textObjectText8_2__pII_rV;
PROCEDURE (this: GD0SpecialAnimation) m_open_0__p_rV*();
BEGIN
        jm_addListenerInterface_1__hO__cBasicMotionGesturesHandler(BasicMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_addListenerInterface_1__hO__cMovedMotionGesturesHandler(MovedMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_addListenerInterface_1__hO__cScrolledMotionGesturesHandler(ScrolledMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_open_0__h__cGDFormInputProcessor(GDFormInputProcessor__s_getInstance_0__h())
END m_open_0__p_rV;
PROCEDURE (this: GD0SpecialAnimation) m_close_0__p_rV*();
  VAR
    l_motionEventListOfList: JObjArray
    l_size: INT32
    l_motionEventList: Object
    l_index: INT32
BEGIN
        jm_close_0__h__cGDFormInputProcessor(GDFormInputProcessor__s_getInstance_0__h())
        jm_removeListener_1__hO__cMovedMotionGesturesHandler(MovedMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD0SpecialAnimationGlobals(this.f_globals))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        jm_removeListener_1__hO__cBasicMotionGesturesHandler(BasicMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_removeListener_1__hO__cScrolledMotionGesturesHandler(ScrolledMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD0SpecialAnimationGlobals(this.f_globals))
        l_motionEventListOfList := jgetf_motionEventListOfList__cGD0SpecialAnimationGlobals(this.f_globals)
        l_size := jr_alen(l_motionEventListOfList)
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_motionEventList := l_motionEventListOfList.a[l_index]
            jm_clear_0__h__cBasicArrayList(l_motionEventList)
            l_index := l_index + 1
        END
        jgetf_lastMotionGestureInput__cGD0SpecialAnimationGlobals(this.f_globals) := jgetf_NO_MOTION__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)
END m_close_0__p_rV;
PROCEDURE (this: GD0SpecialAnimation) m_reinitInstances_0__p_rV*();
  VAR
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_size: INT32
    l_gameLayer: Object
    l_index: INT32
BEGIN
        IF (~this.f_clear) THEN
            RETURN
        END
        jm_reset_0__h__cGD0SpecialAnimationGlobals(this.f_globals)
        l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
        l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
        
        
        l_size := jm_size_0__h__cBasicArrayList(jgetf_ShipGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ShipGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_ShipGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_BackgroundGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BackgroundGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_BackgroundGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_LeftGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_LeftGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_LeftGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_RightGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_RightGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_RightGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_FireGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_FireGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_FireGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_ScoreTEXTGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ScoreTEXTGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_ScoreTEXTGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_ScoreNUMGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_ScoreNUMGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_ScoreNUMGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_CountGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_CountGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_CountGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_BombTextNUMGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BombTextNUMGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_BombTextNUMGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        jm_build_0__h__cGD0SpecialAnimationBuilder(this.f_builder)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("This layout should not be the highscore layout"), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
        jgetf_highscoreSubmissionComplete__cGD0SpecialAnimationGlobals(this.f_globals) := FALSE
        this.f_clear := FALSE
END m_reinitInstances_0__p_rV;
PROCEDURE (this: GD0SpecialAnimation) m_reset_0__p_rV*();
BEGIN
        this.f_clear := TRUE
        jm_reset_0__h__cGDFormInputProcessor(GDFormInputProcessor__s_getInstance_0__h())
        jm_clear_0__h__cBasicArrayList(jgetf_Invader1GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Invader1CacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Invader2GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Invader2CacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Invader3GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Invader3CacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_ShipCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BackgroundCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BulletCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_LeftCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_RightCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_FireCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_ScoreTEXTRectangleList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_ScoreTEXTCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_ScoreNUMRectangleList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_ScoreNUMCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_UFOCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BombCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_CountRectangleList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_CountCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BombTextNUMRectangleList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BombTextNUMCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_BaseCacheGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cGDNodes(this.f_gdNodes)
END m_reset_0__p_rV;
PROCEDURE (this: GD0SpecialAnimation) m_getGlobals_0__p_rO*(): Object;
BEGIN
        RETURN this.f_globals
    RETURN NIL
END m_getGlobals_0__p_rO;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimation extends GDSpecialAnimation*)
TYPE
  GD1SpecialAnimation* = POINTER TO RECORD (GDSpecialAnimation)
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_pointFactory*: Object
    f_rectangleCollisionUtil*: Object
    f_gameTickTimeDelayHelper*: Object
    f_gdNodeStatsFactory*: Object
    f_stringBuilder*: Object
    f_gdNodes*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_gdGlobalsSpecialAnimation*: Object
    f_globals*: Object
    f_builder*: Object
    f_touchMotionGestureFactory*: Object
    f_clear*: BOOLEAN
  END
VAR
  GD1SpecialAnimation__sinit: BOOLEAN
  GD1SpecialAnimation__sv_instance*: Object
PROCEDURE GD1SpecialAnimation__sget_instance*(): Object; BEGIN GD1SpecialAnimation__clinit(); RETURN GD1SpecialAnimation__sv_instance END GD1SpecialAnimation__sget_instance;
PROCEDURE GD1SpecialAnimation__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimation__clinit(); GD1SpecialAnimation__sv_instance := v; RETURN v END GD1SpecialAnimation__sset_instance;
PROCEDURE GD1SpecialAnimation__clinit*();
BEGIN
    IF GD1SpecialAnimation__sinit THEN RETURN END
    GD1SpecialAnimation__sinit := TRUE
    GDSpecialAnimation__clinit()
    GD1SpecialAnimation__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimation__clinit;
PROCEDURE GD1SpecialAnimation__initFields*(this: GD1SpecialAnimation);
BEGIN
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_rectangleCollisionUtil := RectangleCollisionUtil__s_getInstance_0__h()
    this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory__s_getInstance_0__h()
    this.f_gdNodeStatsFactory := GDNodeStatsFactory__s_getInstance_0__h()
    this.f_stringBuilder := StringMaker__new_0__h()
    this.f_gdNodes := jm_getOrCreateInstance_1__hI__cGDNodeUtil(GDNodeUtil__s_getInstance_0__h(), 1)
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_gdGlobalsSpecialAnimation := GDGlobalsSpecialAnimation__s_getInstance_0__h()
    this.f_touchMotionGestureFactory := TouchMotionGestureFactory__s_getInstance_0__h()
    this.f_clear := FALSE
END GD1SpecialAnimation__initFields;
(*jparams GD1SpecialAnimation__s_getInstance_2__pOO MyCanvas,AllBinaryGameLayerManager*)
PROCEDURE GD1SpecialAnimation__s_getInstance_2__pOO*(l_abCanvas: Object; l_allBinaryGameLayerManager: Object): Object;
  VAR
    l_abToGBUtil: Object
    l_myInstance: Object
BEGIN
    GD1SpecialAnimation__clinit()
        l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
        jgetf_abCanvas__cABToGBUtil(l_abToGBUtil) := l_abCanvas
        jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil) := l_allBinaryGameLayerManager
        IF (GD1SpecialAnimation__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimation__sget_instance() := GD1SpecialAnimation__new_0__h()
        ELSE
            l_myInstance := jcast_GD1SpecialAnimation(GD1SpecialAnimation__sget_instance())
            jm_reinitInstances_0__h__cGD1SpecialAnimation(l_myInstance)
        END
        RETURN jcast_GD1SpecialAnimation(GD1SpecialAnimation__sget_instance())
    RETURN NIL
END GD1SpecialAnimation__s_getInstance_2__pOO;
PROCEDURE GD1SpecialAnimation__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimation__clinit()
        RETURN jcast_GD1SpecialAnimation(GD1SpecialAnimation__sget_instance())
    RETURN NIL
END GD1SpecialAnimation__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimation__init_0__p*(this: GD1SpecialAnimation);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
BEGIN
    GDSpecialAnimation__init_0__h(this)
    GD1SpecialAnimation__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
        jm_reset_0__h__cBaseGDNodeStats(this.f_gdNodeStatsFactory)
        this.f_globals := GD1SpecialAnimationGlobals__s_getInstanceOrCreate_0__h()
        GD1GDObjectsFactory__s_getInstanceOrCreate_0__h()
        this.f_builder := GD1SpecialAnimationBuilder__new_0__h()
        jm_log_2__hOO__cBaseGDNodeStats(this.f_gdNodeStatsFactory, this.f_stringBuilder, this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GD1SpecialAnimation__init_0__p;
PROCEDURE GD1SpecialAnimation__new_0__p*(): Object;
  VAR this: GD1SpecialAnimation
BEGIN
    GD1SpecialAnimation__clinit()
    NEW(this)
    GD1SpecialAnimation__init_0__p(this)
    RETURN this
END GD1SpecialAnimation__new_0__p;
PROCEDURE (this: GD1SpecialAnimation) m_processMotionEvents_0__p_rV*();
  VAR
    l_motionEventList: Object
    l_motionEventSize: INT32
    l_motionGestureEvent: Object
    l_motionGestureInput: Object
    l_pressedAlready: BOOLEAN
    l_index: INT32
    l_scrollingMotionEventList: Object
BEGIN
        l_motionEventList := jcast_BasicArrayList(jr_elemObjArray(jgetf_motionEventListOfList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_processingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals)))
        l_motionEventSize := jm_size_0__h__cBasicArrayList(l_motionEventList)
        
        
        l_pressedAlready := FALSE
        l_index := 0
        LOOP
            IF ~((l_index &lt; l_motionEventSize)) THEN EXIT END
            l_motionGestureEvent := jcast_MotionGestureEvent(jm_get_1__hI__cBasicArrayList(l_motionEventList, l_index))
            l_motionGestureInput := jm_getMotionGesture_0__h__cMotionGestureEvent(l_motionGestureEvent)
            IF (l_motionGestureInput = jgetf_PRESSED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                jgetf_lastMotionGestureInput__cGD1SpecialAnimationGlobals(this.f_globals) := l_motionGestureInput
                l_pressedAlready := TRUE
            ELSIF (l_motionGestureInput = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                IF l_pressedAlready THEN
                    l_motionEventSize := l_index
                    EXIT
                END
                jgetf_lastMotionGestureInput__cGD1SpecialAnimationGlobals(this.f_globals) := l_motionGestureInput
            END
            jm_processMotion_2__hOO__cGDNode(jgetf_lastPointGDNode__cGD1SpecialAnimationGlobals(this.f_globals), l_motionGestureEvent, jgetf_lastMotionGestureInput__cGD1SpecialAnimationGlobals(this.f_globals))
            jm_processMotion_2__hOO__cGDNode(jgetf_mouseButtonGDNode_22392__cGD1SpecialAnimationGlobals(this.f_globals), l_motionGestureEvent, jgetf_lastMotionGestureInput__cGD1SpecialAnimationGlobals(this.f_globals))
            IF (l_motionGestureInput = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                jm_processReleased_0__h__cGDNode(jgetf_mouseButtonGDNode_22392__cGD1SpecialAnimationGlobals(this.f_globals))
            END
            l_index := l_index + 1
        END
        l_index := 0
        WHILE (l_index &lt; l_motionEventSize) DO
            jm_removeAt_1__hI__cBasicArrayList(l_motionEventList, 0)
            l_index := l_index + 1
        END
        l_scrollingMotionEventList := jcast_BasicArrayList(jr_elemObjArray(jgetf_scrollingMotionEventListOfList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_processingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals)))
        l_motionEventSize := jm_size_0__h__cBasicArrayList(l_scrollingMotionEventList)
        l_pressedAlready := FALSE
        l_index := 0
        LOOP
            IF ~((l_index &lt; l_motionEventSize)) THEN EXIT END
            l_motionGestureEvent := jcast_MotionGestureEvent(jm_get_1__hI__cBasicArrayList(l_scrollingMotionEventList, l_index))
            l_motionGestureInput := jm_getMotionGesture_0__h__cMotionGestureEvent(l_motionGestureEvent)
            IF (l_motionGestureInput = jgetf_PRESSED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                jgetf_lastMotionGestureInput__cGD1SpecialAnimationGlobals(this.f_globals) := l_motionGestureInput
                l_pressedAlready := TRUE
            ELSIF (l_motionGestureInput = jgetf_RELEASED__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)) THEN
                IF l_pressedAlready THEN
                    l_motionEventSize := l_index
                    EXIT
                END
                jgetf_lastScrollingMotionGestureInput__cGD1SpecialAnimationGlobals(this.f_globals) := l_motionGestureInput
            END
            l_index := l_index + 1
        END
        l_index := 0
        WHILE (l_index &lt; l_motionEventSize) DO
            jm_removeAt_1__hI__cBasicArrayList(l_scrollingMotionEventList, 0)
            l_index := l_index + 1
        END
END m_processMotionEvents_0__p_rV;
PROCEDURE (this: GD1SpecialAnimation) m_process_0__p_rV*();
  VAR
    l_size: INT32
    l_gameLayer: Object
    l_index: INT32
    l_e: Object
    jres_N104085: JAny
    jexc_N104085: Object
    jtbrk_N104085: BOOLEAN
    jtcont_N104085: BOOLEAN
  PROCEDURE jtry_N104085();
  BEGIN
            jm_loop_0__h__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil))
            IF (jgetf_processingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) = 0) THEN
                jgetf_processingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) := 1
                jgetf_inUseMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) := 0
            ELSE
                jgetf_processingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) := 0
                jgetf_inUseMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) := 1
            END
            IF (jgetf_processingScrollingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) = 0) THEN
                jgetf_processingScrollingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) := 1
                jgetf_inUseScrollingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) := 0
            ELSE
                jgetf_processingScrollingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) := 0
                jgetf_inUseScrollingMotionEventListIndex__cGD1SpecialAnimationGlobals(this.f_globals) := 1
            END
            GD1SpecialAnimation__u_processMotionEvents_0__h(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            jm_process_0__h__cGDNodes(this.f_gdNodes)
            jm_process_1__hJ__cGDGlobalsSpecialAnimation(this.f_gdGlobalsSpecialAnimation, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22250__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22387__cGDGameGlobals(this.f_gameGlobals)))
            jm_process_0__h__cGDNode(jr_elemObjArray(jgetf_nodeArray__cGDGameGlobals(this.f_gameGlobals), jgetf_NODE_22424__cGDGameGlobals(this.f_gameGlobals)))
            
            IF (jgetf_objectArray__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            IF (jgetf_objectArray__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) # jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                l_size := jm_size_0__h__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                
                l_index := 0
                WHILE (l_index &lt; l_size) DO
                    l_gameLayer := (jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index)))
                    jm_process_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    jm_animate_1__hJ__cGDGameLayer(l_gameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                    l_index := l_index + 1
                END
            END
            jgetf_lastStartTime__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)) := jgetf_startTime__cGameTickTimeDelayHelper(this.f_gameTickTimeDelayHelper)
  END jtry_N104085;
BEGIN
        jtbrk_N104085 := FALSE; jtcont_N104085 := FALSE; jres_N104085 := NIL
        PCALL(jres_N104085, jtry_N104085)
        IF jres_N104085 # NIL THEN
            jexc_N104085 := jr_excObj(jres_N104085)
            IF jisa_Exception(jexc_N104085) THEN
                l_e := jexc_N104085
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N104085)
            END
        END
END m_process_0__p_rV;
(*jparams GD1SpecialAnimation__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (this: GD1SpecialAnimation) m_paint_3__pOII_rV*(l_graphics: Object; l_x: INT32; l_y: INT32);
  VAR
    l_basicColorUtil: Object
BEGIN
        l_basicColorUtil := BasicColorSetUtil__s_getInstance_0__h()
        jm_setBasicColorP3_3__hOOI__cBasicColorSetUtil(l_basicColorUtil, l_graphics, jgetf_RED__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h()), jm_intValue_0__h__cBasicColor(jgetf_RED__cBasicColorFactory(BasicColorFactory__s_getInstance_0__h())))
        GD1SpecialAnimation__u_textObjectText1_2__hII(this, l_x, l_y)
        GD1SpecialAnimation__u_textObjectText2_2__hII(this, l_x, l_y)
        GD1SpecialAnimation__u_textObjectText4_2__hII(this, l_x, l_y)
        GD1SpecialAnimation__u_textObjectText5_2__hII(this, l_x, l_y)
END m_paint_3__pOII_rV;
PROCEDURE (this: GD1SpecialAnimation) m_textObjectText1_2__pII_rV*(l_x: INT32; l_y: INT32);
  VAR
    l_TitleSize: INT32
    l_TitleGDGameLayer: Object
    l_TitleGDobject: Object
    l_TitleX: INT32
    l_TitleY: INT32
    l_TitleRectangle: Object
BEGIN
        l_TitleSize := jm_size_0__h__cBasicArrayList(jgetf_TitleRectangleList__cGD1SpecialAnimationGlobals(this.f_globals))
        IF (l_TitleSize # 0) THEN
            l_TitleGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), 0))
            l_TitleGDobject := jcast_Title(jgetf_gdObject__cGDGameLayer(l_TitleGDGameLayer))
            l_TitleX := (l_x + jgetf_xP__cTitle(l_TitleGDobject))
            l_TitleY := (l_y + jgetf_yP__cTitle(l_TitleGDobject))
            l_TitleRectangle := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, l_TitleX, l_TitleY), jm_Width_1__hO__cTitle(l_TitleGDobject, jgetf_graphics__cGD1SpecialAnimationGlobals(this.f_globals)), jm_Height_1__hO__cTitle(l_TitleGDobject, jgetf_graphics__cGD1SpecialAnimationGlobals(this.f_globals)))
            jm_add_1__hO__cBasicArrayList(jgetf_TitleRectangleList__cGD1SpecialAnimationGlobals(this.f_globals), l_TitleRectangle)
        END
END m_textObjectText1_2__pII_rV;
PROCEDURE (this: GD1SpecialAnimation) m_textObjectText2_2__pII_rV*(l_x: INT32; l_y: INT32);
  VAR
    l_Instruction2Size: INT32
    l_Instruction2GDGameLayer: Object
    l_Instruction2GDobject: Object
    l_Instruction2X: INT32
    l_Instruction2Y: INT32
    l_Instruction2Rectangle: Object
BEGIN
        l_Instruction2Size := jm_size_0__h__cBasicArrayList(jgetf_Instruction2RectangleList__cGD1SpecialAnimationGlobals(this.f_globals))
        IF (l_Instruction2Size # 0) THEN
            l_Instruction2GDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), 0))
            l_Instruction2GDobject := jcast_Instruction2(jgetf_gdObject__cGDGameLayer(l_Instruction2GDGameLayer))
            l_Instruction2X := (l_x + jgetf_xP__cInstruction2(l_Instruction2GDobject))
            l_Instruction2Y := (l_y + jgetf_yP__cInstruction2(l_Instruction2GDobject))
            l_Instruction2Rectangle := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, l_Instruction2X, l_Instruction2Y), jm_Width_1__hO__cInstruction2(l_Instruction2GDobject, jgetf_graphics__cGD1SpecialAnimationGlobals(this.f_globals)), jm_Height_1__hO__cInstruction2(l_Instruction2GDobject, jgetf_graphics__cGD1SpecialAnimationGlobals(this.f_globals)))
            jm_add_1__hO__cBasicArrayList(jgetf_Instruction2RectangleList__cGD1SpecialAnimationGlobals(this.f_globals), l_Instruction2Rectangle)
        END
END m_textObjectText2_2__pII_rV;
PROCEDURE (this: GD1SpecialAnimation) m_textObjectText4_2__pII_rV*(l_x: INT32; l_y: INT32);
  VAR
    l_Instruction1Size: INT32
    l_Instruction1GDGameLayer: Object
    l_Instruction1GDobject: Object
    l_Instruction1X: INT32
    l_Instruction1Y: INT32
    l_Instruction1Rectangle: Object
BEGIN
        l_Instruction1Size := jm_size_0__h__cBasicArrayList(jgetf_Instruction1RectangleList__cGD1SpecialAnimationGlobals(this.f_globals))
        IF (l_Instruction1Size # 0) THEN
            l_Instruction1GDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), 0))
            l_Instruction1GDobject := jcast_Instruction1(jgetf_gdObject__cGDGameLayer(l_Instruction1GDGameLayer))
            l_Instruction1X := (l_x + jgetf_xP__cInstruction1(l_Instruction1GDobject))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            l_Instruction1Y := (l_y + jgetf_yP__cInstruction1(l_Instruction1GDobject))
            l_Instruction1Rectangle := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, l_Instruction1X, l_Instruction1Y), jm_Width_1__hO__cInstruction1(l_Instruction1GDobject, jgetf_graphics__cGD1SpecialAnimationGlobals(this.f_globals)), jm_Height_1__hO__cInstruction1(l_Instruction1GDobject, jgetf_graphics__cGD1SpecialAnimationGlobals(this.f_globals)))
            jm_add_1__hO__cBasicArrayList(jgetf_Instruction1RectangleList__cGD1SpecialAnimationGlobals(this.f_globals), l_Instruction1Rectangle)
        END
END m_textObjectText4_2__pII_rV;
PROCEDURE (this: GD1SpecialAnimation) m_textObjectText5_2__pII_rV*(l_x: INT32; l_y: INT32);
  VAR
    l_Instruction1bSize: INT32
    l_Instruction1bGDGameLayer: Object
    l_Instruction1bGDobject: Object
    l_Instruction1bX: INT32
    l_Instruction1bY: INT32
    l_Instruction1bRectangle: Object
BEGIN
        l_Instruction1bSize := jm_size_0__h__cBasicArrayList(jgetf_Instruction1bRectangleList__cGD1SpecialAnimationGlobals(this.f_globals))
        IF (l_Instruction1bSize # 0) THEN
            l_Instruction1bGDGameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), 0))
            l_Instruction1bGDobject := jcast_Instruction1b(jgetf_gdObject__cGDGameLayer(l_Instruction1bGDGameLayer))
            l_Instruction1bX := (l_x + jgetf_xP__cInstruction1b(l_Instruction1bGDobject))
            l_Instruction1bY := (l_y + jgetf_yP__cInstruction1b(l_Instruction1bGDobject))
            l_Instruction1bRectangle := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, l_Instruction1bX, l_Instruction1bY), jm_Width_1__hO__cInstruction1b(l_Instruction1bGDobject, jgetf_graphics__cGD1SpecialAnimationGlobals(this.f_globals)), jm_Height_1__hO__cInstruction1b(l_Instruction1bGDobject, jgetf_graphics__cGD1SpecialAnimationGlobals(this.f_globals)))
            jm_add_1__hO__cBasicArrayList(jgetf_Instruction1bRectangleList__cGD1SpecialAnimationGlobals(this.f_globals), l_Instruction1bRectangle)
        END
END m_textObjectText5_2__pII_rV;
PROCEDURE (this: GD1SpecialAnimation) m_open_0__p_rV*();
BEGIN
        jm_addListenerInterface_1__hO__cBasicMotionGesturesHandler(BasicMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_addListenerInterface_1__hO__cMovedMotionGesturesHandler(MovedMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_addListenerInterface_1__hO__cScrolledMotionGesturesHandler(ScrolledMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_open_0__h__cGDFormInputProcessor(GDFormInputProcessor__s_getInstance_0__h())
END m_open_0__p_rV;
PROCEDURE (this: GD1SpecialAnimation) m_close_0__p_rV*();
  VAR
    l_motionEventListOfList: JObjArray
    l_size: INT32
    l_motionEventList: Object
    l_index: INT32
BEGIN
        jm_close_0__h__cGDFormInputProcessor(GDFormInputProcessor__s_getInstance_0__h())
        jm_removeListener_1__hO__cMovedMotionGesturesHandler(MovedMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_removeListener_1__hO__cBasicMotionGesturesHandler(BasicMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_removeListener_1__hO__cScrolledMotionGesturesHandler(ScrolledMotionGesturesHandler__s_getInstance_0__h(), jgetf_eventListenerInterfaceLastPoint__cGD1SpecialAnimationGlobals(this.f_globals))
        l_motionEventListOfList := jgetf_motionEventListOfList__cGD1SpecialAnimationGlobals(this.f_globals)
        l_size := jr_alen(l_motionEventListOfList)
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_motionEventList := l_motionEventListOfList.a[l_index]
            jm_clear_0__h__cBasicArrayList(l_motionEventList)
            l_index := l_index + 1
        END
        jgetf_lastMotionGestureInput__cGD1SpecialAnimationGlobals(this.f_globals) := jgetf_NO_MOTION__cTouchMotionGestureFactory(this.f_touchMotionGestureFactory)
END m_close_0__p_rV;
PROCEDURE (this: GD1SpecialAnimation) m_reinitInstances_0__p_rV*();
  VAR
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_size: INT32
    l_gameLayer: Object
    l_index: INT32
BEGIN
        IF (~this.f_clear) THEN
            RETURN
        END
        jm_reset_0__h__cGD1SpecialAnimationGlobals(this.f_globals)
        l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
        l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
        
        
        l_size := jm_size_0__h__cBasicArrayList(jgetf_BackgroundGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_BackgroundGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_BackgroundGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_TitleGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_TitleGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_TitleGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_Instruction1GDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Instruction1GDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_Instruction1GDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_Instruction2GDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Instruction2GDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_Instruction2GDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        l_size := jm_size_0__h__cBasicArrayList(jgetf_Instruction1bGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_gameLayer := jcast_GDGameLayer(jm_get_1__hI__cBasicArrayList(jgetf_Instruction1bGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_index))
            jm_add_1__hO__cGDAnimationBehaviorBase(jm_getAnimationBehavior_0__h__cGDTwodBehavior(jm_getDimensionalBehavior_0__h__cGDGameLayer(l_gameLayer)), l_gameLayer)
            jm_reset_0__h__cGDObject(jgetf_gdObject__cGDGameLayer(l_gameLayer))
            jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_gameLayer, l_allBinaryGameLayerManager)
            jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_gameLayer)
            l_index := l_index + 1
        END
        jm_addAllList_1__hO__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_Instruction1bGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_build_0__h__cGD1SpecialAnimationBuilder(this.f_builder)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("This layout should not be the highscore layout"), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings))
        jgetf_highscoreSubmissionComplete__cGD1SpecialAnimationGlobals(this.f_globals) := FALSE
        this.f_clear := FALSE
END m_reinitInstances_0__p_rV;
PROCEDURE (this: GD1SpecialAnimation) m_reset_0__p_rV*();
BEGIN
        this.f_clear := TRUE
        jm_reset_0__h__cGDFormInputProcessor(GDFormInputProcessor__s_getInstance_0__h())
        jm_clear_0__h__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        jm_clear_0__h__cBasicArrayList(jgetf_BackgroundCacheGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_TitleRectangleList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_TitleCacheGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Instruction1RectangleList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Instruction1CacheGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Instruction2RectangleList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Instruction2CacheGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Instruction1bRectangleList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cBasicArrayList(jgetf_Instruction1bCacheGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
        jm_clear_0__h__cGDNodes(this.f_gdNodes)
END m_reset_0__p_rV;
PROCEDURE (this: GD1SpecialAnimation) m_getGlobals_0__p_rO*(): Object;
BEGIN
        RETURN this.f_globals
    RETURN NIL
END m_getGlobals_0__p_rO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
